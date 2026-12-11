<?php
// ============================================================================
// BACKEND API MYSQL TERPADU (Satu File index.php - db_sistem_mbg)
// ============================================================================
if (isset($_GET['api'])) {
    header('Content-Type: application/json; charset=utf-8');
    header('Access-Control-Allow-Origin: *');
    header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
    header('Access-Control-Allow-Headers: Content-Type');

    if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
        exit(0);
    }

    $host = '127.0.0.1';
    $user = 'root';
    $pass = '';
    $db   = 'db_sistem_mbg';

    mysqli_report(MYSQLI_REPORT_OFF);
    $conn = @new mysqli($host, $user, $pass, $db);
    if ($conn->connect_error) {
        http_response_code(500);
        echo json_encode([
            'status'  => 'error',
            'message' => 'Koneksi MySQL gagal: ' . $conn->connect_error
        ]);
        exit;
    }
    $conn->set_charset('utf8mb4');

    $action = $_GET['api'];
    $input  = json_decode(file_get_contents('php://input'), true) ?? [];

    // 1. LOAD SEMUA DATA TABEL DARI MYSQL
    if ($action === 'load_all') {
        $tables = [
            'bahan_baku',
            'dapur_sppg',
            'sekolah_penerima',
            'guru',
            'paket_menu',
            'detail_menu_bahan',
            'pengiriman_harian',
            'siswa'
        ];
        $data = [];
        foreach ($tables as $tbl) {
            $res  = $conn->query("SELECT * FROM `$tbl`");
            $rows = [];
            if ($res) {
                while ($r = $res->fetch_assoc()) {
                    if (isset($r['stok'])) $r['stok'] = (float)$r['stok'];
                    if (isset($r['porsi_komposisi'])) $r['porsi_komposisi'] = (float)$r['porsi_komposisi'];
                    if (isset($r['id_detail'])) $r['id_detail'] = (int)$r['id_detail'];
                    if (isset($r['porsi_terkirim'])) $r['porsi_terkirim'] = (int)$r['porsi_terkirim'];
                    if (isset($r['porsi_diterima'])) $r['porsi_diterima'] = (int)$r['porsi_diterima'];
                    $rows[] = $r;
                }
            }
            $data[$tbl] = $rows;
        }
        echo json_encode(['status' => 'ok', 'data' => $data]);
        exit;
    }

    // 2. SIMPAN / UPDATE PAKET MENU & DETAIL KOMPOSISI BAHAN
    if ($action === 'save_menu') {
        $id_paket   = $conn->real_escape_string($input['id_paket'] ?? '');
        $nama_paket = $conn->real_escape_string($input['nama_paket'] ?? '');
        $deskripsi  = $conn->real_escape_string($input['deskripsi'] ?? '');
        $kandungan  = $conn->real_escape_string($input['kandungan_gizi'] ?? '');
        $is_edit    = !empty($input['is_edit']);
        $komposisi  = $input['komposisi'] ?? [];

        $conn->begin_transaction();
        try {
            if ($is_edit) {
                if (!$conn->query("UPDATE paket_menu SET nama_paket='$nama_paket', deskripsi='$deskripsi', kandungan_gizi='$kandungan' WHERE id_paket='$id_paket'")) {
                    throw new Exception($conn->error);
                }
                $conn->query("DELETE FROM detail_menu_bahan WHERE id_paket='$id_paket'");
            } else {
                if (!$conn->query("INSERT INTO paket_menu (id_paket, nama_paket, deskripsi, kandungan_gizi) VALUES ('$id_paket', '$nama_paket', '$deskripsi', '$kandungan')")) {
                    throw new Exception($conn->error);
                }
            }

            foreach ($komposisi as $item) {
                $id_bahan = $conn->real_escape_string($item['id_bahan']);
                $porsi    = (float)$item['porsi_komposisi'];
                if (!$conn->query("INSERT INTO detail_menu_bahan (id_paket, id_bahan, porsi_komposisi) VALUES ('$id_paket', '$id_bahan', $porsi)")) {
                    throw new Exception($conn->error);
                }
            }

            $conn->commit();
            echo json_encode(['status' => 'ok', 'message' => "Paket menu $id_paket berhasil disimpan ke MySQL."]);
        } catch (Exception $e) {
            $conn->rollback();
            http_response_code(500);
            echo json_encode(['status' => 'error', 'message' => $e->getMessage()]);
        }
        exit;
    }

    // 3. HAPUS PAKET MENU
    if ($action === 'delete_menu') {
        $id_paket = $conn->real_escape_string($input['id_paket'] ?? '');
        if ($conn->query("DELETE FROM paket_menu WHERE id_paket='$id_paket'")) {
            echo json_encode(['status' => 'ok', 'message' => "Paket menu $id_paket dihapus dari MySQL."]);
        } else {
            http_response_code(400);
            echo json_encode(['status' => 'error', 'message' => 'Gagal menghapus (masih dipakai di pengiriman harian): ' . $conn->error]);
        }
        exit;
    }

    // 4. TAMBAH PENGIRIMAN HARIAN & KURANGI STOK BAHAN BAKU
    if ($action === 'add_delivery') {
        $id_krm   = $conn->real_escape_string($input['id_pengiriman'] ?? '');
        $id_dapur = $conn->real_escape_string($input['id_dapur'] ?? '');
        $id_skl   = $conn->real_escape_string($input['id_sekolah'] ?? '');
        $id_guru  = $conn->real_escape_string($input['id_guru'] ?? '');
        $id_paket = $conn->real_escape_string($input['id_paket'] ?? '');
        $tgl      = $conn->real_escape_string($input['tgl_pengiriman'] ?? '');
        $porsi    = (int)($input['porsi_terkirim'] ?? 50);
        $status   = $conn->real_escape_string($input['status'] ?? 'Dikirim');

        $conn->begin_transaction();
        try {
            $sqlIns = "INSERT INTO pengiriman_harian (id_pengiriman, id_dapur, id_sekolah, id_guru, id_paket, tgl_pengiriman, porsi_terkirim, porsi_diterima, status)
                       VALUES ('$id_krm', '$id_dapur', '$id_skl', '$id_guru', '$id_paket', '$tgl', $porsi, 0, '$status')";
            if (!$conn->query($sqlIns)) {
                throw new Exception($conn->error);
            }

            $res = $conn->query("SELECT id_bahan, porsi_komposisi FROM detail_menu_bahan WHERE id_paket='$id_paket'");
            if ($res) {
                while ($row = $res->fetch_assoc()) {
                    $pakai = (float)$row['porsi_komposisi'] * $porsi;
                    $bhn   = $conn->real_escape_string($row['id_bahan']);
                    $conn->query("UPDATE bahan_baku SET stok = GREATEST(0, stok - $pakai) WHERE id_bahan='$bhn'");
                }
            }

            $conn->commit();
            echo json_encode(['status' => 'ok', 'message' => "Pengiriman $id_krm tersimpan & stok bahan baku terpotong di MySQL."]);
        } catch (Exception $e) {
            $conn->rollback();
            http_response_code(500);
            echo json_encode(['status' => 'error', 'message' => $e->getMessage()]);
        }
        exit;
    }

    // 5. VERIFIKASI PENERIMAAN SEKOLAH
    if ($action === 'verify_delivery') {
        $id_krm   = $conn->real_escape_string($input['id_pengiriman'] ?? '');
        $diterima = (int)($input['porsi_diterima'] ?? 0);
        $status   = $conn->real_escape_string($input['status'] ?? 'Diterima Lengkap');
        $catatan  = $conn->real_escape_string($input['catatan_penerimaan'] ?? '');

        if ($conn->query("UPDATE pengiriman_harian SET porsi_diterima=$diterima, status='$status', catatan_penerimaan='$catatan' WHERE id_pengiriman='$id_krm'")) {
            echo json_encode(['status' => 'ok', 'message' => "Status penerimaan $id_krm diperbarui di MySQL."]);
        } else {
            http_response_code(500);
            echo json_encode(['status' => 'error', 'message' => $conn->error]);
        }
        exit;
    }

    // 6. UPDATE ALERGI SISWA
    if ($action === 'update_allergy') {
        $id_siswa = $conn->real_escape_string($input['id_siswa'] ?? '');
        $id_bahan = empty($input['id_bahan']) ? "NULL" : "'" . $conn->real_escape_string($input['id_bahan']) . "'";
        $riwayat  = $conn->real_escape_string($input['riwayat_alergi'] ?? 'Tidak ada');

        if ($conn->query("UPDATE siswa SET id_bahan=$id_bahan, riwayat_alergi='$riwayat' WHERE id_siswa='$id_siswa'")) {
            echo json_encode(['status' => 'ok', 'message' => "Alergi siswa $id_siswa diperbarui di MySQL."]);
        } else {
            http_response_code(500);
            echo json_encode(['status' => 'error', 'message' => $conn->error]);
        }
        exit;
    }

    // 7. EKSEKUSI QUERY SQL LANGSUNG DARI KONSOL
    if ($action === 'raw_sql') {
        $sql = trim($input['sql'] ?? '');
        if ($sql === '') {
            echo json_encode(['status' => 'error', 'message' => 'Query SQL kosong.']);
            exit;
        }
        if (preg_match('/^(SELECT|SHOW|DESCRIBE|EXPLAIN)/i', $sql)) {
            $res = $conn->query($sql);
            if (!$res) {
                echo json_encode(['status' => 'error', 'message' => $conn->error]);
                exit;
            }
            $rows = [];
            while ($r = $res->fetch_assoc()) $rows[] = $r;
            echo json_encode(['status' => 'ok', 'type' => 'select', 'rows' => $rows]);
        } else {
            if ($conn->query($sql)) {
                echo json_encode(['status' => 'ok', 'type' => 'exec', 'affected' => $conn->affected_rows]);
            } else {
                echo json_encode(['status' => 'error', 'message' => $conn->error]);
            }
        }
        exit;
    }

    echo json_encode(['status' => 'error', 'message' => 'Endpoint API tidak dikenal.']);
    exit;
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>SIPG-MBG Surabaya — Sistem Informasi Pemenuhan Gizi</title>
  <script src="https://cdn.tailwindcss.com"></script>

  <!-- Leaflet CSS & JS dengan Multi-CDN Fallback + Pengamanan Namespace -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.css" />
  <script src="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.js"></script>
  <script>
    if (window.L && typeof window.L.map === 'function') {
      window.LeafletLib = window.L;
    } else {
      document.write('<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/leaflet@1.9.4/dist/leaflet.css" />');
      document.write('<script src="https://cdn.jsdelivr.net/npm/leaflet@1.9.4/dist/leaflet.js"><\/script>');
    }
  </script>
  <script>
    if (!window.LeafletLib && window.L && typeof window.L.map === 'function') {
      window.LeafletLib = window.L;
    }
  </script>

  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />

  <!-- GSAP, Motion, dan Lenis Smooth Scroll -->
  <script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/motion@11.11.13/dist/motion.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/lenis@1.1.18/dist/lenis.min.js"></script>

  <style>
    :root {
      --navy-deep: #073763;
      --blue-steel: #3d85c6;
      --blue-sky: #6fa8dc;
      --blue-mist: #a2c4c9;
      --bg-soft: #eef5f9;
    }
    html.lenis, html.lenis body { height: auto; }
    .lenis.lenis-smooth { scroll-behavior: auto !important; }
    body { background-color: var(--bg-soft); color: #0f172a; font-family: 'Inter', system-ui, -apple-system, sans-serif; overflow-x: hidden; }
    .btn-primary { background-color: #073763; color: #ffffff; transition: background-color .2s; }
    .btn-primary:hover { background-color: #3d85c6; }
    .btn-accent { background-color: #3d85c6; color: #ffffff; transition: background-color .2s; }
    .btn-accent:hover { background-color: #073763; }
    .nav-item { transition: background-color .2s, color .2s; }
    .nav-item.active { background-color: #3d85c6; color: #ffffff; font-weight: 700; box-shadow: 0 4px 14px rgba(7,55,99,.3); }
    #map-container {
      height: 500px !important;
      width: 100% !important;
      min-height: 480px !important;
      border-radius: 0.75rem;
      z-index: 1;
      background: #dce9f2;
      position: relative;
      display: block;
    }
    .leaflet-container img.leaflet-tile {
      max-width: none !important;
      max-height: none !important;
    }
    .custom-scroll::-webkit-scrollbar { width: 6px; height: 6px; }
    .custom-scroll::-webkit-scrollbar-thumb { background: #6fa8dc; border-radius: 9999px; }
  </style>
</head>
<body class="min-h-screen flex flex-col">

  <!-- ===================================================================== -->
  <!-- 1. GERBANG LOGIN TERPISAH (3 PERAN: ADMIN SPPG, SEKOLAH, SISWA)       -->
  <!-- ===================================================================== -->
  <section id="login-gateway" class="min-h-screen flex items-center justify-center p-4 bg-gradient-to-br from-[#073763] via-[#1c5992] to-[#3d85c6] relative">
    <button type="button" onclick="toggleMute()" class="mute-toggle-btn fixed top-4 right-4 z-40 px-3.5 py-2 rounded-full bg-white/15 hover:bg-white/25 text-white border border-white/30 text-xs font-bold flex items-center gap-2 shadow-lg backdrop-blur">
      <i class="fa-solid fa-volume-high text-[#a2c4c9]"></i>
      <span>Suara: ON</span>
    </button>

    <div id="login-card" class="w-full max-w-5xl bg-white rounded-2xl shadow-2xl overflow-hidden grid grid-cols-1 lg:grid-cols-12 border border-[#a2c4c9]">
      <div class="lg:col-span-5 bg-[#073763] text-white p-8 flex flex-col justify-between">
        <div>
          <div class="gsap-login-item inline-flex items-center gap-2 px-3 py-1 rounded-full bg-[#3d85c6]/40 border border-[#6fa8dc] text-xs font-semibold mb-5">
            <i class="fa-solid fa-database text-[#a2c4c9]"></i>
            <span>Terhubung Langsung MySQL: db_sistem_mbg</span>
          </div>
          <h1 class="gsap-login-item text-2xl lg:text-3xl font-extrabold leading-tight mb-3">SIPG-MBG Kota Surabaya</h1>
          <p class="gsap-login-item text-sm text-[#a2c4c9] leading-relaxed mb-6">
            Sistem Informasi Pemenuhan Gizi &amp; Distribusi Program Makan Bergizi Gratis. Sinkronisasi 2 arah secara real-time antara Dapur SPPG, Sekolah Penerima, dan Siswa.
          </p>

          <div class="space-y-3 text-xs">
            <div class="gsap-login-item flex items-center gap-3 bg-white/10 p-3 rounded-xl border border-white/10">
              <i class="fa-solid fa-kitchen-set text-[#6fa8dc] text-base"></i>
              <div>
                <div class="font-bold">15 Unit Dapur SPPG</div>
                <div class="text-[#a2c4c9]">Sukolilo, Rungkut, Gubeng, Wonokromo s/d Benowo</div>
              </div>
            </div>
            <div class="gsap-login-item flex items-center gap-3 bg-white/10 p-3 rounded-xl border border-white/10">
              <i class="fa-solid fa-school text-[#6fa8dc] text-base"></i>
              <div>
                <div class="font-bold">15 Sekolah Penerima &amp; Guru PIC</div>
                <div class="text-[#a2c4c9]">Verifikasi porsi terkirim vs diterima harian</div>
              </div>
            </div>
            <div class="gsap-login-item flex items-center gap-3 bg-white/10 p-3 rounded-xl border border-white/10">
              <i class="fa-solid fa-children text-[#6fa8dc] text-base"></i>
              <div>
                <div class="font-bold">750 Siswa Terdaftar &amp; Deteksi Alergi</div>
                <div class="text-[#a2c4c9]">Pencocokan otomatis komposisi bahan baku menu</div>
              </div>
            </div>
          </div>
        </div>

        <div class="mt-8 pt-4 border-t border-white/15 flex items-center justify-between text-xs">
          <span id="login-db-status" class="inline-flex items-center gap-2 font-medium text-[#a2c4c9]">
            <span class="w-2.5 h-2.5 rounded-full bg-amber-400 animate-pulse"></span>
            Mengecek koneksi MySQL...
          </span>
          <span class="text-[#6fa8dc]">GSAP • Motion • Lenis</span>
        </div>
      </div>

      <div class="lg:col-span-7 p-8 bg-white flex flex-col justify-center">
        <div class="gsap-login-item mb-6">
          <h2 class="text-xl font-bold text-[#073763]">Masuk ke Portal SIPG-MBG</h2>
          <p class="text-xs text-slate-500 mt-1">Pilih peran akses Anda sebelum masuk ke dasbor utama.</p>
        </div>

        <div class="gsap-login-item grid grid-cols-3 gap-2 p-1.5 bg-[#eef5f9] rounded-xl border border-[#a2c4c9] mb-6">
          <button type="button" onclick="switchLoginRole('admin')" id="role-tab-admin" class="role-tab py-2.5 px-3 rounded-lg text-xs font-bold flex items-center justify-center gap-2 bg-[#073763] text-white shadow">
            <i class="fa-solid fa-user-shield"></i> Admin SPPG
          </button>
          <button type="button" onclick="switchLoginRole('sekolah')" id="role-tab-sekolah" class="role-tab py-2.5 px-3 rounded-lg text-xs font-bold flex items-center justify-center gap-2 text-[#073763] hover:bg-white/70">
            <i class="fa-solid fa-school"></i> Pihak Sekolah
          </button>
          <button type="button" onclick="switchLoginRole('siswa')" id="role-tab-siswa" class="role-tab py-2.5 px-3 rounded-lg text-xs font-bold flex items-center justify-center gap-2 text-[#073763] hover:bg-white/70">
            <i class="fa-solid fa-user-graduate"></i> Siswa
          </button>
        </div>

        <!-- Form Admin SPPG -->
        <form id="form-login-admin" onsubmit="handleLogin(event, 'admin')" class="gsap-login-item space-y-4">
          <div>
            <label class="block text-xs font-bold text-[#073763] mb-1">Unit Dapur SPPG (`dapur_sppg`)</label>
            <select id="login-dapur-select" class="w-full rounded-xl border border-[#a2c4c9] px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#3d85c6]">
              <option value="ALL">Admin Pusat Dinas (Semua 15 Dapur SPPG)</option>
            </select>
          </div>
          <div>
            <label class="block text-xs font-bold text-[#073763] mb-1">Kode Akses / Password</label>
            <input type="password" id="login-admin-pass" value="sppg123" required class="w-full rounded-xl border border-[#a2c4c9] px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#3d85c6]" />
          </div>
          <div class="flex flex-wrap gap-2 pt-2">
            <button type="submit" class="flex-1 btn-primary py-3 px-4 rounded-xl font-bold text-sm shadow-md">
              <i class="fa-solid fa-right-to-bracket mr-2"></i>Masuk sebagai Admin SPPG
            </button>
            <button type="button" onclick="quickLogin('admin')" class="btn-accent py-3 px-4 rounded-xl font-bold text-xs">
              Masuk Cepat (1-Klik)
            </button>
          </div>
        </form>

        <!-- Form Sekolah / Guru PIC -->
        <form id="form-login-sekolah" onsubmit="handleLogin(event, 'sekolah')" class="space-y-4 hidden">
          <div>
            <label class="block text-xs font-bold text-[#073763] mb-1">Pilih Sekolah &amp; Guru PIC (`sekolah_penerima`)</label>
            <select id="login-sekolah-select" class="w-full rounded-xl border border-[#a2c4c9] px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#3d85c6]"></select>
          </div>
          <div>
            <label class="block text-xs font-bold text-[#073763] mb-1">Password Akun PIC</label>
            <input type="password" id="login-sekolah-pass" value="sekolah123" required class="w-full rounded-xl border border-[#a2c4c9] px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#3d85c6]" />
          </div>
          <div class="flex flex-wrap gap-2 pt-2">
            <button type="submit" class="flex-1 btn-primary py-3 px-4 rounded-xl font-bold text-sm shadow-md">
              <i class="fa-solid fa-right-to-bracket mr-2"></i>Masuk Portal Sekolah
            </button>
            <button type="button" onclick="quickLogin('sekolah')" class="btn-accent py-3 px-4 rounded-xl font-bold text-xs">
              Masuk Cepat (SDN Keputih 245)
            </button>
          </div>
        </form>

        <!-- Form Siswa -->
        <form id="form-login-siswa" onsubmit="handleLogin(event, 'siswa')" class="space-y-4 hidden">
          <div>
            <label class="block text-xs font-bold text-[#073763] mb-1">Pilih Sampel Siswa atau Ketik NISN (`siswa`)</label>
            <select id="login-siswa-preset" onchange="document.getElementById('login-siswa-nisn').value = this.value" class="w-full rounded-xl border border-[#a2c4c9] px-3.5 py-2 text-xs mb-2 bg-[#eef5f9]">
              <option value="0145100001">SIS-001 — Ahmad Pratama (SDN Keputih 245 | Alergi Udang)</option>
              <option value="0145100002">SIS-002 — Aisyah Permata (SDN Keputih 245 | Alergi Telur)</option>
              <option value="0145100006">SIS-006 — Budi Utami (SDN Keputih 245 | Tidak Ada Alergi)</option>
              <option value="0145100051">SIS-051 — Lestari Hakim (SDN Rungkut Kidul I | Alergi Udang)</option>
              <option value="0145100151">SIS-151 — Ahmad Hidayat (SDN Wonokromo III | Alergi Udang)</option>
            </select>
            <input type="text" id="login-siswa-nisn" value="0145100001" placeholder="Masukkan 10 digit NISN (misal: 0145100001)" required class="w-full rounded-xl border border-[#a2c4c9] px-3.5 py-2.5 text-sm focus:outline-none focus:border-[#3d85c6]" />
          </div>
          <div class="flex flex-wrap gap-2 pt-2">
            <button type="submit" class="flex-1 btn-primary py-3 px-4 rounded-xl font-bold text-sm shadow-md">
              <i class="fa-solid fa-right-to-bracket mr-2"></i>Masuk Portal Siswa
            </button>
            <button type="button" onclick="quickLogin('siswa')" class="btn-accent py-3 px-4 rounded-xl font-bold text-xs">
              Masuk Cepat (NISN 0145100001)
            </button>
          </div>
        </form>
      </div>
    </div>
  </section>

  <!-- ===================================================================== -->
  <!-- 2. APLIKASI UTAMA (MUNCUL SETELAH LOGIN)                              -->
  <!-- ===================================================================== -->
  <div id="main-app" class="hidden min-h-screen flex flex-col">
    <header class="bg-[#073763] text-white shadow-lg sticky top-0 z-30 border-b border-[#3d85c6]">
      <div class="max-w-7xl mx-auto px-4 py-3 flex flex-wrap items-center justify-between gap-3">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 rounded-xl bg-[#3d85c6] flex items-center justify-center font-extrabold text-lg shadow">
            <i class="fa-solid fa-bowl-rice"></i>
          </div>
          <div>
            <div class="font-extrabold text-base tracking-tight">SIPG-MBG SURABAYA</div>
            <div id="header-role-badge" class="text-xs text-[#a2c4c9]">Memuat sesi pengguna...</div>
          </div>
        </div>

        <div class="flex items-center gap-2 flex-wrap">
          <span id="mysql-live-badge" class="px-3 py-1.5 rounded-full text-xs font-bold bg-emerald-500/20 text-emerald-200 border border-emerald-400/40 flex items-center gap-1.5">
            <span class="w-2 h-2 rounded-full bg-emerald-400"></span>
            MySQL Live Terhubung
          </span>

          <button type="button" onclick="toggleMute()" class="mute-toggle-btn px-3 py-1.5 rounded-lg bg-white/10 hover:bg-white/20 border border-[#6fa8dc]/50 text-xs font-bold transition flex items-center gap-1.5">
            <i class="fa-solid fa-volume-high text-[#a2c4c9]"></i>
            <span>Suara: ON</span>
          </button>

          <button type="button" onclick="syncFromMySQL(true)" class="px-3 py-1.5 rounded-lg bg-[#3d85c6] hover:bg-[#6fa8dc] hover:text-[#073763] text-xs font-bold transition flex items-center gap-1.5">
            <i class="fa-solid fa-rotate"></i> Sync MySQL
          </button>
          <button type="button" onclick="logout()" class="px-3 py-1.5 rounded-lg bg-rose-600 hover:bg-rose-700 text-xs font-bold transition flex items-center gap-1.5">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
          </button>
        </div>
      </div>

      <nav class="bg-[#05294b] border-t border-white/10">
        <div class="max-w-7xl mx-auto px-4 py-2 flex gap-2 overflow-x-auto custom-scroll" id="nav-tabs-container">
          <button type="button" onclick="switchTab('dashboard')" data-tab="dashboard" class="nav-item active px-3.5 py-2 rounded-lg text-xs text-white/90 hover:bg-white/10 whitespace-nowrap">
            <i class="fa-solid fa-chart-pie mr-1.5"></i>Dashboard &amp; Distribusi
          </button>
          <button type="button" onclick="switchTab('peta')" data-tab="peta" class="nav-item px-3.5 py-2 rounded-lg text-xs text-white/90 hover:bg-white/10 whitespace-nowrap">
            <i class="fa-solid fa-map-location-dot mr-1.5"></i>Peta Google Maps SPPG
          </button>
          <button type="button" onclick="switchTab('kalkulator')" data-tab="kalkulator" class="nav-item px-3.5 py-2 rounded-lg text-xs text-white/90 hover:bg-white/10 whitespace-nowrap">
            <i class="fa-solid fa-calculator mr-1.5"></i>Kalkulator Gizi &amp; Alergen
          </button>
          <button type="button" onclick="switchTab('menu')" data-tab="menu" class="nav-item px-3.5 py-2 rounded-lg text-xs text-white/90 hover:bg-white/10 whitespace-nowrap">
            <i class="fa-solid fa-utensils mr-1.5"></i>Manajemen Menu (`paket_menu`)
          </button>
          <button type="button" onclick="switchTab('siswa')" data-tab="siswa" class="nav-item px-3.5 py-2 rounded-lg text-xs text-white/90 hover:bg-white/10 whitespace-nowrap">
            <i class="fa-solid fa-users mr-1.5"></i>Data Siswa &amp; Alergi (750)
          </button>
          <button type="button" onclick="switchTab('sql')" data-tab="sql" class="nav-item px-3.5 py-2 rounded-lg text-xs text-white/90 hover:bg-white/10 whitespace-nowrap">
            <i class="fa-solid fa-terminal mr-1.5"></i>Konsol MySQL Live
          </button>
        </div>
      </nav>
    </header>

    <main class="flex-1 max-w-7xl w-full mx-auto px-4 py-6 space-y-6">

      <!-- TAB 1: DASHBOARD -->
      <section id="tab-dashboard" class="tab-panel space-y-6">
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4" id="kpi-cards"></div>

        <div id="student-portal-box" class="hidden bg-white rounded-2xl p-6 border-2 border-[#3d85c6] shadow-sm">
          <div class="flex flex-wrap items-center justify-between gap-4 border-b border-[#a2c4c9] pb-4 mb-4">
            <div>
              <span class="px-2.5 py-1 rounded-full text-xs font-bold bg-[#073763] text-white">Kartu Penerima Manfaat MBG</span>
              <h3 id="stu-card-name" class="text-xl font-extrabold text-[#073763] mt-2">-</h3>
              <p id="stu-card-meta" class="text-xs text-slate-600">-</p>
            </div>
            <div id="stu-allergy-alert" class="px-4 py-3 rounded-xl text-xs font-bold"></div>
          </div>
          <div id="stu-today-menu" class="grid grid-cols-1 md:grid-cols-2 gap-4"></div>
        </div>

        <div id="admin-delivery-box" class="bg-white rounded-2xl p-5 border border-[#a2c4c9] shadow-sm">
          <h3 class="font-bold text-[#073763] text-sm mb-3 flex items-center gap-2">
            <i class="fa-solid fa-truck-fast text-[#3d85c6]"></i>
            Jadwalkan / Kirim Pengiriman Harian Baru (Otomatis Potong Stok Bahan Baku di MySQL)
          </h3>
          <form onsubmit="submitNewDelivery(event)" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3">
            <select id="del-sekolah" required class="rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs"></select>
            <select id="del-paket" required class="rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs"></select>
            <input type="date" id="del-tanggal" value="2026-12-06" required class="rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs" />
            <input type="number" id="del-porsi" value="50" min="1" required placeholder="Jumlah Porsi" class="rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs" />
            <button type="submit" class="btn-primary rounded-xl px-4 py-2 text-xs font-bold">
              <i class="fa-solid fa-paper-plane mr-1"></i> Simpan ke MySQL
            </button>
          </form>
        </div>

        <div class="bg-white rounded-2xl border border-[#a2c4c9] shadow-sm overflow-hidden">
          <div class="p-4 bg-[#073763] text-white flex flex-wrap items-center justify-between gap-2">
            <h3 class="font-bold text-sm"><i class="fa-solid fa-clipboard-list mr-2 text-[#6fa8dc]"></i>Log Pengiriman Harian (`pengiriman_harian`)</h3>
            <span class="text-xs text-[#a2c4c9]">Sekolah dapat langsung verifikasi penerimaan porsi di tabel ini</span>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full text-left border-collapse text-xs">
              <thead>
                <tr class="bg-[#eef5f9] text-[#073763] border-b border-[#a2c4c9]">
                  <th class="p-3 font-bold">ID Pengiriman</th>
                  <th class="p-3 font-bold">Dapur SPPG</th>
                  <th class="p-3 font-bold">Sekolah &amp; Guru PIC</th>
                  <th class="p-3 font-bold">Paket Menu</th>
                  <th class="p-3 font-bold">Tanggal</th>
                  <th class="p-3 font-bold">Porsi (Kirim/Terima)</th>
                  <th class="p-3 font-bold">Status</th>
                  <th class="p-3 font-bold">Aksi</th>
                </tr>
              </thead>
              <tbody id="table-pengiriman-body" class="divide-y divide-slate-200"></tbody>
            </table>
          </div>
        </div>
      </section>

      <!-- TAB 2: PETA GOOGLE MAPS INTERAKTIF -->
      <section id="tab-peta" class="tab-panel hidden space-y-4">
        <div class="bg-white rounded-2xl p-4 border border-[#a2c4c9] shadow-sm flex flex-wrap items-center justify-between gap-3">
          <div>
            <div class="flex items-center gap-2">
              <h3 class="font-bold text-[#073763] text-base">Peta Koridor Distribusi SPPG &amp; Sekolah</h3>
              <span id="map-debug-status" class="px-2.5 py-0.5 rounded-full text-[11px] font-bold bg-[#eef5f9] text-[#073763] border border-[#a2c4c9]">Siap</span>
            </div>
            <p class="text-xs text-slate-500 mt-0.5">Titik Biru Tua = Dapur SPPG | Titik Biru Muda = Sekolah Penerima. Klik titik untuk rute Google Maps.</p>
          </div>
          <div class="flex flex-wrap gap-2">
            <button type="button" onclick="refreshMap(true)" class="btn-accent px-3 py-2 rounded-xl text-xs font-bold">
              <i class="fa-solid fa-maximize mr-1"></i> Muat Ulang Peta
            </button>
            <button type="button" onclick="centerSurabaya()" class="btn-primary px-3 py-2 rounded-xl text-xs font-bold">
              <i class="fa-solid fa-crosshairs mr-1"></i> Pusatkan Surabaya
            </button>
          </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-12 gap-4">
          <div class="lg:col-span-8 bg-white p-3 rounded-2xl border border-[#a2c4c9] shadow-sm">
            <div id="map-container"></div>
          </div>
          <div class="lg:col-span-4 bg-white p-4 rounded-2xl border border-[#a2c4c9] shadow-sm flex flex-col max-h-[526px]">
            <h4 class="font-bold text-sm text-[#073763] pb-2 mb-2 border-b border-[#a2c4c9]">Daftar 15 Koridor SPPG → Sekolah</h4>
            <div id="corridor-list" class="space-y-2.5 overflow-y-auto custom-scroll pr-1 text-xs"></div>
          </div>
        </div>
      </section>

      <!-- TAB 3: KALKULATOR GIZI -->
      <section id="tab-kalkulator" class="tab-panel hidden space-y-6">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-6">
          <div class="lg:col-span-7 bg-white rounded-2xl p-6 border border-[#a2c4c9] shadow-sm space-y-4">
            <div class="flex flex-wrap items-center justify-between gap-2 border-b border-[#a2c4c9] pb-3">
              <div>
                <h3 class="font-bold text-[#073763] text-base">Kalkulator Komposisi Bahan &amp; Gizi Paket Menu</h3>
                <p class="text-xs text-slate-500">Hitung total energi, makronutrien, dan deteksi otomatis siswa alergi dari `bahan_baku`.</p>
              </div>
              <select id="calc-load-paket" onchange="loadPaketToCalc(this.value)" class="rounded-xl border border-[#a2c4c9] px-3 py-1.5 text-xs bg-[#eef5f9] font-semibold text-[#073763]">
                <option value="">-- Muat dari Paket Menu --</option>
              </select>
            </div>

            <div id="calc-ingredients-list" class="space-y-2.5"></div>

            <div class="flex flex-wrap gap-2 pt-2">
              <button type="button" onclick="addCalcRow()" class="px-3.5 py-2 rounded-xl border border-[#3d85c6] text-[#073763] hover:bg-[#eef5f9] text-xs font-bold">
                <i class="fa-solid fa-plus mr-1"></i> Tambah Bahan Baku
              </button>
              <button type="button" onclick="applyCalcToMenuForm()" class="btn-primary px-4 py-2 rounded-xl text-xs font-bold">
                <i class="fa-solid fa-share-from-square mr-1"></i> Terapkan ke Form Tambah Menu
              </button>
            </div>
          </div>

          <div class="lg:col-span-5 bg-white rounded-2xl p-6 border border-[#a2c4c9] shadow-sm flex flex-col justify-between">
            <div>
              <h3 class="font-bold text-[#073763] text-base mb-1">Analisis Kecukupan Gizi Anak SD</h3>
              <p class="text-xs text-slate-500 mb-4">Standar porsi makan siang MBG (±550 kkal, 20g protein).</p>
              <div class="h-56">
                <canvas id="nutritionChart"></canvas>
              </div>
            </div>

            <div class="mt-4 space-y-2">
              <div id="calc-summary-metrics" class="grid grid-cols-4 gap-2 text-center bg-[#eef5f9] p-3 rounded-xl border border-[#a2c4c9]"></div>
              <div id="calc-allergy-warning" class="p-3 rounded-xl text-xs font-medium"></div>
            </div>
          </div>
        </div>
      </section>

      <!-- TAB 4: MANAJEMEN MENU -->
      <section id="tab-menu" class="tab-panel hidden space-y-6">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-6">
          <div id="menu-crud-card" class="lg:col-span-5 bg-white rounded-2xl p-6 border border-[#a2c4c9] shadow-sm">
            <div class="flex items-center justify-between border-b border-[#a2c4c9] pb-3 mb-4">
              <h3 id="menu-form-title" class="font-bold text-[#073763] text-base">Tambah Paket Menu Baru (`paket_menu`)</h3>
              <button type="button" onclick="resetMenuForm()" class="text-xs text-[#3d85c6] hover:underline font-semibold">Reset Form</button>
            </div>

            <form onsubmit="saveMenuToMySQL(event)" class="space-y-3">
              <input type="hidden" id="menu-is-edit" value="0" />
              <div>
                <label class="block text-xs font-bold text-[#073763] mb-1">ID Paket (`id_paket`)</label>
                <input type="text" id="menu-id" placeholder="PKT-06" required class="w-full rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs font-mono" />
              </div>
              <div>
                <label class="block text-xs font-bold text-[#073763] mb-1">Nama Paket Menu (`nama_paket`)</label>
                <input type="text" id="menu-nama" placeholder="Contoh: Paket Sehat Ceria F" required class="w-full rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs" />
              </div>
              <div>
                <label class="block text-xs font-bold text-[#073763] mb-1">Deskripsi Lauk (`deskripsi`)</label>
                <textarea id="menu-deskripsi" rows="2" placeholder="Nasi putih, ayam teriyaki, tumis wortel & susu UHT" required class="w-full rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs"></textarea>
              </div>
              <div>
                <label class="block text-xs font-bold text-[#073763] mb-1">Ringkasan Kandungan Gizi (`kandungan_gizi`)</label>
                <input type="text" id="menu-gizi" placeholder="Tinggi protein hewani, kalsium & vitamin A" required class="w-full rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs" />
              </div>

              <div class="pt-2 border-t border-[#a2c4c9]">
                <div class="flex items-center justify-between mb-2">
                  <label class="text-xs font-bold text-[#073763]">Komposisi Bahan Baku (`detail_menu_bahan`)</label>
                  <button type="button" onclick="addMenuIngredientRow()" class="text-xs font-bold text-[#3d85c6] hover:underline">+ Tambah Bahan</button>
                </div>
                <div id="menu-ingredients-container" class="space-y-2 max-h-48 overflow-y-auto custom-scroll pr-1"></div>
              </div>

              <button type="submit" class="w-full btn-primary py-3 rounded-xl font-bold text-xs shadow mt-2">
                <i class="fa-solid fa-floppy-disk mr-1.5"></i> Simpan Menu &amp; Komposisi ke MySQL
              </button>
            </form>
          </div>

          <div class="lg:col-span-7 space-y-6">
            <div class="bg-white rounded-2xl p-5 border border-[#a2c4c9] shadow-sm">
              <h3 class="font-bold text-[#073763] text-base mb-3">Daftar Paket Menu Tersedia di MySQL</h3>
              <div id="paket-menu-cards" class="space-y-3"></div>
            </div>

            <div class="bg-white rounded-2xl p-5 border border-[#a2c4c9] shadow-sm">
              <h3 class="font-bold text-[#073763] text-sm mb-3">Stok Gudang Bahan Baku (`bahan_baku`)</h3>
              <div class="overflow-x-auto">
                <table class="w-full text-left text-xs border-collapse">
                  <thead>
                    <tr class="bg-[#eef5f9] text-[#073763] border-b border-[#a2c4c9]">
                      <th class="p-2.5">ID</th>
                      <th class="p-2.5">Nama Bahan</th>
                      <th class="p-2.5">Kategori</th>
                      <th class="p-2.5 text-right">Stok Tersedia</th>
                    </tr>
                  </thead>
                  <tbody id="table-bahan-body" class="divide-y divide-slate-200"></tbody>
                </table>
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- TAB 5: DATA 750 SISWA -->
      <section id="tab-siswa" class="tab-panel hidden space-y-4">
        <div class="bg-white rounded-2xl p-4 border border-[#a2c4c9] shadow-sm flex flex-wrap items-center justify-between gap-3">
          <div>
            <h3 class="font-bold text-[#073763] text-base">Direktori 750 Siswa &amp; Riwayat Alergi (`siswa`)</h3>
            <p class="text-xs text-slate-500">Perubahan alergi langsung tersimpan ke tabel `siswa` di MySQL.</p>
          </div>
          <div class="flex flex-wrap gap-2">
            <select id="filter-siswa-sekolah" onchange="renderSiswaTable()" class="rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs">
              <option value="ALL">Semua Sekolah (15 SDN)</option>
            </select>
            <select id="filter-siswa-alergi" onchange="renderSiswaTable()" class="rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs">
              <option value="ALL">Semua Kondisi Alergi</option>
              <option value="ALERGI">Hanya Siswa Memiliki Alergi (75 Siswa)</option>
            </select>
            <input type="text" id="search-siswa" oninput="renderSiswaTable()" placeholder="Cari Nama / NISN..." class="rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs" />
          </div>
        </div>

        <div class="bg-white rounded-2xl border border-[#a2c4c9] shadow-sm overflow-hidden">
          <div class="overflow-x-auto max-h-[520px]">
            <table class="w-full text-left text-xs border-collapse">
              <thead class="sticky top-0 bg-[#073763] text-white">
                <tr>
                  <th class="p-3">ID Siswa</th>
                  <th class="p-3">NISN</th>
                  <th class="p-3">Nama Siswa</th>
                  <th class="p-3">Kelas</th>
                  <th class="p-3">Sekolah</th>
                  <th class="p-3">Riwayat Alergi &amp; Bahan Pemicu</th>
                </tr>
              </thead>
              <tbody id="table-siswa-body" class="divide-y divide-slate-200"></tbody>
            </table>
          </div>
        </div>
      </section>

      <!-- TAB 6: KONSOL MYSQL -->
      <section id="tab-sql" class="tab-panel hidden space-y-4">
        <div class="bg-white rounded-2xl p-6 border border-[#a2c4c9] shadow-sm space-y-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <div>
              <h3 class="font-bold text-[#073763] text-base">Konsol Eksekusi Query MySQL (`db_sistem_mbg`)</h3>
              <p class="text-xs text-slate-500">Jalankan query SELECT, INSERT, UPDATE, atau DELETE langsung ke database MySQL asli Anda.</p>
            </div>
            <div class="flex flex-wrap gap-1.5">
              <button type="button" onclick="setSampleQuery('SELECT * FROM paket_menu;')" class="px-2.5 py-1 rounded-lg bg-[#eef5f9] text-[#073763] text-xs font-mono hover:bg-[#a2c4c9]">SELECT paket_menu</button>
              <button type="button" onclick="setSampleQuery('SELECT s.nama_siswa, sk.nama_sekolah, s.riwayat_alergi FROM siswa s JOIN sekolah_penerima sk ON s.id_sekolah=sk.id_sekolah WHERE s.id_bahan IS NOT NULL LIMIT 20;')" class="px-2.5 py-1 rounded-lg bg-[#eef5f9] text-[#073763] text-xs font-mono hover:bg-[#a2c4c9]">JOIN Siswa Alergi</button>
              <button type="button" onclick="setSampleQuery('SELECT * FROM pengiriman_harian WHERE status != \'Diterima Lengkap\';')" class="px-2.5 py-1 rounded-lg bg-[#eef5f9] text-[#073763] text-xs font-mono hover:bg-[#a2c4c9]">Cek Pengiriman Bermasalah</button>
            </div>
          </div>

          <textarea id="raw-sql-input" rows="4" class="w-full rounded-xl bg-slate-900 text-emerald-300 font-mono text-xs p-4 focus:outline-none">SELECT p.id_pengiriman, d.nama_dapur, s.nama_sekolah, m.nama_paket, p.porsi_terkirim, p.porsi_diterima, p.status FROM pengiriman_harian p JOIN dapur_sppg d ON p.id_dapur=d.id_dapur JOIN sekolah_penerima s ON p.id_sekolah=s.id_sekolah JOIN paket_menu m ON p.id_paket=m.id_paket;</textarea>

          <div class="flex items-center gap-3">
            <button type="button" onclick="executeRawSQL()" class="btn-primary px-5 py-2.5 rounded-xl text-xs font-bold">
              <i class="fa-solid fa-play mr-1.5"></i> Jalankan Query di MySQL
            </button>
            <span id="sql-exec-status" class="text-xs font-semibold text-slate-600"></span>
          </div>

          <div id="sql-result-container" class="overflow-x-auto border border-[#a2c4c9] rounded-xl max-h-80"></div>
        </div>
      </section>
    </main>
  </div>

  <!-- MODAL VERIFIKASI PENERIMAAN SEKOLAH -->
  <div id="verify-modal" class="fixed inset-0 bg-slate-900/60 hidden items-center justify-center p-4 z-50">
    <div id="verify-modal-card" class="bg-white rounded-2xl max-w-md w-full p-6 border border-[#a2c4c9] shadow-2xl space-y-4">
      <h3 class="font-bold text-[#073763] text-base">Verifikasi Penerimaan Paket MBG</h3>
      <form onsubmit="submitVerifyDelivery(event)" class="space-y-3">
        <input type="hidden" id="ver-id-pengiriman" />
        <div class="bg-[#eef5f9] p-3 rounded-xl text-xs text-[#073763]" id="ver-info-text"></div>
        <div>
          <label class="block text-xs font-bold text-[#073763] mb-1">Jumlah Porsi Diterima Baik</label>
          <input type="number" id="ver-porsi-diterima" min="0" required class="w-full rounded-xl border border-[#a2c4c9] px-3 py-2 text-sm" />
        </div>
        <div>
          <label class="block text-xs font-bold text-[#073763] mb-1">Status Penerimaan</label>
          <select id="ver-status" class="w-full rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs">
            <option value="Diterima Lengkap">Diterima Lengkap</option>
            <option value="Diterima Sebagian">Diterima Sebagian</option>
            <option value="Belum Terkirim">Belum Terkirim</option>
          </select>
        </div>
        <div>
          <label class="block text-xs font-bold text-[#073763] mb-1">Catatan Penerimaan Sekolah</label>
          <input type="text" id="ver-catatan" placeholder="Contoh: Diterima tepat waktu & hangat" class="w-full rounded-xl border border-[#a2c4c9] px-3 py-2 text-xs" />
        </div>
        <div class="flex justify-end gap-2 pt-2">
          <button type="button" onclick="closeVerifyModal()" class="px-4 py-2 rounded-xl border border-slate-300 text-xs font-bold">Batal</button>
          <button type="submit" class="btn-primary px-4 py-2 rounded-xl text-xs font-bold">Simpan ke MySQL</button>
        </div>
      </form>
    </div>
  </div>

  <!-- Toast Notifikasi -->
  <div id="toast-box" class="fixed bottom-5 right-5 z-50 space-y-2"></div>

  <script>
    // =========================================================================
    // 0. INISIALISASI LENIS SMOOTH SCROLL, MOTION, GSAP & WEB AUDIO API
    // =========================================================================
    let lenisInstance = null;
    if (typeof Lenis !== 'undefined') {
      lenisInstance = new Lenis({
        duration: 1.1,
        easing: (t) => Math.min(1, 1.001 - Math.pow(2, -10 * t)),
        smoothWheel: true
      });
      function raf(time) {
        lenisInstance.raf(time);
        requestAnimationFrame(raf);
      }
      requestAnimationFrame(raf);
    }

    let isMuted = localStorage.getItem('sipg_mbg_muted') === '1';
    const AudioCtxClass = window.AudioContext || window.webkitAudioContext;
    const audioCtx = AudioCtxClass ? new AudioCtxClass() : null;

    function updateMuteButtonsUI() {
      document.querySelectorAll('.mute-toggle-btn').forEach(btn => {
        if (isMuted) {
          btn.innerHTML = `<i class="fa-solid fa-volume-xmark text-rose-300"></i><span>Suara: MUTE</span>`;
        } else {
          btn.innerHTML = `<i class="fa-solid fa-volume-high text-[#a2c4c9]"></i><span>Suara: ON</span>`;
        }
      });
    }

    function toggleMute() {
      isMuted = !isMuted;
      localStorage.setItem('sipg_mbg_muted', isMuted ? '1' : '0');
      updateMuteButtonsUI();
      if (!isMuted) playSound('toggle');
    }

    function playSound(type = 'click') {
      if (isMuted || !audioCtx) return;
      if (audioCtx.state === 'suspended') audioCtx.resume();

      const osc = audioCtx.createOscillator();
      const gain = audioCtx.createGain();
      osc.connect(gain);
      gain.connect(audioCtx.destination);
      const now = audioCtx.currentTime;

      if (type === 'click') {
        osc.type = 'sine';
        osc.frequency.setValueAtTime(540, now);
        osc.frequency.exponentialRampToValueAtTime(820, now + 0.055);
        gain.gain.setValueAtTime(0.07, now);
        gain.gain.exponentialRampToValueAtTime(0.001, now + 0.055);
        osc.start(now);
        osc.stop(now + 0.055);
      } else if (type === 'toggle') {
        osc.type = 'sine';
        osc.frequency.setValueAtTime(660, now);
        osc.frequency.setValueAtTime(990, now + 0.07);
        gain.gain.setValueAtTime(0.09, now);
        gain.gain.exponentialRampToValueAtTime(0.001, now + 0.16);
        osc.start(now);
        osc.stop(now + 0.16);
      } else if (type === 'login') {
        osc.type = 'triangle';
        osc.frequency.setValueAtTime(523.25, now);
        osc.frequency.setValueAtTime(659.25, now + 0.09);
        osc.frequency.setValueAtTime(783.99, now + 0.18);
        gain.gain.setValueAtTime(0.11, now);
        gain.gain.exponentialRampToValueAtTime(0.001, now + 0.36);
        osc.start(now);
        osc.stop(now + 0.36);
      } else if (type === 'success') {
        osc.type = 'triangle';
        osc.frequency.setValueAtTime(587.33, now);
        osc.frequency.setValueAtTime(880.00, now + 0.1);
        gain.gain.setValueAtTime(0.11, now);
        gain.gain.exponentialRampToValueAtTime(0.001, now + 0.28);
        osc.start(now);
        osc.stop(now + 0.28);
      } else if (type === 'error') {
        osc.type = 'sawtooth';
        osc.frequency.setValueAtTime(210, now);
        osc.frequency.linearRampToValueAtTime(135, now + 0.24);
        gain.gain.setValueAtTime(0.09, now);
        gain.gain.exponentialRampToValueAtTime(0.001, now + 0.24);
        osc.start(now);
        osc.stop(now + 0.24);
      }
    }

    document.addEventListener('pointerdown', (e) => {
      const btn = e.target.closest('button');
      if (!btn) return;
      if (!btn.classList.contains('mute-toggle-btn')) {
        playSound('click');
      }
      if (window.Motion && typeof Motion.animate === 'function') {
        Motion.animate(btn, { scale: [1, 0.94, 1] }, { duration: 0.25, easing: 'ease-out' });
      }
    });

    function animateLoginEntrance() {
      if (typeof gsap === 'undefined') return;
      gsap.from('#login-card', {
        y: 28,
        opacity: 0,
        duration: 0.65,
        ease: 'power3.out',
        clearProps: 'transform'
      });
      gsap.from('.gsap-login-item', {
        y: 16,
        opacity: 0,
        duration: 0.45,
        stagger: 0.06,
        delay: 0.15,
        ease: 'power2.out',
        clearProps: 'transform'
      });
    }

    // =========================================================================
    // DATA STATE & KOORDINAT SURABAYA + NUTRISI PER 100g BAHAN
    // =========================================================================
    let DB = {
      bahan_baku: [],
      dapur_sppg: [],
      sekolah_penerima: [],
      guru: [],
      paket_menu: [],
      detail_menu_bahan: [],
      pengiriman_harian: [],
      siswa: []
    };

    let currentUser = null;
    let mapInstance = null;
    let mapLayerGroup = null;
    let nutritionChartInstance = null;

    const NUTRISI_PER_100 = {
      'BHN-01': { kkal: 130, protein: 2.7, karbo: 28.0, lemak: 0.3 },
      'BHN-02': { kkal: 165, protein: 31.0, karbo: 0.0, lemak: 3.6 },
      'BHN-03': { kkal: 155, protein: 13.0, karbo: 1.1, lemak: 11.0 },
      'BHN-04': { kkal: 90,  protein: 19.0, karbo: 0.0, lemak: 1.5 },
      'BHN-05': { kkal: 34,  protein: 2.8, karbo: 7.0, lemak: 0.4 },
      'BHN-06': { kkal: 99,  protein: 24.0, karbo: 0.2, lemak: 0.3 },
      'BHN-07': { kkal: 567, protein: 25.8, karbo: 16.1, lemak: 49.2 },
      'BHN-08': { kkal: 250, protein: 26.0, karbo: 0.0, lemak: 15.0 },
      'BHN-09': { kkal: 41,  protein: 0.9, karbo: 9.6, lemak: 0.2 },
      'BHN-10': { kkal: 61,  protein: 3.2, karbo: 4.8, lemak: 3.3 }
    };

    const COORDS = {
      'DPR-01': [-7.2912, 112.8015], 'SKL-01': [-7.2945, 112.8062],
      'DPR-02': [-7.3265, 112.7681], 'SKL-02': [-7.3310, 112.7735],
      'DPR-03': [-7.2718, 112.7584], 'SKL-03': [-7.2749, 112.7612],
      'DPR-04': [-7.2961, 112.7385], 'SKL-04': [-7.3012, 112.7351],
      'DPR-05': [-7.3284, 112.7312], 'SKL-05': [-7.3189, 112.7285],
      'DPR-06': [-7.2695, 112.7418], 'SKL-06': [-7.2731, 112.7365],
      'DPR-07': [-7.2612, 112.7264], 'SKL-07': [-7.2648, 112.7319],
      'DPR-08': [-7.2638, 112.7485], 'SKL-08': [-7.2605, 112.7512],
      'DPR-09': [-7.2662, 112.7845], 'SKL-09': [-7.2698, 112.7912],
      'DPR-10': [-7.2485, 112.7615], 'SKL-10': [-7.2554, 112.7589],
      'DPR-11': [-7.2245, 112.7852], 'SKL-11': [-7.2291, 112.7785],
      'DPR-12': [-7.3145, 112.6952], 'SKL-12': [-7.3112, 112.6895],
      'DPR-13': [-7.2985, 112.6542], 'SKL-13': [-7.3045, 112.6685],
      'DPR-14': [-7.2584, 112.6712], 'SKL-14': [-7.2615, 112.6654],
      'DPR-15': [-7.2412, 112.6425], 'SKL-15': [-7.2458, 112.6381]
    };

    function getSafeCoord(id, index = 0, isSchool = false) {
      if (COORDS[id]) return COORDS[id];
      const angle = (index * 24) * (Math.PI / 180);
      const radius = isSchool ? 0.042 : 0.032;
      return [
        Number((-7.2819 + Math.sin(angle) * radius).toFixed(4)),
        Number((112.7378 + Math.cos(angle) * radius).toFixed(4))
      ];
    }

    function showToast(msg, isError = false) {
      playSound(isError ? 'error' : 'success');
      const box = document.getElementById('toast-box');
      const el = document.createElement('div');
      el.className = `px-4 py-3 rounded-xl shadow-lg text-xs font-bold text-white flex items-center gap-2 ${isError ? 'bg-rose-600' : 'bg-[#073763] border border-[#6fa8dc]'}`;
      el.innerHTML = `<i class="fa-solid ${isError ? 'fa-circle-exclamation' : 'fa-circle-check text-[#6fa8dc]'}"></i><span>${msg}</span>`;
      box.appendChild(el);

      if (window.Motion && typeof Motion.animate === 'function') {
        Motion.animate(el, { opacity: [0, 1], x: [50, 0], scale: [0.9, 1] }, { duration: 0.35, easing: 'ease-out' });
      }
      setTimeout(() => {
        if (window.Motion && typeof Motion.animate === 'function') {
          Motion.animate(el, { opacity: [1, 0], x: [0, 40] }, { duration: 0.25 }).finished.then(() => el.remove());
        } else {
          el.remove();
        }
      }, 3800);
    }

    // =========================================================================
    // KOMUNIKASI API MYSQL (index.php?api=...)
    // =========================================================================
    async function apiCall(endpoint, payload = null) {
      const opts = payload
        ? { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(payload) }
        : { method: 'GET' };
      const res = await fetch(`index.php?api=${endpoint}`, opts);
      const json = await res.json();
      if (!res.ok || json.status === 'error') {
        throw new Error(json.message || 'Gagal menghubungi server MySQL');
      }
      return json;
    }

    async function syncFromMySQL(notify = false) {
      try {
        const res = await apiCall('load_all');
        DB = res.data;
        populateLoginDropdowns();
        if (currentUser) renderAllViews();

        const loginBadge = document.getElementById('login-db-status');
        if (loginBadge) {
          loginBadge.innerHTML = `<span class="w-2.5 h-2.5 rounded-full bg-emerald-400"></span> MySQL Live Terhubung (${DB.siswa.length} siswa)`;
          loginBadge.className = 'inline-flex items-center gap-2 font-bold text-emerald-300';
        }
        const headerBadge = document.getElementById('mysql-live-badge');
        if (headerBadge) {
          headerBadge.innerHTML = `<span class="w-2 h-2 rounded-full bg-emerald-400"></span> MySQL Live Terhubung`;
        }
        if (notify) showToast('Data berhasil disinkronkan dari database MySQL!');
      } catch (err) {
        const loginBadge = document.getElementById('login-db-status');
        if (loginBadge) {
          loginBadge.innerHTML = `<span class="w-2.5 h-2.5 rounded-full bg-rose-500"></span> Gagal Konek MySQL: ${err.message}`;
          loginBadge.className = 'inline-flex items-center gap-2 font-bold text-rose-300';
        }
        showToast(err.message, true);
      }
    }

    // =========================================================================
    // LOGIKA GERBANG LOGIN TERPISAH (3 PERAN)
    // =========================================================================
    function populateLoginDropdowns() {
      const selDapur = document.getElementById('login-dapur-select');
      const curDapur = selDapur.value;
      selDapur.innerHTML = '<option value="ALL">Admin Pusat Dinas (Semua 15 Dapur SPPG)</option>';
      DB.dapur_sppg.forEach(d => {
        selDapur.innerHTML += `<option value="${d.id_dapur}">${d.id_dapur} — ${d.nama_dapur} (PJ: ${d.penanggung_jawab})</option>`;
      });
      if (curDapur) selDapur.value = curDapur;

      const selSekolah = document.getElementById('login-sekolah-select');
      const curSkl = selSekolah.value;
      selSekolah.innerHTML = '';
      DB.sekolah_penerima.forEach(s => {
        const g = DB.guru.find(x => x.id_sekolah === s.id_sekolah);
        selSekolah.innerHTML += `<option value="${s.id_sekolah}">${s.id_sekolah} — ${s.nama_sekolah} (PIC: ${g ? g.nama_guru : '-'})</option>`;
      });
      if (curSkl) selSekolah.value = curSkl;
    }

    function switchLoginRole(role) {
      ['admin', 'sekolah', 'siswa'].forEach(r => {
        const tab = document.getElementById(`role-tab-${r}`);
        const form = document.getElementById(`form-login-${r}`);
        if (r === role) {
          tab.className = 'role-tab py-2.5 px-3 rounded-lg text-xs font-bold flex items-center justify-center gap-2 bg-[#073763] text-white shadow';
          form.classList.remove('hidden');
          if (typeof gsap !== 'undefined') {
            gsap.fromTo(form, { opacity: 0, y: 10 }, { opacity: 1, y: 0, duration: 0.3, ease: 'power2.out', clearProps: 'transform' });
          }
        } else {
          tab.className = 'role-tab py-2.5 px-3 rounded-lg text-xs font-bold flex items-center justify-center gap-2 text-[#073763] hover:bg-white/70';
          form.classList.add('hidden');
        }
      });
    }

    function quickLogin(role) {
      if (role === 'admin') {
        enterApp({ role: 'admin', id: 'ALL', label: 'Admin Pusat SPPG Surabaya' });
      } else if (role === 'sekolah') {
        const skl = DB.sekolah_penerima[0] || { id_sekolah: 'SKL-01', nama_sekolah: 'SDN Keputih 245' };
        const guru = DB.guru.find(g => g.id_sekolah === skl.id_sekolah);
        enterApp({ role: 'sekolah', id: skl.id_sekolah, label: `${skl.nama_sekolah} (${guru ? guru.nama_guru : 'PIC'})` });
      } else {
        const stu = DB.siswa.find(s => s.nisn === '0145100001') || DB.siswa[0];
        if (stu) enterApp({ role: 'siswa', id: stu.id_siswa, label: `${stu.nama_siswa} (NISN: ${stu.nisn})` });
      }
    }

    function handleLogin(e, role) {
      e.preventDefault();
      if (role === 'admin') {
        const id = document.getElementById('login-dapur-select').value;
        const d = DB.dapur_sppg.find(x => x.id_dapur === id);
        enterApp({ role: 'admin', id, label: id === 'ALL' ? 'Admin Pusat SPPG Surabaya' : `${d.nama_dapur} (${d.penanggung_jawab})` });
      } else if (role === 'sekolah') {
        const id = document.getElementById('login-sekolah-select').value;
        const s = DB.sekolah_penerima.find(x => x.id_sekolah === id);
        const g = DB.guru.find(x => x.id_sekolah === id);
        enterApp({ role: 'sekolah', id, label: `${s.nama_sekolah} — PIC: ${g ? g.nama_guru : '-'}` });
      } else if (role === 'siswa') {
        const nisn = document.getElementById('login-siswa-nisn').value.trim();
        const stu = DB.siswa.find(s => s.nisn === nisn || s.id_siswa.toLowerCase() === nisn.toLowerCase());
        if (!stu) {
          showToast('NISN siswa tidak ditemukan di database MySQL!', true);
          return;
        }
        enterApp({ role: 'siswa', id: stu.id_siswa, label: `${stu.nama_siswa} (Kelas ${stu.kelas} • NISN ${stu.nisn})` });
      }
    }

    function enterApp(userObj) {
      playSound('login');
      currentUser = userObj;
      document.getElementById('login-gateway').classList.add('hidden');
      const mainApp = document.getElementById('main-app');
      mainApp.classList.remove('hidden');
      document.getElementById('header-role-badge').textContent = `Peran: ${userObj.role.toUpperCase()} | ${userObj.label}`;

      if (typeof gsap !== 'undefined') {
        gsap.fromTo(mainApp, { opacity: 0 }, { opacity: 1, duration: 0.4 });
      }
      renderAllViews();
      switchTab('dashboard');
    }

    function logout() {
      currentUser = null;
      document.getElementById('main-app').classList.add('hidden');
      document.getElementById('login-gateway').classList.remove('hidden');
      animateLoginEntrance();
    }

    function switchTab(tabId) {
      document.querySelectorAll('.tab-panel').forEach(p => p.classList.add('hidden'));
      document.querySelectorAll('.nav-item').forEach(b => b.classList.remove('active'));
      const panel = document.getElementById(`tab-${tabId}`);
      panel.classList.remove('hidden');
      document.querySelector(`[data-tab="${tabId}"]`).classList.add('active');

      if (typeof gsap !== 'undefined') {
        if (tabId === 'peta') {
          gsap.set(panel, { opacity: 1, clearProps: 'all' });
        } else {
          gsap.fromTo(panel, { opacity: 0, y: 14 }, { opacity: 1, y: 0, duration: 0.38, ease: 'power2.out', clearProps: 'transform' });
        }
      }
      if (lenisInstance) lenisInstance.scrollTo(0, { immediate: true });

      if (tabId === 'peta') {
        renderCorridorListOnly();
        setTimeout(() => {
          if (!mapInstance) {
            initMap();
          } else {
            mapInstance.invalidateSize(true);
            renderMapMarkers();
          }
        }, 80);
      } else if (tabId === 'kalkulator') {
        renderNutritionChart();
      }
    }

    // =========================================================================
    // RENDER DASHBOARD, KARTU PERAN & TABEL PENGIRIMAN
    // =========================================================================
    function renderAllViews() {
      renderKPI();
      renderRoleSpecificDashboard();
      renderPengirimanTable();
      renderMenuSection();
      renderCalcDropdown();
      renderSiswaFilters();
      renderSiswaTable();
      renderCorridorListOnly();
      if (mapInstance) renderMapMarkers();
    }

    function renderKPI() {
      const totalPorsiKirim = DB.pengiriman_harian.reduce((a, b) => a + b.porsi_terkirim, 0);
      const totalPorsiTerima = DB.pengiriman_harian.reduce((a, b) => a + b.porsi_diterima, 0);
      const totalAlergi = DB.siswa.filter(s => s.id_bahan).length;

      const kpiContainer = document.getElementById('kpi-cards');
      kpiContainer.innerHTML = `
        <div class="kpi-item bg-white p-4 rounded-2xl border border-[#a2c4c9] shadow-sm">
          <div class="text-xs text-slate-500 font-semibold">Total Dapur &amp; Sekolah</div>
          <div class="text-2xl font-extrabold text-[#073763] mt-1">${DB.dapur_sppg.length} <span class="text-xs font-normal text-slate-500">SPPG /</span> ${DB.sekolah_penerima.length} <span class="text-xs font-normal text-slate-500">SDN</span></div>
        </div>
        <div class="kpi-item bg-white p-4 rounded-2xl border border-[#a2c4c9] shadow-sm">
          <div class="text-xs text-slate-500 font-semibold">Total Porsi Terkirim / Diterima</div>
          <div class="text-2xl font-extrabold text-[#3d85c6] mt-1">${totalPorsiKirim} <span class="text-xs font-normal text-slate-500">/ ${totalPorsiTerima} porsi</span></div>
        </div>
        <div class="kpi-item bg-white p-4 rounded-2xl border border-[#a2c4c9] shadow-sm">
          <div class="text-xs text-slate-500 font-semibold">Varian Paket Menu Aktif</div>
          <div class="text-2xl font-extrabold text-[#073763] mt-1">${DB.paket_menu.length} <span class="text-xs font-normal text-slate-500">Paket Gizi</span></div>
        </div>
        <div class="kpi-item bg-white p-4 rounded-2xl border border-[#a2c4c9] shadow-sm">
          <div class="text-xs text-slate-500 font-semibold">Siswa Terdaftar &amp; Alergi</div>
          <div class="text-2xl font-extrabold text-amber-600 mt-1">${DB.siswa.length} <span class="text-xs font-normal text-slate-500">(${totalAlergi} alergi)</span></div>
        </div>
      `;

      if (typeof gsap !== 'undefined') {
        gsap.from('.kpi-item', { y: 12, opacity: 0, duration: 0.35, stagger: 0.06, ease: 'power2.out', clearProps: 'transform' });
      }
    }

    function renderRoleSpecificDashboard() {
      const adminBox = document.getElementById('admin-delivery-box');
      const stuBox = document.getElementById('student-portal-box');
      const menuCrudCard = document.getElementById('menu-crud-card');

      adminBox.classList.toggle('hidden', currentUser.role !== 'admin');
      stuBox.classList.toggle('hidden', currentUser.role !== 'siswa');
      if (menuCrudCard) menuCrudCard.classList.toggle('hidden', currentUser.role !== 'admin');

      if (currentUser.role === 'admin') {
        const selSkl = document.getElementById('del-sekolah');
        selSkl.innerHTML = '';
        const listSkl = currentUser.id === 'ALL'
          ? DB.sekolah_penerima
          : DB.sekolah_penerima.filter(s => s.id_dapur === currentUser.id);
        listSkl.forEach(s => {
          selSkl.innerHTML += `<option value="${s.id_sekolah}">${s.id_sekolah} — ${s.nama_sekolah}</option>`;
        });

        const selPkt = document.getElementById('del-paket');
        selPkt.innerHTML = '';
        DB.paket_menu.forEach(p => {
          selPkt.innerHTML += `<option value="${p.id_paket}">${p.id_paket} — ${p.nama_paket}</option>`;
        });
      }

      if (currentUser.role === 'siswa') {
        const stu = DB.siswa.find(s => s.id_siswa === currentUser.id);
        const skl = DB.sekolah_penerima.find(x => x.id_sekolah === stu.id_sekolah);
        const krm = DB.pengiriman_harian.filter(x => x.id_sekolah === stu.id_sekolah).slice(-1)[0];
        const pkt = krm ? DB.paket_menu.find(x => x.id_paket === krm.id_paket) : DB.paket_menu[0];

        document.getElementById('stu-card-name').textContent = `${stu.nama_siswa} (${stu.id_siswa})`;
        document.getElementById('stu-card-meta').textContent = `NISN: ${stu.nisn} | Kelas: ${stu.kelas} | Sekolah: ${skl ? skl.nama_sekolah : stu.id_sekolah}`;

        const alertEl = document.getElementById('stu-allergy-alert');
        if (stu.id_bahan) {
          const bhn = DB.bahan_baku.find(b => b.id_bahan === stu.id_bahan);
          alertEl.className = 'px-4 py-3 rounded-xl text-xs font-bold bg-rose-100 text-rose-800 border border-rose-300';
          alertEl.innerHTML = `<i class="fa-solid fa-triangle-exclamation mr-1.5"></i> Peringatan Alergi: ${stu.riwayat_alergi} (${bhn ? bhn.nama_bahan : stu.id_bahan})`;
        } else {
          alertEl.className = 'px-4 py-3 rounded-xl text-xs font-bold bg-emerald-100 text-emerald-800 border border-emerald-300';
          alertEl.innerHTML = `<i class="fa-solid fa-shield-check mr-1.5"></i> Aman: Tidak Ada Riwayat Alergi`;
        }

        const komposisi = DB.detail_menu_bahan.filter(d => d.id_paket === pkt.id_paket);
        const bahaya = stu.id_bahan && komposisi.some(k => k.id_bahan === stu.id_bahan);
        const daftarBahan = komposisi.map(k => {
          const b = DB.bahan_baku.find(x => x.id_bahan === k.id_bahan);
          return `${b ? b.nama_bahan : k.id_bahan} (${k.porsi_komposisi}${b ? b.satuan : 'g'})`;
        }).join(', ');

        document.getElementById('stu-today-menu').innerHTML = `
          <div class="p-4 rounded-xl bg-[#eef5f9] border border-[#a2c4c9]">
            <div class="text-xs font-bold text-[#3d85c6]">Paket Menu Sekolah Hari Ini</div>
            <div class="text-base font-extrabold text-[#073763] mt-1">${pkt.nama_paket} (${pkt.id_paket})</div>
            <p class="text-xs text-slate-600 mt-1">${pkt.deskripsi}</p>
            <p class="text-xs text-[#073763] font-semibold mt-2">Komposisi: ${daftarBahan}</p>
          </div>
          <div class="p-4 rounded-xl ${bahaya ? 'bg-rose-50 border-rose-400' : 'bg-emerald-50 border-emerald-300'} border flex flex-col justify-center">
            <div class="text-xs font-bold ${bahaya ? 'text-rose-700' : 'text-emerald-700'}">
              ${bahaya ? 'PERINGATAN ALERGEN TERDETEKSI PADA MENU INI!' : 'STATUS KONSUMSI: AMAN UNTUK DIKONSUMSI'}
            </div>
            <p class="text-xs text-slate-600 mt-1">
              ${bahaya
                ? 'Menu ini menggunakan bahan yang sesuai dengan riwayat alergi Anda. Harap melapor ke Guru PIC sekolah untuk paket substitusi.'
                : 'Tidak ditemukan bahan pemicu alergi Anda dalam komposisi paket menu hari ini.'}
            </p>
          </div>
        `;
      }
    }

    function renderPengirimanTable() {
      const tbody = document.getElementById('table-pengiriman-body');
      let rows = DB.pengiriman_harian;

      if (currentUser.role === 'admin' && currentUser.id !== 'ALL') {
        rows = rows.filter(r => r.id_dapur === currentUser.id);
      } else if (currentUser.role === 'sekolah' || currentUser.role === 'siswa') {
        const sklId = currentUser.role === 'sekolah'
          ? currentUser.id
          : (DB.siswa.find(s => s.id_siswa === currentUser.id)?.id_sekolah || '');
        rows = rows.filter(r => r.id_sekolah === sklId);
      }

      tbody.innerHTML = rows.map(r => {
        const dpr = DB.dapur_sppg.find(d => d.id_dapur === r.id_dapur);
        const skl = DB.sekolah_penerima.find(s => s.id_sekolah === r.id_sekolah);
        const gru = DB.guru.find(g => g.id_guru === r.id_guru);
        const pkt = DB.paket_menu.find(p => p.id_paket === r.id_paket);

        let badgeClass = 'bg-emerald-100 text-emerald-800';
        if (r.status === 'Diterima Sebagian') badgeClass = 'bg-amber-100 text-amber-800';
        if (r.status === 'Belum Terkirim' || r.status === 'Dijadwalkan') badgeClass = 'bg-rose-100 text-rose-800';

        const canVerify = currentUser.role === 'sekolah' || currentUser.role === 'admin';
        return `
          <tr class="hover:bg-[#eef5f9]/70 transition">
            <td class="p-3 font-mono font-bold text-[#073763]">${r.id_pengiriman}</td>
            <td class="p-3">${dpr ? dpr.nama_dapur : r.id_dapur}</td>
            <td class="p-3">
              <div class="font-bold text-[#073763]">${skl ? skl.nama_sekolah : r.id_sekolah}</div>
              <div class="text-[11px] text-slate-500">PIC: ${gru ? gru.nama_guru : r.id_guru}</div>
            </td>
            <td class="p-3 font-semibold">${pkt ? pkt.nama_paket : r.id_paket}</td>
            <td class="p-3">${r.tgl_pengiriman}</td>
            <td class="p-3 font-bold">${r.porsi_terkirim} / <span class="text-[#3d85c6]">${r.porsi_diterima}</span></td>
            <td class="p-3">
              <span class="px-2.5 py-1 rounded-full text-[11px] font-bold ${badgeClass}">${r.status}</span>
              ${r.catatan_penerimaan ? `<div class="text-[11px] text-slate-500 mt-1">${r.catatan_penerimaan}</div>` : ''}
            </td>
            <td class="p-3">
              ${canVerify ? `<button type="button" onclick="openVerifyModal('${r.id_pengiriman}')" class="btn-accent px-2.5 py-1 rounded-lg text-[11px] font-bold">Verifikasi</button>` : '-'}
            </td>
          </tr>
        `;
      }).join('');
    }

    async function submitNewDelivery(e) {
      e.preventDefault();
      const id_sekolah = document.getElementById('del-sekolah').value;
      const skl = DB.sekolah_penerima.find(s => s.id_sekolah === id_sekolah);
      const gru = DB.guru.find(g => g.id_sekolah === id_sekolah);
      const id_paket = document.getElementById('del-paket').value;
      const tgl_pengiriman = document.getElementById('del-tanggal').value;
      const porsi_terkirim = parseInt(document.getElementById('del-porsi').value, 10);
      const id_pengiriman = `KRM-${tgl_pengiriman.replaceAll('-', '')}-${String(DB.pengiriman_harian.length + 1).padStart(2, '0')}`;

      try {
        const res = await apiCall('add_delivery', {
          id_pengiriman,
          id_dapur: skl.id_dapur,
          id_sekolah,
          id_guru: gru ? gru.id_guru : 'GRU-01',
          id_paket,
          tgl_pengiriman,
          porsi_terkirim,
          status: 'Dikirim'
        });
        showToast(res.message);
        await syncFromMySQL(false);
      } catch (err) {
        showToast(err.message, true);
      }
    }

    function openVerifyModal(idKrm) {
      const item = DB.pengiriman_harian.find(x => x.id_pengiriman === idKrm);
      const skl = DB.sekolah_penerima.find(s => s.id_sekolah === item.id_sekolah);
      document.getElementById('ver-id-pengiriman').value = idKrm;
      document.getElementById('ver-info-text').innerHTML = `<b>${idKrm}</b> • ${skl ? skl.nama_sekolah : item.id_sekolah}<br>Porsi Terkirim dari SPPG: <b>${item.porsi_terkirim} porsi</b>`;
      document.getElementById('ver-porsi-diterima').value = item.porsi_diterima || item.porsi_terkirim;
      document.getElementById('ver-status').value = item.status === 'Belum Terkirim' ? 'Diterima Lengkap' : item.status;
      document.getElementById('ver-catatan').value = item.catatan_penerimaan || '';
      const modal = document.getElementById('verify-modal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');

      if (window.Motion && typeof Motion.animate === 'function') {
        Motion.animate('#verify-modal-card', { opacity: [0, 1], scale: [0.88, 1], y: [20, 0] }, { duration: 0.3, easing: 'ease-out' });
      }
    }

    function closeVerifyModal() {
      const modal = document.getElementById('verify-modal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    async function submitVerifyDelivery(e) {
      e.preventDefault();
      try {
        const res = await apiCall('verify_delivery', {
          id_pengiriman: document.getElementById('ver-id-pengiriman').value,
          porsi_diterima: parseInt(document.getElementById('ver-porsi-diterima').value, 10),
          status: document.getElementById('ver-status').value,
          catatan_penerimaan: document.getElementById('ver-catatan').value
        });
        closeVerifyModal();
        showToast(res.message);
        await syncFromMySQL(false);
      } catch (err) {
        showToast(err.message, true);
      }
    }

    // =========================================================================
    // PETA GOOGLE MAPS INTERAKTIF (ANTI-CONFLICT LEAFLET + FALLBACK OFFLINE)
    // =========================================================================
    function getLeaflet() {
      if (window.LeafletLib && typeof window.LeafletLib.map === 'function') return window.LeafletLib;
      if (window.L && typeof window.L.map === 'function') return window.L;
      return null;
    }

    function setMapStatus(text, isError = false) {
      const el = document.getElementById('map-debug-status');
      if (!el) return;
      el.textContent = text;
      el.className = isError
        ? 'px-2.5 py-0.5 rounded-full text-[11px] font-bold bg-amber-100 text-amber-800 border border-amber-300'
        : 'px-2.5 py-0.5 rounded-full text-[11px] font-bold bg-[#eef5f9] text-[#073763] border border-[#a2c4c9]';
    }

    function renderCorridorListOnly() {
      const listEl = document.getElementById('corridor-list');
      if (!listEl) return;
      if (!DB.sekolah_penerima || DB.sekolah_penerima.length === 0) {
        listEl.innerHTML = '<div class="p-3 text-xs text-slate-500">Menunggu sinkronisasi data dari MySQL...</div>';
        return;
      }

      listEl.innerHTML = DB.sekolah_penerima.map((skl, idx) => {
        const dpr = DB.dapur_sppg.find(d => d.id_dapur === skl.id_dapur) || {
          id_dapur: skl.id_dapur,
          nama_dapur: `Dapur ${skl.id_dapur}`,
          penanggung_jawab: '-',
          alamat: 'Surabaya'
        };
        const krm = DB.pengiriman_harian.find(k => k.id_sekolah === skl.id_sekolah);
        const cDpr = getSafeCoord(skl.id_dapur, idx, false);
        const cSkl = getSafeCoord(skl.id_sekolah, idx, true);
        const gmapsDirUrl = `https://www.google.com/maps/dir/?api=1&origin=${cDpr[0]},${cDpr[1]}&destination=${cSkl[0]},${cSkl[1]}&travelmode=driving`;

        return `
          <div class="p-3 rounded-xl bg-[#eef5f9] border border-[#a2c4c9] hover:border-[#3d85c6] transition">
            <div class="font-bold text-[#073763]">${dpr.nama_dapur} → ${skl.nama_sekolah}</div>
            <div class="text-[11px] text-slate-600 mt-0.5">Status: <b>${krm ? krm.status : 'Dijadwalkan'}</b> (${krm ? krm.porsi_diterima + '/' + krm.porsi_terkirim : 0} porsi)</div>
            <div class="flex gap-2 mt-2">
              <button type="button" onclick="focusSchoolOnMap(${cSkl[0]}, ${cSkl[1]})" class="px-2 py-1 rounded bg-[#073763] text-white text-[11px] font-bold">Fokus Peta</button>
              <a href="${gmapsDirUrl}" target="_blank" class="px-2 py-1 rounded bg-[#3d85c6] text-white text-[11px] font-bold"><i class="fa-solid fa-diamond-turn-right mr-1"></i>Rute Google Maps</a>
            </div>
          </div>
        `;
      }).join('');
    }

    function initMap(retryCount = 0) {
      const container = document.getElementById('map-container');
      if (!container) return;

      renderCorridorListOnly();

      const LMap = getLeaflet();
      if (!LMap) {
        if (retryCount < 6) {
          setMapStatus('Memuat library peta...', false);
          setTimeout(() => initMap(retryCount + 1), 350);
          return;
        }
        setMapStatus('Mode Offline (Gunakan Rute Google Maps di kanan)', true);
        container.innerHTML = `
          <div class="h-full w-full flex flex-col items-center justify-center p-6 text-center bg-[#eef5f9] rounded-xl border border-dashed border-[#3d85c6]">
            <i class="fa-solid fa-map-location-dot text-4xl text-[#073763] mb-3"></i>
            <div class="font-bold text-[#073763] text-sm">Koneksi CDN Tile Peta Sedang Dibatasi Jaringan</div>
            <p class="text-xs text-slate-600 max-w-md mt-1">Klik tombol <b>Rute Google Maps</b> pada daftar 15 koridor di sebelah kanan untuk membuka navigasi langsung di Google Maps.</p>
          </div>
        `;
        return;
      }

      if (mapInstance) {
        mapInstance.invalidateSize(true);
        renderMapMarkers();
        return;
      }

      if (container.offsetWidth === 0 || container.offsetHeight === 0) {
        setTimeout(() => initMap(retryCount), 100);
        return;
      }

      try {
        mapInstance = LMap.map(container, {
          center: [-7.2819, 112.7378],
          zoom: 12,
          zoomControl: true
        });

        const gmapRoadmap = LMap.tileLayer('https://mt1.google.com/vt/lyrs=m&x={x}&y={y}&z={z}', {
          maxZoom: 20,
          attribution: '&copy; Google Maps'
        }).addTo(mapInstance);

        const gmapHybrid = LMap.tileLayer('https://mt1.google.com/vt/lyrs=y&x={x}&y={y}&z={z}', {
          maxZoom: 20,
          attribution: '&copy; Google Maps Satellite'
        });

        const osmFallback = LMap.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
          maxZoom: 19,
          attribution: '&copy; OpenStreetMap'
        });

        LMap.control.layers({
          'Google Maps Roadmap': gmapRoadmap,
          'Google Maps Satelit Hybrid': gmapHybrid,
          'OpenStreetMap (Cadangan)': osmFallback
        }).addTo(mapInstance);

        mapLayerGroup = LMap.layerGroup().addTo(mapInstance);

        const ro = new ResizeObserver(() => {
          if (mapInstance) mapInstance.invalidateSize(true);
        });
        ro.observe(container);

        setMapStatus('Google Maps Aktif');
        renderMapMarkers();
      } catch (err) {
        setMapStatus('Error Peta: ' + err.message, true);
      }
    }

    function refreshMap(fitAll = false) {
      if (!mapInstance) {
        initMap();
        return;
      }
      mapInstance.invalidateSize(true);
      renderMapMarkers();
      if (fitAll) centerSurabaya();
    }

    function centerSurabaya() {
      if (!mapInstance) {
        initMap();
        return;
      }
      mapInstance.invalidateSize(true);
      mapInstance.setView([-7.2819, 112.7378], 12);
    }

    function renderMapMarkers() {
      renderCorridorListOnly();
      const LMap = getLeaflet();
      if (!mapInstance || !LMap) return;
      if (!mapLayerGroup) mapLayerGroup = LMap.layerGroup().addTo(mapInstance);
      mapLayerGroup.clearLayers();

      if (!DB.sekolah_penerima || DB.sekolah_penerima.length === 0) {
        setMapStatus('Menunggu data MySQL...');
        return;
      }

      let countRendered = 0;

      DB.sekolah_penerima.forEach((skl, idx) => {
        const dpr = DB.dapur_sppg.find(d => d.id_dapur === skl.id_dapur) || {
          id_dapur: skl.id_dapur,
          nama_dapur: `Dapur ${skl.id_dapur}`,
          penanggung_jawab: '-',
          alamat: 'Surabaya'
        };
        const krm = DB.pengiriman_harian.find(k => k.id_sekolah === skl.id_sekolah);
        const cDpr = getSafeCoord(skl.id_dapur, idx, false);
        const cSkl = getSafeCoord(skl.id_sekolah, idx, true);

        countRendered++;

        let lineColor = '#073763';
        let dash = null;
        if (krm && krm.status === 'Diterima Sebagian') lineColor = '#d97706';
        if (krm && krm.status === 'Belum Terkirim') { lineColor = '#dc2626'; dash = '6, 6'; }

        LMap.polyline([cDpr, cSkl], {
          color: lineColor,
          weight: 3.5,
          opacity: 0.85,
          dashArray: dash
        }).addTo(mapLayerGroup);

        const gmapsDirUrl = `https://www.google.com/maps/dir/?api=1&origin=${cDpr[0]},${cDpr[1]}&destination=${cSkl[0]},${cSkl[1]}&travelmode=driving`;

        const mDpr = LMap.circleMarker(cDpr, {
          radius: 8,
          fillColor: '#073763',
          color: '#ffffff',
          weight: 2,
          fillOpacity: 1
        }).addTo(mapLayerGroup);

        mDpr.bindPopup(`
          <div class="text-xs">
            <b class="text-[#073763]">${dpr.nama_dapur} (${dpr.id_dapur})</b><br>
            PJ: ${dpr.penanggung_jawab}<br>
            ${dpr.alamat}<br>
            <a href="https://www.google.com/maps?q=${cDpr[0]},${cDpr[1]}" target="_blank" class="text-[#3d85c6] font-bold underline mt-1 inline-block">Buka di Google Maps</a>
          </div>
        `);

        const mSkl = LMap.circleMarker(cSkl, {
          radius: 7,
          fillColor: '#3d85c6',
          color: '#ffffff',
          weight: 2,
          fillOpacity: 1
        }).addTo(mapLayerGroup);

        mSkl.bindPopup(`
          <div class="text-xs">
            <b class="text-[#073763]">${skl.nama_sekolah} (${skl.id_sekolah})</b><br>
            Status: <b>${krm ? krm.status : 'Dijadwalkan'}</b><br>
            <a href="${gmapsDirUrl}" target="_blank" class="text-[#3d85c6] font-bold underline mt-1 inline-block">Navigasi Rute Google Maps</a>
          </div>
        `);
      });

      setMapStatus(`${countRendered} Koridor Aktif`);
    }

    function focusSchoolOnMap(lat, lng) {
      if (!mapInstance) initMap();
      if (!mapInstance) {
        window.open(`https://www.google.com/maps?q=${lat},${lng}`, '_blank');
        return;
      }
      setTimeout(() => {
        mapInstance.invalidateSize(true);
        mapInstance.setView([lat, lng], 15);
      }, 60);
    }

    // =========================================================================
    // MANAJEMEN MENU CRUD (TERHUBUNG LANGSUNG KE MYSQL)
    // =========================================================================
    function renderMenuSection() {
      const cardsEl = document.getElementById('paket-menu-cards');
      cardsEl.innerHTML = DB.paket_menu.map(p => {
        const items = DB.detail_menu_bahan.filter(d => d.id_paket === p.id_paket);
        const badges = items.map(it => {
          const b = DB.bahan_baku.find(x => x.id_bahan === it.id_bahan);
          return `<span class="px-2 py-0.5 rounded-md bg-[#eef5f9] border border-[#a2c4c9] text-[11px] text-[#073763]">${b ? b.nama_bahan : it.id_bahan}: <b>${it.porsi_komposisi}${b ? b.satuan : 'g'}</b></span>`;
        }).join(' ');

        const isAdmin = currentUser && currentUser.role === 'admin';
        return `
          <div class="p-4 rounded-xl border border-[#a2c4c9] bg-white hover:border-[#3d85c6] transition">
            <div class="flex flex-wrap items-start justify-between gap-2">
              <div>
                <span class="px-2 py-0.5 rounded bg-[#073763] text-white font-mono text-[11px] font-bold">${p.id_paket}</span>
                <span class="font-extrabold text-sm text-[#073763] ml-1.5">${p.nama_paket}</span>
                <p class="text-xs text-slate-600 mt-1">${p.deskripsi}</p>
                <p class="text-[11px] font-semibold text-[#3d85c6] mt-0.5"><i class="fa-solid fa-heart-pulse mr-1"></i>${p.kandungan_gizi}</p>
              </div>
              ${isAdmin ? `
                <div class="flex gap-1.5">
                  <button type="button" onclick="editMenuForm('${p.id_paket}')" class="px-2.5 py-1 rounded-lg bg-[#3d85c6] text-white text-xs font-bold">Edit</button>
                  <button type="button" onclick="deleteMenuFromMySQL('${p.id_paket}')" class="px-2.5 py-1 rounded-lg bg-rose-600 text-white text-xs font-bold">Hapus</button>
                </div>
              ` : ''}
            </div>
            <div class="flex flex-wrap gap-1.5 mt-3 pt-2.5 border-t border-slate-100">${badges || '<span class="text-xs text-slate-400">Belum ada komposisi bahan</span>'}</div>
          </div>
        `;
      }).join('');

      const bhnBody = document.getElementById('table-bahan-body');
      bhnBody.innerHTML = DB.bahan_baku.map(b => `
        <tr>
          <td class="p-2.5 font-mono font-bold text-[#073763]">${b.id_bahan}</td>
          <td class="p-2.5 font-semibold">${b.nama_bahan}</td>
          <td class="p-2.5 text-slate-500">${b.kategori}</td>
          <td class="p-2.5 text-right font-bold text-[#3d85c6]">${Number(b.stok).toLocaleString('id-ID')} ${b.satuan}</td>
        </tr>
      `).join('');

      if (document.getElementById('menu-ingredients-container').children.length === 0) {
        resetMenuForm();
      }
    }

    function addMenuIngredientRow(idBahan = 'BHN-01', porsi = 150) {
      const container = document.getElementById('menu-ingredients-container');
      const div = document.createElement('div');
      div.className = 'flex items-center gap-2';
      const opts = DB.bahan_baku.map(b => `<option value="${b.id_bahan}" ${b.id_bahan === idBahan ? 'selected' : ''}>${b.nama_bahan} (${b.satuan})</option>`).join('');
      div.innerHTML = `
        <select class="menu-ing-id flex-1 rounded-lg border border-[#a2c4c9] px-2.5 py-1.5 text-xs">${opts}</select>
        <input type="number" step="0.01" value="${porsi}" min="1" required class="menu-ing-porsi w-24 rounded-lg border border-[#a2c4c9] px-2.5 py-1.5 text-xs" />
        <button type="button" onclick="this.parentElement.remove()" class="text-rose-600 px-2 py-1 text-xs font-bold"><i class="fa-solid fa-xmark"></i></button>
      `;
      container.appendChild(div);
    }

    function resetMenuForm() {
      document.getElementById('menu-is-edit').value = '0';
      document.getElementById('menu-form-title').textContent = 'Tambah Paket Menu Baru (paket_menu)';
      const nextNum = String(DB.paket_menu.length + 1).padStart(2, '0');
      const idInput = document.getElementById('menu-id');
      idInput.value = `PKT-${nextNum}`;
      idInput.readOnly = false;
      document.getElementById('menu-nama').value = '';
      document.getElementById('menu-deskripsi').value = '';
      document.getElementById('menu-gizi').value = '';
      document.getElementById('menu-ingredients-container').innerHTML = '';
      addMenuIngredientRow('BHN-01', 150);
      addMenuIngredientRow('BHN-02', 100);
    }

    function editMenuForm(idPaket) {
      const pkt = DB.paket_menu.find(p => p.id_paket === idPaket);
      if (!pkt) return;
      document.getElementById('menu-is-edit').value = '1';
      document.getElementById('menu-form-title').textContent = `Edit Paket Menu (${idPaket})`;
      const idInput = document.getElementById('menu-id');
      idInput.value = pkt.id_paket;
      idInput.readOnly = true;
      document.getElementById('menu-nama').value = pkt.nama_paket;
      document.getElementById('menu-deskripsi').value = pkt.deskripsi;
      document.getElementById('menu-gizi').value = pkt.kandungan_gizi;

      const cont = document.getElementById('menu-ingredients-container');
      cont.innerHTML = '';
      const details = DB.detail_menu_bahan.filter(d => d.id_paket === idPaket);
      details.forEach(d => addMenuIngredientRow(d.id_bahan, d.porsi_komposisi));
      switchTab('menu');
    }

    async function saveMenuToMySQL(e) {
      e.preventDefault();
      const rows = Array.from(document.getElementById('menu-ingredients-container').children);
      const komposisi = rows.map(r => ({
        id_bahan: r.querySelector('.menu-ing-id').value,
        porsi_komposisi: parseFloat(r.querySelector('.menu-ing-porsi').value)
      }));

      try {
        const res = await apiCall('save_menu', {
          is_edit: document.getElementById('menu-is-edit').value === '1',
          id_paket: document.getElementById('menu-id').value.trim(),
          nama_paket: document.getElementById('menu-nama').value.trim(),
          deskripsi: document.getElementById('menu-deskripsi').value.trim(),
          kandungan_gizi: document.getElementById('menu-gizi').value.trim(),
          komposisi
        });
        showToast(res.message);
        await syncFromMySQL(false);
        resetMenuForm();
      } catch (err) {
        showToast(err.message, true);
      }
    }

    async function deleteMenuFromMySQL(idPaket) {
      if (!confirm(`Hapus ${idPaket} secara permanen dari tabel paket_menu di MySQL?`)) return;
      try {
        const res = await apiCall('delete_menu', { id_paket: idPaket });
        showToast(res.message);
        await syncFromMySQL(false);
      } catch (err) {
        showToast(err.message, true);
      }
    }

    // =========================================================================
    // KALKULATOR GIZI & DETEKSI ALERGEN (CHART.JS)
    // =========================================================================
    function renderCalcDropdown() {
      const sel = document.getElementById('calc-load-paket');
      sel.innerHTML = '<option value="">-- Muat dari Paket Menu --</option>';
      DB.paket_menu.forEach(p => {
        sel.innerHTML += `<option value="${p.id_paket}">${p.id_paket} — ${p.nama_paket}</option>`;
      });
      if (document.getElementById('calc-ingredients-list').children.length === 0 && DB.paket_menu.length > 0) {
        loadPaketToCalc(DB.paket_menu[0].id_paket);
      }
    }

    function loadPaketToCalc(idPaket) {
      if (!idPaket) return;
      const list = document.getElementById('calc-ingredients-list');
      list.innerHTML = '';
      const details = DB.detail_menu_bahan.filter(d => d.id_paket === idPaket);
      details.forEach(d => addCalcRow(d.id_bahan, d.porsi_komposisi));
      recalculateNutrition();
    }

    function addCalcRow(idBahan = 'BHN-01', gram = 100) {
      const list = document.getElementById('calc-ingredients-list');
      const div = document.createElement('div');
      div.className = 'flex items-center gap-2 bg-[#eef5f9] p-2.5 rounded-xl border border-[#a2c4c9]';
      const opts = DB.bahan_baku.map(b => `<option value="${b.id_bahan}" ${b.id_bahan === idBahan ? 'selected' : ''}>${b.nama_bahan} (${b.satuan})</option>`).join('');
      div.innerHTML = `
        <select onchange="recalculateNutrition()" class="calc-bhn flex-1 rounded-lg border border-[#a2c4c9] bg-white px-3 py-1.5 text-xs font-semibold">${opts}</select>
        <input type="number" oninput="recalculateNutrition()" value="${gram}" min="1" class="calc-gram w-24 rounded-lg border border-[#a2c4c9] bg-white px-3 py-1.5 text-xs font-bold text-right" />
        <button type="button" onclick="this.parentElement.remove(); recalculateNutrition();" class="text-rose-600 px-2 text-xs"><i class="fa-solid fa-trash"></i></button>
      `;
      list.appendChild(div);
      recalculateNutrition();
    }

    function recalculateNutrition() {
      const rows = Array.from(document.getElementById('calc-ingredients-list').children);
      let kkal = 0, protein = 0, karbo = 0, lemak = 0;
      const usedBahan = new Set();

      rows.forEach(r => {
        const id = r.querySelector('.calc-bhn').value;
        const g = parseFloat(r.querySelector('.calc-gram').value) || 0;
        usedBahan.add(id);
        const ref = NUTRISI_PER_100[id] || { kkal: 100, protein: 5, karbo: 15, lemak: 2 };
        kkal += (ref.kkal * g) / 100;
        protein += (ref.protein * g) / 100;
        karbo += (ref.karbo * g) / 100;
        lemak += (ref.lemak * g) / 100;
      });

      document.getElementById('calc-summary-metrics').innerHTML = `
        <div><div class="text-[11px] text-slate-500">Energi</div><div class="font-extrabold text-[#073763] text-sm">${kkal.toFixed(0)} kkal</div></div>
        <div><div class="text-[11px] text-slate-500">Protein</div><div class="font-extrabold text-[#3d85c6] text-sm">${protein.toFixed(1)} g</div></div>
        <div><div class="text-[11px] text-slate-500">Karbo</div><div class="font-extrabold text-[#073763] text-sm">${karbo.toFixed(1)} g</div></div>
        <div><div class="text-[11px] text-slate-500">Lemak</div><div class="font-extrabold text-[#3d85c6] text-sm">${lemak.toFixed(1)} g</div></div>
      `;

      const affectedStudents = DB.siswa.filter(s => s.id_bahan && usedBahan.has(s.id_bahan));
      const warnEl = document.getElementById('calc-allergy-warning');
      if (affectedStudents.length > 0) {
        warnEl.className = 'p-3 rounded-xl text-xs font-bold bg-amber-100 text-amber-900 border border-amber-300';
        warnEl.innerHTML = `<i class="fa-solid fa-triangle-exclamation mr-1.5"></i> Deteksi Alergen: <b>${affectedStudents.length} siswa</b> di Surabaya memiliki riwayat alergi terhadap komposisi bahan di atas.`;
      } else {
        warnEl.className = 'p-3 rounded-xl text-xs font-bold bg-emerald-100 text-emerald-900 border border-emerald-300';
        warnEl.innerHTML = `<i class="fa-solid fa-circle-check mr-1.5"></i> Komposisi bahan ini aman dari 5 kategori alergen siswa terdaftar.`;
      }

      renderNutritionChart([kkal, protein * 4, karbo * 4, lemak * 9]);
    }

    function renderNutritionChart(values = [550, 120, 280, 150]) {
      const ctx = document.getElementById('nutritionChart');
      if (!ctx) return;
      if (nutritionChartInstance) nutritionChartInstance.destroy();
      nutritionChartInstance = new Chart(ctx, {
        type: 'bar',
        data: {
          labels: ['Total Kalori (kkal)', 'Kalori Protein', 'Kalori Karbohidrat', 'Kalori Lemak'],
          datasets: [{
            label: 'Kandungan Gizi Racikan',
            data: values,
            backgroundColor: ['#073763', '#3d85c6', '#6fa8dc', '#a2c4c9'],
            borderRadius: 8
          }]
        },
        options: { responsive: true, maintainAspectRatio: false, plugins: { legend: { display: false } } }
      });
    }

    function applyCalcToMenuForm() {
      if (currentUser.role !== 'admin') {
        showToast('Fitur simpan menu hanya tersedia untuk Admin SPPG.', true);
        return;
      }
      resetMenuForm();
      const cont = document.getElementById('menu-ingredients-container');
      cont.innerHTML = '';
      Array.from(document.getElementById('calc-ingredients-list').children).forEach(r => {
        addMenuIngredientRow(r.querySelector('.calc-bhn').value, r.querySelector('.calc-gram').value);
      });
      switchTab('menu');
      showToast('Komposisi kalkulator disalin ke Form Tambah Menu!');
    }

    // =========================================================================
    // DATA 750 SISWA & UPDATE ALERGI KE MYSQL
    // =========================================================================
    function renderSiswaFilters() {
      const sel = document.getElementById('filter-siswa-sekolah');
      if (sel.options.length > 1) return;
      DB.sekolah_penerima.forEach(s => {
        sel.innerHTML += `<option value="${s.id_sekolah}">${s.id_sekolah} — ${s.nama_sekolah}</option>`;
      });
    }

    function renderSiswaTable() {
      const fSkl = document.getElementById('filter-siswa-sekolah').value;
      const fAlg = document.getElementById('filter-siswa-alergi').value;
      const q = document.getElementById('search-siswa').value.toLowerCase();

      let list = DB.siswa;
      if (fSkl !== 'ALL') list = list.filter(s => s.id_sekolah === fSkl);
      if (fAlg === 'ALERGI') list = list.filter(s => s.id_bahan);
      if (q) list = list.filter(s => s.nama_siswa.toLowerCase().includes(q) || s.nisn.includes(q));

      const tbody = document.getElementById('table-siswa-body');
      tbody.innerHTML = list.slice(0, 150).map(s => {
        const skl = DB.sekolah_penerima.find(x => x.id_sekolah === s.id_sekolah);
        const bhnOpts = `<option value="">Tidak ada alergi</option>` + DB.bahan_baku.map(b =>
          `<option value="${b.id_bahan}" ${s.id_bahan === b.id_bahan ? 'selected' : ''}>Alergi ${b.nama_bahan}</option>`
        ).join('');

        return `
          <tr class="hover:bg-[#eef5f9]">
            <td class="p-3 font-mono font-bold text-[#073763]">${s.id_siswa}</td>
            <td class="p-3 font-mono">${s.nisn}</td>
            <td class="p-3 font-bold">${s.nama_siswa}</td>
            <td class="p-3">${s.kelas}</td>
            <td class="p-3">${skl ? skl.nama_sekolah : s.id_sekolah}</td>
            <td class="p-3">
              <select onchange="updateSiswaAllergy('${s.id_siswa}', this)" class="rounded-lg border px-2 py-1 text-xs font-semibold ${s.id_bahan ? 'bg-rose-50 border-rose-300 text-rose-800' : 'border-[#a2c4c9]'}">
                ${bhnOpts}
              </select>
            </td>
          </tr>
        `;
      }).join('');
    }

    async function updateSiswaAllergy(idSiswa, selectEl) {
      const idBahan = selectEl.value;
      const bhn = DB.bahan_baku.find(b => b.id_bahan === idBahan);
      const riwayat = bhn ? `Alergi ${bhn.nama_bahan.toLowerCase()}` : 'Tidak ada';
      try {
        const res = await apiCall('update_allergy', { id_siswa: idSiswa, id_bahan: idBahan, riwayat_alergi: riwayat });
        showToast(res.message);
        await syncFromMySQL(false);
      } catch (err) {
        showToast(err.message, true);
      }
    }

    // =========================================================================
    // KONSOL RAW SQL RUNNER
    // =========================================================================
    function setSampleQuery(q) {
      document.getElementById('raw-sql-input').value = q;
    }

    async function executeRawSQL() {
      const sql = document.getElementById('raw-sql-input').value.trim();
      const statusEl = document.getElementById('sql-exec-status');
      const resBox = document.getElementById('sql-result-container');
      try {
        const res = await apiCall('raw_sql', { sql });
        if (res.type === 'select') {
          playSound('success');
          statusEl.textContent = `Berhasil menampilkan ${res.rows.length} baris dari MySQL.`;
          if (res.rows.length === 0) {
            resBox.innerHTML = '<div class="p-4 text-xs text-slate-500">Hasil query kosong (0 baris).</div>';
            return;
          }
          const cols = Object.keys(res.rows[0]);
          resBox.innerHTML = `
            <table class="w-full text-left text-xs border-collapse">
              <thead class="bg-[#073763] text-white sticky top-0">
                <tr>${cols.map(c => `<th class="p-2.5">${c}</th>`).join('')}</tr>
              </thead>
              <tbody class="divide-y divide-slate-200">
                ${res.rows.map(r => `<tr>${cols.map(c => `<td class="p-2.5 font-mono">${r[c] ?? 'NULL'}</td>`).join('')}</tr>`).join('')}
              </tbody>
            </table>
          `;
        } else {
          showToast(`Query dieksekusi! Baris terpengaruh: ${res.affected}`);
          statusEl.textContent = `Query dieksekusi! Baris terpengaruh: ${res.affected}`;
          resBox.innerHTML = '<div class="p-4 text-xs font-bold text-emerald-700">Perubahan berhasil ditulis langsung ke database MySQL.</div>';
          await syncFromMySQL(false);
        }
      } catch (err) {
        playSound('error');
        statusEl.textContent = 'Error SQL';
        resBox.innerHTML = `<div class="p-4 text-xs font-bold text-rose-700">${err.message}</div>`;
      }
    }

    // Inisialisasi saat halaman dimuat
    window.addEventListener('DOMContentLoaded', () => {
      updateMuteButtonsUI();
      animateLoginEntrance();
      syncFromMySQL(false);
    });
  </script>
</body>
</html>