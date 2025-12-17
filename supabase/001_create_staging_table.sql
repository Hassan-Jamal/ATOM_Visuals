-- ============================================================================
-- QA Automation Coverage Dashboard - Supabase Schema
-- 001: Create Staging Table for Raw CSV Data
-- ============================================================================
-- This table accepts the complete CSV data without any transformation.
-- It serves as the raw data layer and is NEVER queried directly by the frontend.
-- ============================================================================

-- Drop table if exists for clean re-runs
DROP TABLE IF EXISTS test_cases_raw CASCADE;

-- Create staging table for raw CSV imports
CREATE TABLE test_cases_raw (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  sr int,
  tc_id text,
  tags text,
  description text,
  preconditions text,
  expected_result text,
  priority text,
  module_feature text,
  automated text,
  recording text,
  created_at timestamp DEFAULT now()
);

-- Add comments for documentation
COMMENT ON TABLE test_cases_raw IS 'Staging table for raw CSV imports - contains all original attributes without transformation';
COMMENT ON COLUMN test_cases_raw.sr IS 'Serial number from CSV';
COMMENT ON COLUMN test_cases_raw.tc_id IS 'Test case identifier';
COMMENT ON COLUMN test_cases_raw.tags IS 'Test case tags/labels';
COMMENT ON COLUMN test_cases_raw.description IS 'Full test case description';
COMMENT ON COLUMN test_cases_raw.preconditions IS 'Test preconditions';
COMMENT ON COLUMN test_cases_raw.expected_result IS 'Expected test result';
COMMENT ON COLUMN test_cases_raw.priority IS 'Test priority (High/Medium/Low)';
COMMENT ON COLUMN test_cases_raw.module_feature IS 'Module or feature name';
COMMENT ON COLUMN test_cases_raw.automated IS 'Automation status (YES/NO)';
COMMENT ON COLUMN test_cases_raw.recording IS 'Recording reference if any';

-- Create index for faster lookups
CREATE INDEX idx_test_cases_raw_tc_id ON test_cases_raw(tc_id);
CREATE INDEX idx_test_cases_raw_created_at ON test_cases_raw(created_at DESC);

-- Enable Row Level Security (RLS)
ALTER TABLE test_cases_raw ENABLE ROW LEVEL SECURITY;

-- Create policy for authenticated access
CREATE POLICY "Allow public read access to test_cases_raw" ON test_cases_raw
  FOR SELECT USING (true);

CREATE POLICY "Allow public insert access to test_cases_raw" ON test_cases_raw
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Allow public update access to test_cases_raw" ON test_cases_raw
  FOR UPDATE USING (true);

CREATE POLICY "Allow public delete access to test_cases_raw" ON test_cases_raw
  FOR DELETE USING (true);

