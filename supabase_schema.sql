-- ==============================================================================
-- DATABASE SCHEMA: SISTEM SELEKSI CPNS 2026 - CAT ONLINE BKN
-- Platform: Supabase (PostgreSQL 15+)
-- Copyright (c) 2026 @ Computer Assisted Test. All Right Reserved.
-- ==============================================================================

-- 1. Enable Required Extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- 2. Create Schema / Table Profiles Peserta
CREATE TABLE IF NOT EXISTS public.cat_profiles (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    full_name VARCHAR(150),
    is_verified BOOLEAN DEFAULT FALSE,
    verification_token VARCHAR(64),
    otp_code VARCHAR(6),
    ip_address VARCHAR(45),
    remember_token TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Indexing for fast authentication lookup
CREATE INDEX IF NOT EXISTS idx_cat_profiles_username ON public.cat_profiles (username);
CREATE INDEX IF NOT EXISTS idx_cat_profiles_email ON public.cat_profiles (email);
CREATE INDEX IF NOT EXISTS idx_cat_profiles_otp ON public.cat_profiles (otp_code);

-- 3. Create Table Riwayat Hasil Tes Peserta (CAT SKD 110 Soal)
CREATE TABLE IF NOT EXISTS public.cat_test_results (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES public.cat_profiles(id) ON DELETE SET NULL,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    twk_score INTEGER NOT NULL DEFAULT 0,
    tiu_score INTEGER NOT NULL DEFAULT 0,
    tkp_score INTEGER NOT NULL DEFAULT 0,
    total_score INTEGER NOT NULL DEFAULT 0,
    is_passed BOOLEAN NOT NULL DEFAULT FALSE,
    digital_signature TEXT NOT NULL,
    duration_seconds INTEGER DEFAULT 0,
    answers_summary JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Indexing for leaderboard and history queries
CREATE INDEX IF NOT EXISTS idx_cat_results_user ON public.cat_test_results (username, email);
CREATE INDEX IF NOT EXISTS idx_cat_results_created ON public.cat_test_results (created_at DESC);

-- 4. Enable Row Level Security (RLS)
ALTER TABLE public.cat_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cat_test_results ENABLE ROW LEVEL SECURITY;

-- 5. Row Level Security Policies (Allow Anon Client Simulation Access)
-- Policy for Profiles
DROP POLICY IF EXISTS "Allow anon insert profiles" ON public.cat_profiles;
CREATE POLICY "Allow anon insert profiles" ON public.cat_profiles 
    FOR INSERT WITH CHECK (true);

DROP POLICY IF EXISTS "Allow anon select profiles" ON public.cat_profiles;
CREATE POLICY "Allow anon select profiles" ON public.cat_profiles 
    FOR SELECT USING (true);

DROP POLICY IF EXISTS "Allow anon update profiles" ON public.cat_profiles;
CREATE POLICY "Allow anon update profiles" ON public.cat_profiles 
    FOR UPDATE USING (true);

-- Policy for Test Results
DROP POLICY IF EXISTS "Allow anon insert test results" ON public.cat_test_results;
CREATE POLICY "Allow anon insert test results" ON public.cat_test_results 
    FOR INSERT WITH CHECK (true);

DROP POLICY IF EXISTS "Allow anon select test results" ON public.cat_test_results;
CREATE POLICY "Allow anon select test results" ON public.cat_test_results 
    FOR SELECT USING (true);

-- 6. Trigger to automatically update updated_at on profile edit
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = timezone('utc'::text, now());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trigger_cat_profiles_updated_at ON public.cat_profiles;
CREATE TRIGGER trigger_cat_profiles_updated_at
    BEFORE UPDATE ON public.cat_profiles
    FOR EACH ROW
    EXECUTE FUNCTION public.handle_updated_at();

-- Verification Query
-- SELECT * FROM public.cat_profiles;
-- SELECT * FROM public.cat_test_results;
