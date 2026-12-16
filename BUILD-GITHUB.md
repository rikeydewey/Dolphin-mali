# Build APK lewat GitHub Actions

1. Buat repo baru di GitHub, lalu upload ISI folder ini (CMakeLists.txt harus ada di root repo), termasuk folder `.github`.
   Lewat HP/web: "Add file > Upload files" bisa dipakai, tetapi folder tersembunyi `.github` sering gagal; lebih aman pakai git di PC.
2. Buka tab Actions > "Build APK (arm64-v8a)" > Run workflow.
3. Setelah selesai, unduh artifact `dolphin-mmjr2-arm64-apk` (ZIP berisi APK).
4. Jika gagal, unduh artifact `build-logs` atau salin log langkah yang merah.

Catatan:
- ZIP asli tidak menyimpan commit submodule, jadi `scripts/fetch-externals.sh` mengambil versi submodule dari Dolphin upstream
  pada tanggal 2024-07-03. Jika ada error kompilasi di library tertentu, ubah `UPSTREAM_DATE` di skrip/workflow.
- APK release ditandatangani dengan debug key (tanpa `keystore.properties`), jadi bisa langsung diinstal tetapi bukan untuk Play Store.
