-- ============================================================================
-- QA Automation Coverage Dashboard - Supabase Schema
-- 002: Create Clean Analytics Table
-- ============================================================================
-- This table contains transformed, normalized data for dashboard consumption.
-- Only required attributes are stored here for optimal query performance.
-- ============================================================================

-- Drop table if exists for clean re-runs
DROP TABLE IF EXISTS test_cases CASCADE;

-- Create clean analytics table
CREATE TABLE test_cases (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  tc_id text NOT NULL,
  module text NOT NULL,
  sub_module text,
  priority text CHECK (priority IN ('High', 'Medium', 'Low')),
  automation_status boolean,
  created_at timestamp DEFAULT now()
);

-- Add comments for documentation
COMMENT ON TABLE test_cases IS 'Clean analytics table - transformed data from staging for dashboard consumption';
COMMENT ON COLUMN test_cases.tc_id IS 'Test case identifier (from staging)';
COMMENT ON COLUMN test_cases.module IS 'Module name (transformed from module_feature)';
COMMENT ON COLUMN test_cases.sub_module IS 'Sub-module name if applicable';
COMMENT ON COLUMN test_cases.priority IS 'Test priority - constrained to High/Medium/Low';
COMMENT ON COLUMN test_cases.automation_status IS 'Boolean automation status (true = automated)';

-- Create indexes for optimal query performance
CREATE INDEX idx_test_cases_tc_id ON test_cases(tc_id);
CREATE INDEX idx_test_cases_module ON test_cases(module);
CREATE INDEX idx_test_cases_priority ON test_cases(priority);
CREATE INDEX idx_test_cases_automation_status ON test_cases(automation_status);
CREATE INDEX idx_test_cases_created_at ON test_cases(created_at DESC);

-- Composite index for common query patterns
CREATE INDEX idx_test_cases_module_automation ON test_cases(module, automation_status);

-- Enable Row Level Security (RLS)
ALTER TABLE test_cases ENABLE ROW LEVEL SECURITY;

-- Create policies for public access (adjust as needed for your auth requirements)
CREATE POLICY "Allow public read access to test_cases" ON test_cases
  FOR SELECT USING (true);

CREATE POLICY "Allow public insert access to test_cases" ON test_cases
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Allow public update access to test_cases" ON test_cases
  FOR UPDATE USING (true);

CREATE POLICY "Allow public delete access to test_cases" ON test_cases
  FOR DELETE USING (true);

-- Enable Realtime for this table
ALTER PUBLICATION supabase_realtime ADD TABLE test_cases;

