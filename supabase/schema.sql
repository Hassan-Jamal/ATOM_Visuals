-- ============================================================================
-- QA Automation Coverage Dashboard - Complete Supabase Schema
-- ============================================================================
-- This file combines all schema files for easy single-file deployment.
-- Run this file in Supabase SQL Editor to set up the entire database.
-- ============================================================================

-- ============================================================================
-- 1. STAGING TABLE (Raw CSV Data)
-- ============================================================================
DROP TABLE IF EXISTS test_cases_raw CASCADE;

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

CREATE INDEX idx_test_cases_raw_tc_id ON test_cases_raw(tc_id);
CREATE INDEX idx_test_cases_raw_created_at ON test_cases_raw(created_at DESC);

ALTER TABLE test_cases_raw ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow public read access to test_cases_raw" ON test_cases_raw
  FOR SELECT USING (true);

CREATE POLICY "Allow public insert access to test_cases_raw" ON test_cases_raw
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Allow public update access to test_cases_raw" ON test_cases_raw
  FOR UPDATE USING (true);

CREATE POLICY "Allow public delete access to test_cases_raw" ON test_cases_raw
  FOR DELETE USING (true);

-- ============================================================================
-- 2. ANALYTICS TABLE (Clean Transformed Data)
-- ============================================================================
DROP TABLE IF EXISTS test_cases CASCADE;

CREATE TABLE test_cases (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  tc_id text NOT NULL,
  module text NOT NULL,
  sub_module text,
  priority text CHECK (priority IN ('High', 'Medium', 'Low')),
  automation_status boolean,
  created_at timestamp DEFAULT now()
);

CREATE INDEX idx_test_cases_tc_id ON test_cases(tc_id);
CREATE INDEX idx_test_cases_module ON test_cases(module);
CREATE INDEX idx_test_cases_priority ON test_cases(priority);
CREATE INDEX idx_test_cases_automation_status ON test_cases(automation_status);
CREATE INDEX idx_test_cases_created_at ON test_cases(created_at DESC);
CREATE INDEX idx_test_cases_module_automation ON test_cases(module, automation_status);

ALTER TABLE test_cases ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow public read access to test_cases" ON test_cases
  FOR SELECT USING (true);

CREATE POLICY "Allow public insert access to test_cases" ON test_cases
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Allow public update access to test_cases" ON test_cases
  FOR UPDATE USING (true);

CREATE POLICY "Allow public delete access to test_cases" ON test_cases
  FOR DELETE USING (true);

-- Enable Realtime
ALTER PUBLICATION supabase_realtime ADD TABLE test_cases;

-- ============================================================================
-- 3. TRANSFORM FUNCTION
-- ============================================================================
CREATE OR REPLACE FUNCTION transform_raw_to_analytics()
RETURNS void AS $$
BEGIN
  DELETE FROM test_cases;
  
  INSERT INTO test_cases (tc_id, module, sub_module, priority, automation_status)
  SELECT
    tc_id,
    COALESCE(NULLIF(TRIM(module_feature), ''), 'Unassigned') AS module,
    NULL AS sub_module,
    CASE 
      WHEN UPPER(TRIM(priority)) = 'HIGH' THEN 'High'
      WHEN UPPER(TRIM(priority)) = 'MEDIUM' THEN 'Medium'
      WHEN UPPER(TRIM(priority)) = 'LOW' THEN 'Low'
      ELSE NULL
    END AS priority,
    UPPER(TRIM(automated)) = 'YES' AS automation_status
  FROM test_cases_raw
  WHERE tc_id IS NOT NULL AND tc_id != '';
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- 4. ANALYTICS VIEWS
-- ============================================================================
DROP VIEW IF EXISTS module_automation_summary CASCADE;
DROP VIEW IF EXISTS priority_summary CASCADE;
DROP VIEW IF EXISTS overall_summary CASCADE;

-- Module Automation Summary (Primary Dashboard View)
CREATE VIEW module_automation_summary AS
SELECT
  module,
  COUNT(*) AS total_tests,
  COUNT(*) FILTER (WHERE automation_status = true) AS automated,
  COUNT(*) FILTER (WHERE automation_status = false OR automation_status IS NULL) AS not_automated,
  ROUND(
    (COUNT(*) FILTER (WHERE automation_status = true)::decimal / NULLIF(COUNT(*), 0)) * 100,
    2
  ) AS automation_percentage
FROM test_cases
GROUP BY module
ORDER BY module;

-- Priority Summary View
CREATE VIEW priority_summary AS
SELECT
  COALESCE(priority, 'Unassigned') AS priority,
  COUNT(*) AS total_tests,
  COUNT(*) FILTER (WHERE automation_status = true) AS automated,
  COUNT(*) FILTER (WHERE automation_status = false OR automation_status IS NULL) AS not_automated,
  ROUND(
    (COUNT(*) FILTER (WHERE automation_status = true)::decimal / NULLIF(COUNT(*), 0)) * 100,
    2
  ) AS automation_percentage
FROM test_cases
GROUP BY priority
ORDER BY 
  CASE priority
    WHEN 'High' THEN 1
    WHEN 'Medium' THEN 2
    WHEN 'Low' THEN 3
    ELSE 4
  END;

-- Overall Summary View (KPIs)
CREATE VIEW overall_summary AS
SELECT
  COUNT(*) AS total_tests,
  COUNT(*) FILTER (WHERE automation_status = true) AS automated_tests,
  COUNT(*) FILTER (WHERE automation_status = false OR automation_status IS NULL) AS not_automated_tests,
  ROUND(
    (COUNT(*) FILTER (WHERE automation_status = true)::decimal / NULLIF(COUNT(*), 0)) * 100,
    2
  ) AS automation_coverage_percentage,
  COUNT(DISTINCT module) AS total_modules,
  COUNT(DISTINCT CASE WHEN priority = 'High' THEN id END) AS high_priority_count,
  COUNT(DISTINCT CASE WHEN priority = 'Medium' THEN id END) AS medium_priority_count,
  COUNT(DISTINCT CASE WHEN priority = 'Low' THEN id END) AS low_priority_count
FROM test_cases;

-- Grant Permissions
GRANT SELECT ON module_automation_summary TO anon, authenticated;
GRANT SELECT ON priority_summary TO anon, authenticated;
GRANT SELECT ON overall_summary TO anon, authenticated;

