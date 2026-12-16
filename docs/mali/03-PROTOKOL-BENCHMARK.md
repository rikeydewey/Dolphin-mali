# Protokol benchmark (belum ada hasil - jangan diisi dari perkiraan)
Kondisi tetap: itel P55 5G, mode pesawat, baterai >50%, hemat daya mati, kecerahan tetap, suhu awal dicatat, savestate sama, adegan sama 3 menit (gunakan beberapa game GameCube dan Wii berkarakter berbeda (mis. balapan, platformer, game 3D berat)), 3 kali ulang per konfigurasi.
Aktifkan Graphics > Show FPS dan Show Frame Times. Cache shader dibersihkan untuk uji "dingin", dibiarkan untuk uji "hangat".

| Konfigurasi | Game | FPS rata-rata | 1% low | Frame-time (stabil?) | Kompilasi shader (stutter/detik) | RAM | Suhu awal/akhir | Crash | Glitch |
|---|---|---|---|---|---|---|---|---|---|
| Asli, OpenGL | Game A | | | | | | | | |
| Asli, Vulkan | Game A | | | | | | | | |
| Asli, OpenGL | Game B | | | | | | | | |
| Asli, Vulkan | Game B | | | | | | | | |
| Hasil modifikasi (bandingkan) | ... | | | | | | | | |

Kandidat uji (satu per satu, via pengaturan yang sudah ada, bukan hardcode): mode kompilasi shader (Hybrid Ubershader vs Asynchronous), Wait for Shader Compilation, Backend Multithreading, CPU Clock Override tidak diubah. Catat mana yang benar-benar membantu.
GPU utilization: gunakan alat luar (mis. Perfetto / GPU monitor perangkat) bila tersedia.
