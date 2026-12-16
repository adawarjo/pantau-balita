-- Perbarui referensi jadwal imunisasi rutin ke ketentuan Kemenkes terbaru.
-- Tidak mengubah catatan imunisasi maupun pengingat yang sudah dibuat pengguna.
DELETE FROM immunization_schedule;
INSERT INTO immunization_schedule (vaccine_name, dose_label, recommended_age_months, age_label, notes, source, sort_order) VALUES
('Hepatitis B (HB0)', 'Dosis lahir', 0, '0 bulan (< 24 jam)', 'Diberikan maksimal 24 jam setelah lahir', 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 10),
('BCG', 'Dosis 1', 1, '1 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 20),
('Polio tetes (b-OPV)', 'Dosis 1', 0, '0-1 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 30),
('DPT-HB-Hib-IPV (Heksavalen)', 'Dosis 1', 2, '2 bulan', 'Menggabungkan komponen DPT-HB-Hib dan IPV', 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 40),
('Polio tetes (b-OPV)', 'Dosis 2', 2, '2 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 50),
('PCV', 'Dosis 1', 2, '2 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 60),
('Rotavirus (RV)', 'Dosis 1', 2, '2 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 70),
('DPT-HB-Hib-IPV (Heksavalen)', 'Dosis 2', 3, '3 bulan', 'Menggabungkan komponen DPT-HB-Hib dan IPV', 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 80),
('Polio tetes (b-OPV)', 'Dosis 3', 3, '3 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 90),
('PCV', 'Dosis 2', 3, '3 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 100),
('Rotavirus (RV)', 'Dosis 2', 3, '3 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 110),
('DPT-HB-Hib-IPV (Heksavalen)', 'Dosis 3', 4, '4 bulan', 'Menggabungkan komponen DPT-HB-Hib dan IPV', 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 120),
('Polio tetes (b-OPV)', 'Dosis 4', 4, '4 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 130),
('Rotavirus (RV)', 'Dosis 3', 4, '4 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 140),
('Campak-Rubela (MR)', 'Dosis 1', 9, '9 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 150),
('Japanese Encephalitis (JE)', 'Dosis 1', 10, '10 bulan', 'Hanya untuk daerah tertentu', 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 160),
('PCV', 'Dosis 3 (lanjutan)', 12, '12 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 170),
('Vaksin yang mengandung DPT', 'Dosis lanjutan', 18, '18 bulan', 'Diutamakan DPT-HB-Hib (Pentavalen); Heksavalen bila Pentavalen tidak tersedia sesuai pemberitahuan Kemenkes', 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 180),
('Campak-Rubela (MR)', 'Dosis lanjutan', 18, '18 bulan', NULL, 'KMK Kemenkes HK.01.07/MENKES/1098/2024 jo. 35/2025 dan perubahan 2026', 190);
