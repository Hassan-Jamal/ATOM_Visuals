-- ============================================================================
-- Fix Permissions for Views
-- ============================================================================
-- Run this in Supabase SQL Editor if you're getting permission errors
-- ============================================================================

-- Grant SELECT permissions on all views to anon and authenticated roles
GRANT SELECT ON module_automation_summary TO anon;
GRANT SELECT ON module_automation_summary TO authenticated;
GRANT SELECT ON priority_summary TO anon;
GRANT SELECT ON priority_summary TO authenticated;
GRANT SELECT ON overall_summary TO anon;
GRANT SELECT ON overall_summary TO authenticated;

-- Also grant on the base tables
GRANT SELECT ON test_cases TO anon;
GRANT SELECT ON test_cases TO authenticated;
GRANT SELECT ON test_cases_raw TO anon;
GRANT SELECT ON test_cases_raw TO authenticated;

-- Verify views exist and have data
SELECT 'module_automation_summary' AS view_name, COUNT(*) AS row_count FROM module_automation_summary;
SELECT 'priority_summary' AS view_name, COUNT(*) AS row_count FROM priority_summary;
SELECT 'overall_summary' AS view_name, COUNT(*) AS row_count FROM overall_summary;

