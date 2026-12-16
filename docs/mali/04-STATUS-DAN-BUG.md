# Status
- Optimasi scheduling CPU (big core) dan sustained performance: SUDAH (lihat catatan perubahan). Dasar: Dolphin di Android tidak pernah mengatur affinity; fungsi bawaannya no-op.
- Optimasi C++ renderer/shader/RAM: BELUM ada perubahan. Mekanisme cache shader (OGL program binary, Vulkan pipeline cache) dan workaround Mali sudah ada di source asli. Perubahan tanpa profiling di perangkat berisiko merusak stabilitas dan akurasi.
- Benchmark, uji perangkat, uji menu/controller/save: BELUM dilakukan (tidak ada perangkat fisik di sini).
- APK: belum dibangun di sini (jaringan mati, SDK/NDK tidak ada). Build lewat GitHub Actions.

# Risiko
1. 22 submodule kosong di ZIP; diambil dari upstream per 2024-07-03, belum teruji build.
2. Build pertama bisa gagal di library tertentu; kirim log untuk diperbaiki.

3. Efek affinity/sustained mode belum diukur di itel P55 5G; tujuan: kurangi stutter akibat thread jatuh ke core kecil dan throttling. Jika terasa lebih buruk, hapus 2 baris panggilan di Core.cpp.
