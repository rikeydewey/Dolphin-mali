# Catatan perubahan per file
| File | Perubahan |
|---|---|
| Source/Android/app/build.gradle | keystore.properties jadi opsional; release memakai debug key bila tidak ada keystore (agar build GitHub tidak crash) |
| Source/Core/Common/Thread.h, Thread.cpp | Fungsi baru `SetCurrentThreadPerformanceAffinity()`: di Android membatasi thread ke core berperforma tinggi (A76 pada Dimensity 6080), membaca topologi dari sysfs; no-op bila tidak terbaca, bukan big.LITTLE, atau platform lain |
| Source/Core/Core/Core.cpp | Memanggil fungsi di atas pada thread CPU (atau CPU-GPU) dan thread Video |
| Source/Android/app/src/main/java/.../activities/EmulationActivity.java | Mengaktifkan Sustained Performance Mode bila didukung perangkat (kurangi throttling panas sesi panjang) |
| .github/workflows/build-apk.yml, scripts/fetch-externals.sh, BUILD-GITHUB.md | BARU: infrastruktur build di GitHub Actions (bukan fitur aplikasi) |
| docs/mali/* | BARU: dokumentasi |

Tidak ada perubahan pada UI, menu, pengaturan, renderer, atau logika emulasi/timing. Backup: ZIP asli yang kamu unggah tetap utuh.
(GPU Driver Manager dari versi sebelumnya sudah dicabut karena prompt terbaru melarang fitur baru.)
