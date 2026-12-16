# Laporan Audit - Dolphin MMJR2 U24.07.02-2407 (itel P55 5G / Mali-G57 MC2)

## Konfigurasi build (terverifikasi dari source)
compileSdk 34, NDK 26.1.10909125, CMake 3.22.1, abiFilter arm64-v8a, RelWithDebInfo, Gradle 8.2, AGP 8.2.0, Kotlin 1.8.21, minSdk 21, targetSdk 29.
Tidak ada flag -ffast-math / -march khusus di Gradle; flag compiler diatur CMake upstream Dolphin (tidak diubah).

## Dependensi
22 submodule di ZIP kosong (0 file), termasuk Vulkan-Headers, VulkanMemoryAllocator, SPIRV-Cross. Commit pin tidak ikut ZIP.
Ditangani oleh `scripts/fetch-externals.sh` (versi upstream per 2024-07-03). Belum diverifikasi oleh build nyata.

## Temuan renderer (dibaca dari kode)
- OGL/OGLStreamBuffer.cpp: sudah ada beberapa strategi (buffer_storage, MapBufferRange unsync, BufferSubData, pinned memory). Pemilihan dikendalikan DriverDetails (BUG_BROKEN_BUFFER_STREAM, BUG_BROKEN_UNSYNC_MAPPING untuk Mali). Sudah tertangani upstream.
- OGL/ProgramShaderCache.cpp + OGLPipeline.cpp: cache binary program (glProgramBinary/glGetProgramBinary) sudah ada bila driver mendukung (bSupportsPipelineCacheData).
- Vulkan/ObjectCache.cpp: pipeline cache disimpan ke disk (CreatePipelineCache/LoadPipelineCache/SavePipelineCache). Sudah ada.
- VulkanContext.cpp: deteksi Mali sudah ada; DriverDetails sudah memuat BUG_SLOW_CACHED_READBACK_MEMORY (Mali Vulkan), BUG_BROKEN_REVERSED_DEPTH_RANGE, workaround GLSL Mali.
- Tidak ada kode custom GPU driver di proyek asli (dan tidak ditambahkan sesuai prompt terbaru).

## Keputusan optimasi renderer
Tidak ada perubahan C++ pada OGL/Vulkan/VideoCommon. Alasan: mekanisme caching dan workaround Mali yang relevan sudah ada, dan perubahan tanpa profil nyata di perangkat (tidak bisa dijalankan di lingkungan ini) berisiko merusak stabilitas, akurasi, atau timing. Prioritas proyek: stabilitas dulu. Kandidat yang layak diuji SETELAH ada profil nyata: lihat 03-PROTOKOL-BENCHMARK.md.
