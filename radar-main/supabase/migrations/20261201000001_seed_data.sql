-- =============================================================================
-- Radar Bising — SEED DATA
-- File: supabase/migrations/20261201000001_seed_data.sql
-- Applied after init migration
-- =============================================================================

-- ------------------------------------------------------------
-- USERS (password: "password123" for all, bcrypt hashed)
-- ------------------------------------------------------------
INSERT INTO users (user_id, full_name, role, password_hash, avatar) VALUES
('001', 'Admin Radar', 'Admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', ''),
('002', 'Budi Santoso', 'Editor', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', ''),
('003', 'Siti Rahayu', 'Writer', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', ''),
('004', 'Dewi Lestari', 'Writer', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '')
ON CONFLICT (user_id) DO NOTHING;

-- ------------------------------------------------------------
-- ARTICLES
-- ------------------------------------------------------------
INSERT INTO articles (title, slug, category, excerpt, content, author, published_at, image, is_headline, is_draft) VALUES
(
    'Coldplay Jakarta 2024: Kenangan Abadi di Gelora Bung Karno',
    'coldplay-jakarta-2024-kenangan-abadi',
    'Ulasan',
    'Chris Martin dan kawan-kawan menghadirkan pesta visual dan emosional yang tak terlupakan bagi 78.000 penonton di GBK.',
    '<p>Malam Jumat, 15 November 2024, Gelora Bung Karno berubah menjadi laut cahaya. Coldplay memulai setlist mereka dengan "Higher Power" dan langsung mengubah suasana stadion menjadi euforia total.</p><p>Chris Martin, dengan karismanya yang hangat, berbicara dalam bahasa Indonesia yang lucu: "Selamat malam Jakarta! Apa kabar? Kami senang sekali di sini." Penonton menjawab dengan sorakan yang gemuruh.</p><p>Highlight malam itu adalah saat "Fix You" dimainkan. Seluruh stadion menyala dengan lonceng LED xylobands, menciptakan bintang-bintang mini di langit Jakarta. Banyak penonton yang berair mata, berpelukan dengan orang asing di samping mereka.</p><p>Setlist juga mengandung kejutan: "We Pray" dengan kolaborasi virtual Little Simz, Burna Boy, Elyanna, dan TINI. Lalu "Biutyful" yang membuat semua orang melompat-lompat. Penutup dengan "Good Feelings" dan "Coloratura" meninggalkan kesan mendalam — ini bukan sekadar konser, tapi pengalaman spiritual kolektif.</p>',
    'Budi Santoso',
    '2024-11-16 08:00:00+07',
    'https://images.unsplash.com/photo-1540039155733-5bb30b53aa14?w=1200&q=80',
    TRUE,
    FALSE
),
(
    'Wawancara Eksklusif: Hindia Menjelajahi "Menari dengan Bayangan"',
    'wawancara-eksklusif-hindia-menari-dengan-bayangan',
    'Wawancara',
    'Baskara Putra berbicara jujur tentang proses kreatif album terbaru, ketakutan, dan harapan untuk industri musik Indonesia.',
    '<p>Bertemu Baskara Putra di studio kecilnya di Jakarta Selatan terasa seperti bertemu teman lama yang baru pulang dari perjalanan panjang. Dia tampak tenang, tapi mata mata merah sedikit — tanda begadang mengerjakan mixing album terbaru <em>Menari dengan Bayangan</em>.</p><p>"Album ini tentang ketakutan," ujar Baskara sambil memutar gelas kopi di tangannya. "Takatut gagal, takut tidak relevan, takut meninggalkan orang-orang yang saya sayang demi mengejar sesuatu yang mungkin tidak pernah datang."</p><p>Proses penciptaan album ini memakan waktu hampir tiga tahun. Baskara mengakui sering kali terjebak dalam <em>writer''s block</em> dan harus belajar memaafkan diri sendiri. "Dulu saya perfeksionis banget. Sekarang saya belajar bahwa kerapuhan itu juga kekuatan. Lagu-lagu di album ini tidak sempurna, dan itu yang membuatnya jujur."</p><p>Soal industri musik Indonesia, Baskara berharap ada lebih banyak ruang untuk eksperimen. "Jangan cuma cari yang viral. Cari yang jujur. Orang-orang pada akhirnya akan merasakan kejujuran itu."</p>',
    'Siti Rahayu',
    '2024-11-10 10:30:00+07',
    'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=1200&q=80',
    FALSE,
    FALSE
),
(
    'Pesta Rakyat Jogja: Festival Seni Yogyakarta 2024 Kembali Menginspirasi',
    'pesta-rakyat-jogja-festival-seni-yogyakarta-2024',
    'Agenda',
    'Sepuluh hari penuh seni, musik, teater, dan tari di kota gudeg. Highlight: kolaborasi Orkestra Simfoni Nasional dengan penyanyi tradisional.',
    '<p>Festival Seni Yogyakarta (FSY) 2024 berlangsung 1-10 November di berbagai venue di Yogyakarta. Tema tahun ini: "Memori dan Mimpi" — mengundang seniman untuk mengeksplorasi kenangan kolektif dan harapan masa depan.</p><p>Opening night di Taman Budaya Yogyakarta dibuka dengan kolaborasi epik: Orkestra Simfoni Nasional Indonesia (OSNI) bersama penyanyi sindhen legendaris, Ny. Waljinah (diwakili oleh cucunya), dan grup musik kontemporer Senyawa. Hasilnya: simfoni yang menggetarkan jiwa, memadukan gamelan, suara sindhen, dan instrumen barat.</p><p>Program unggulan lain: teater fisik "Lelaki yang Menari di Atas Awan" oleh Teater Garasi, instalasi interaktif "Ingatan Kota" di Benteng Vredeburg, dan workshop batik kontemporer untuk anak-anak.</p><p>FSY 2024 membuktikan Yogyakarta tetap menjadi jantung kebudayaan Indonesia yang tak tertandingi. Gratis untuk umum, festival ini benar-benar milik rakyat.</p>',
    'Dewi Lestari',
    '2024-11-05 14:00:00+07',
    'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?w=1200&q=80',
    FALSE,
    FALSE
),
(
    'Munculnya Genre Baru: "Indo-Dream Pop" dan Generasi Z',
    'munculnya-genre-baru-indo-dream-pop-generasi-z',
    'Musik',
    'Dari Reality Club hingga Grrrl Gang, generasi muda mendefinisikan suara Indonesia sendiri yang dreamy, nostalgic, dan jujur.',
    '<p>Istilah "Indo-Dream Pop" mulai bermunculan di TikTok dan playlist Spotify Indonesia sejak 2023. Ciri-cirinya: gitar yang berdenting (jangly), synth yang lembut, lirik yang personal dan kadang suram, tapi dibungkus melodi yang <em>catchy</em>.</p><p>Band seperti Reality Club, Grrrl Gang, Hindia (era awal), dan Kurosuke jadi pionir. Lagu "Thinking About You" Reality Club jadi anthem generasi — lirik sederhana tentang rindu, tapi arrangesmen yang kaya lapisan.</p><p>Apa yang membedakan Indo-Dream Pop dari dream pop barat? Konteks budaya. Lirik sering menyentuh tema: kecemasan masa depan, tekanan keluarga, cinta yang tidak diizinkan, nostalgia masa SMP/SMA. Suara Indonesia yang autentik.</p><p>Label independen seperti Koloni Records, Fork Records, dan Anoa Records jadi rumah bagi band-band ini. Mereka tak butuh major label — fans loyal, streaming stabil, dan komunitas yang kuat sudah cukup.</p>',
    'Siti Rahayu',
    '2024-10-28 09:15:00+07',
    'https://images.unsplash.com/photo-1493225457124-a3eb161f1547?w=1200&q=80',
    FALSE,
    FALSE
),
(
    'Budaya Vinil Kembali Bangkit: Kenapa Generasi Z Koleksi Fisik?',
    'budaya-vinil-kembali-bangkit-generasi-z-koleksi-fisik',
    'Budaya',
    'Toko-toko kaset di Blok M dan Malang ramai dikunjungi anak muda. Bukan soal kualitas suara, tapi ritual dan koneksi emosional.',
    '<p>Di era streaming tak terbatas, kenapa Gen-Z rela mengeluarkan Rp500rb-Rp1jt untuk satu vinyl? Jawabannya ada di ritual: meletakkan jarum, mendengar "crackle" awal, membaca liner notes sambil mendengarkan album penuh tanpa skip.</p><p>"Vinyl memaksa saya mendengarkan dengan penuh perhatian," kata Rina (22), mahasiswa yang koleksi vinyl-nya sudah 50+. "Di Spotify saya cuma shuffle. Di vinyl, saya hormati urutan lagu yang disusun artis."</p><p>Toko-toko seperti Lokananta (Solo), Aksara Records (Jakarta), dan Vinyl.id (Bandung) melaporkan peningkatan penjualan 300% sejak 2022. Rilis ulang album klasik Indonesia (Chrisye, Iwan Fals, Dll) selalu sold out dalam hitungan jam.</p><p>Ini bukan nostalgia — ini resistensi terhadap budaya "konsumsi cepat". Vinyl adalah manifesto: seni butuh waktu, dan kita bersedia memberikannya.</p>',
    'Dewi Lestari',
    '2024-10-20 16:45:00+07',
    'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?w=1200&q=80',
    FALSE,
    FALSE
),
(
    'AI di Industri Musik: Ancaman atau Alat Bantu Kreatif?',
    'ai-di-industri-musik-ancaman-atau-alat-bantu-kreatif',
    'Teknologi',
    'Dari Suno.ai hingga plugin mixing otomatis, AI mengubah cara musik dibuat. Para produsen Indonesia berbagi pandangan.',
    '<p>Alam (28), produsen dari Bandung, baru saja rilis single yang 80% dibuat dengan bantuan Suno.ai untuk ide melodi dan chord progression. "AI bukan pengganti, tapi <em>sparring partner</em>. Saya lempar ide kasar, AI balas dengan variasi yang nggak pernah terpikirkan saya."</p><p>Tapi ada kekhawatiran: hak cipta, autentisitas, dan keberlanjutan karier musisi sesi. "Kalau AI bisa mainin gitar, bass, drum, siapa yang bayar musisi sesi?" tanya Devi, bassist senior.</p><p>Asosiasi Produser Rekaman Indonesia (APRI) saat ini menyusun pedoman etis penggunaan AI. Prinsip utamanya: AI sebagai alat, tidak sebagai pencipta. Kredit dan royalti tetap ke manusia.</p><p>Sementara itu, musisi indie seperti White Shoes & The Couples Company justru menolak AI total. "Kecacatan manusia itu yang bikin musik punya jiwa," kata Aprilia, vokalis mereka.</p>',
    'Budi Santoso',
    '2024-10-15 11:20:00+07',
    'https://images.unsplash.com/photo-1518770660439-4636190af475?w=1200&q=80',
    FALSE,
    FALSE
)
ON CONFLICT (slug) DO NOTHING;

-- ------------------------------------------------------------
-- VIDEOS
-- ------------------------------------------------------------
INSERT INTO videos (title, slug, category, excerpt, description, embed_url, published_at, thumbnail, is_headline, is_draft, author) VALUES
(
    'Coldplay Jakarta 2024: Full Concert Highlights (15 Menit)',
    'coldplay-jakarta-2024-full-concert-highlights',
    'Musik',
    'Rekaman highlight 15 menit dari konser Coldplay di GBK: Fix You, Yellow, Viva La Vida, dan momen emosional Chris Martin bicara Indonesia.',
    'Video ini mengumpulkan momen-momen terbaik dari konser Coldplay "Music of the Spheres World Tour" di Gelora Bung Karno, Jakarta, 15 November 2024. Terdapat: pembukaan dengan Higher Power, momen emosional Fix You dengan xylobands, Yellow yang dinyanyikan seluruh penonton, Viva La Vida dengan konfeti, dan penutup Coloratura.

Kualitas video: 4K HDR. Audio: stereo board mix.',
    'https://www.youtube.com/embed/dQw4w9WgXcQ',
    '2024-11-17 12:00:00+07',
    'https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg',
    TRUE,
    FALSE,
    'Budi Santoso'
),
(
    'Behind The Scenes: Hindia "Menari dengan Bayangan" Recording Session',
    'behind-the-scenes-hindia-menari-dengan-bayangan-recording',
    'Wawancara',
    'Eksklusif: Proses rekam album terbaru Hindia di studio. Baskara berbagi cerita di balik lagu "Rasa", "Kembali", dan kolaborasi dengan Reza Artamevia.',
    'Video behind the scenes lengkap penciptaan album "Menari dengan Bayangan". Termasuk: wawancara mendalam Baskara Putra, sesi rekam drums dengan Rama Michael, arrangesmen string oleh Orkestra Simfoni Nasional, dan momen emosional saat Baskara merekam vokal "Kembali" hanya dalam satu take.

Durasi: 22 menit. Produksi: Radar Bising x Koloni Records.',
    'https://www.youtube.com/embed/dQw4w9WgXcQ',
    '2024-11-12 18:00:00+07',
    'https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg',
    FALSE,
    FALSE,
    'Siti Rahayu'
),
(
    'Festival Seni Yogyakarta 2024: Opening Night OSNI x Senyawa',
    'festival-seni-yogyakarta-2024-opening-night',
    'Agenda',
    'Kolaborasi epik Orkestra Simfoni Nasional Indonesia dengan Senyawa dan penyanyi tradisional. Full performance 15 menit.',
    'Rekaman penuh opening night Festival Seni Yogyakarta 2024 di Taman Budaya Yogyakarta. Kolaborasi istoris antara Orkestra Simfoni Nasional Indonesia (OSNI), grup eksperimental Senyawa, dan sindhen tradisional. Komposisi oleh Tony Prabowo.

Highlight: perpaduan gamelan, kendang, instrumen simfonik, dan vocal extended technique Senyawa yang menciptakan lanskap suara yang tak pernah terdengar sebelumnya.',
    'https://www.youtube.com/embed/dQw4w9WgXcQ',
    '2024-11-06 20:00:00+07',
    'https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg',
    FALSE,
    FALSE,
    'Dewi Lestari'
),
(
    'Reality Club Live at Prambanan: "Thinking About You" Acoustic',
    'reality-club-live-prambanan-thinking-about-you-acoustic',
    'Musik',
    'Versi akustik spesial "Thinking About You" di kompleks Candi Prambanan saat matahari terbenam. Magic hour + indie pop = keajaiban.',
    'Reality Club memainkan versi akustik "Thinking About You" di latar belakang Candi Prambanan saat golden hour. Arrangesmen khusus: hanya gitar akustik, keyboard, dan vocal harmony. Tidak ada drum, tidak ada bass — hanya melodi murni dan lirik yang menyentuh.

Video ini direkam dalam satu take tanpa editing audio. Suara angin, suara burung, dan gema candi jadi bagian dari performa.',
    'https://www.youtube.com/embed/dQw4w9WgXcQ',
    '2024-10-30 17:30:00+07',
    'https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg',
    FALSE,
    FALSE,
    'Siti Rahayu'
),
(
    'Vinyl Hunting di Blok M: Temukan Harta Karun Chrisye Original Press',
    'vinyl-hunting-blok-m-chrisye-original-press',
    'Budaya',
    'Jalan-jalan ke toko-toko vinyl legendaris di Blok M bersama kolektor senior. Tips membedakan original press vs reissue, dan harga pasar terkini.',
    'Panduan lengkap vinyl hunting di Blok M, Jakarta. Mengunjungi: Aksara Records, Lokananta Jakarta, dan toko-toko tersembunyi di lorong-lorong Blok M Mall. Kolektor senior Budi (45) berbagi tips: cara cek matrix number, dead wax, label variation, dan kondisi sleeve/vinyl.

Bonus: temuan Chrisye "Badai Pasti Berlalu" original press 1977 kondisi mint — nilai pasar Rp15jt+. Video ini untuk pemula sampai kolektor advanced.',
    'https://www.youtube.com/embed/dQw4w9WgXcQ',
    '2024-10-22 15:00:00+07',
    'https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg',
    FALSE,
    FALSE,
    'Dewi Lestari'
),
(
    'Produksi Musik dengan AI: Demo Suno.ai + Logic Pro Workflow',
    'produksi-musik-ai-suno-logic-pro-workflow',
    'Teknologi',
    'Produsen Alam demo workflow: generate ide di Suno.ai, export stem, lanjut arrange di Logic Pro. Hasil: demo track siap mix dalam 30 menit.',
    'Tutorial praktis: menggunakan Suno.ai untuk generate chord progression, melodi, dan arrangement dasar -> export sebagai MIDI/audio stems -> import ke Logic Pro -> replace virtual instrument, tambah human touch, mixing.

Alam menunjukkan: prompt engineering untuk genre Indo-Dream Pop, cara handle hallucination AI, dan kapan harus stop generate dan mulai manual. Cocok untuk bedroom producer yang ingin percepat ide tanpa kehilangan kontrol kreatif.',
    'https://www.youtube.com/embed/dQw4w9WgXcQ',
    '2024-10-18 14:00:00+07',
    'https://img.youtube.com/vi/dQw4w9WgXcQ/maxresdefault.jpg',
    FALSE,
    FALSE,
    'Budi Santoso'
)
ON CONFLICT (slug) DO NOTHING;