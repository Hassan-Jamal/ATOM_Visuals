-- ============================================================================
-- QA Automation Coverage Dashboard - Supabase Schema
-- 004: Create Analytics Views for Dashboard
-- ============================================================================
-- These views provide pre-aggregated data for the dashboard.
-- Frontend MUST consume these views only - no direct table access.
-- ============================================================================

-- Drop existing views for clean re-runs
DROP VIEW IF EXISTS module_automation_summary CASCADE;
DROP VIEW IF EXISTS priority_summary CASCADE;
DROP VIEW IF EXISTS overall_summary CASCADE;

-- ============================================================================
-- Main View: Module Automation Summary
-- ============================================================================
-- This is the PRIMARY view consumed by the dashboard
-- Provides per-module automation statistics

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

COMMENT ON VIEW module_automation_summary IS 'Primary dashboard view - automation coverage per module';

-- ============================================================================
-- View: Priority Summary
-- ============================================================================
-- Provides automation statistics grouped by priority level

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

COMMENT ON VIEW priority_summary IS 'Dashboard view - automation coverage by priority level';

-- ============================================================================
-- View: Overall Summary (KPI Data)
-- ============================================================================
-- Provides aggregate KPIs for the dashboard header cards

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

COMMENT ON VIEW overall_summary IS 'Dashboard KPI view - aggregate statistics';

-- ============================================================================
-- Grant Permissions
-- ============================================================================
-- Ensure views are accessible via the API

GRANT SELECT ON module_automation_summary TO anon, authenticated;
GRANT SELECT ON priority_summary TO anon, authenticated;
GRANT SELECT ON overall_summary TO anon, authenticated;

