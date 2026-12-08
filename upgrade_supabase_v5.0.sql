-- ============================================================================
-- MIGRASI SUPABASE CBT PRO v4.2 -> v4.3
-- Anda dapat menjalankan file ini (atau langsung menjalankan ulang seluruh
-- `supabase_setup.sql` karena seluruh perintah sudah idempotent / aman).
-- ============================================================================
ALTER TABLE public.questions ADD COLUMN IF NOT EXISTS "ImagePosition" TEXT DEFAULT 'bottom';
ALTER TABLE public.exams ADD COLUMN IF NOT EXISTS "MaxCheatViolations" INT DEFAULT 0;
ALTER TABLE public.exams ADD COLUMN IF NOT EXISTS "MinSubmitMinutes" INT DEFAULT 0;
ALTER TABLE public.exams ADD COLUMN IF NOT EXISTS "ManualExamURL" TEXT DEFAULT '';
ALTER TABLE public.exams ADD COLUMN IF NOT EXISTS "MaxNonEssayScore" DOUBLE PRECISION DEFAULT 100;
ALTER TABLE public.exam_participants ADD COLUMN IF NOT EXISTS "MonitoringCleared" TEXT DEFAULT 'FALSE';

-- Setelah menjalankan ALTER TABLE di atas, jalankan pula bagian fungsi
-- `cbt_submit_exam_internal` dan `cbt_api` dari `supabase_setup.sql`
-- (atau langsung jalankan seluruh `supabase_setup.sql` di Supabase SQL Editor).
ALTER TABLE public.students ADD COLUMN IF NOT EXISTS "PlainPassword" TEXT DEFAULT '';
ALTER TABLE public.classes ADD COLUMN IF NOT EXISTS "Major" TEXT DEFAULT '';
-- Jalankan ulang fungsi cbt_get_public_settings dan cbt_rpc dari supabase_setup.sql untuk memperbarui RPC v5.0
