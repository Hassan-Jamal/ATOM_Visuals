-- ============================================================================
-- QA Automation Coverage Dashboard - Supabase Schema
-- 005: Sample Data for Testing
-- ============================================================================
-- This file contains sample data to test the dashboard.
-- Remove or replace with actual CSV imports in production.
-- ============================================================================

-- Clear existing data
TRUNCATE test_cases_raw CASCADE;
TRUNCATE test_cases CASCADE;

-- Insert sample raw data (simulating CSV import)
INSERT INTO test_cases_raw (sr, tc_id, tags, description, preconditions, expected_result, priority, module_feature, automated, recording) VALUES
(1, 'TC-001', 'login,auth', 'Verify user login with valid credentials', 'User exists in system', 'User logged in successfully', 'High', 'Authentication', 'YES', NULL),
(2, 'TC-002', 'login,auth', 'Verify user login with invalid credentials', 'User exists in system', 'Error message displayed', 'High', 'Authentication', 'YES', NULL),
(3, 'TC-003', 'login,auth', 'Verify password reset flow', 'User email registered', 'Reset email sent', 'Medium', 'Authentication', 'NO', NULL),
(4, 'TC-004', 'login,auth', 'Verify session timeout', 'User logged in', 'Session expires after timeout', 'Low', 'Authentication', 'NO', NULL),
(5, 'TC-005', 'dashboard,ui', 'Verify dashboard loads correctly', 'User logged in', 'Dashboard displayed', 'High', 'Dashboard', 'YES', NULL),
(6, 'TC-006', 'dashboard,ui', 'Verify KPI cards display data', 'Data exists', 'KPIs shown correctly', 'High', 'Dashboard', 'YES', NULL),
(7, 'TC-007', 'dashboard,ui', 'Verify chart rendering', 'Data exists', 'Charts rendered', 'Medium', 'Dashboard', 'NO', NULL),
(8, 'TC-008', 'reports,export', 'Verify PDF export', 'Report generated', 'PDF downloaded', 'High', 'Reports', 'YES', NULL),
(9, 'TC-009', 'reports,export', 'Verify Excel export', 'Report generated', 'Excel downloaded', 'High', 'Reports', 'NO', NULL),
(10, 'TC-010', 'reports,filter', 'Verify date range filter', 'Data exists', 'Filtered results shown', 'Medium', 'Reports', 'YES', NULL),
(11, 'TC-011', 'user,admin', 'Verify user creation', 'Admin logged in', 'User created', 'High', 'User Management', 'YES', NULL),
(12, 'TC-012', 'user,admin', 'Verify user deletion', 'User exists', 'User deleted', 'High', 'User Management', 'YES', NULL),
(13, 'TC-013', 'user,admin', 'Verify role assignment', 'User exists', 'Role assigned', 'Medium', 'User Management', 'NO', NULL),
(14, 'TC-014', 'user,admin', 'Verify permission matrix', 'Roles configured', 'Permissions applied', 'Medium', 'User Management', 'NO', NULL),
(15, 'TC-015', 'settings,config', 'Verify system settings save', 'Admin access', 'Settings saved', 'High', 'Settings', 'YES', NULL),
(16, 'TC-016', 'settings,config', 'Verify notification preferences', 'User logged in', 'Preferences saved', 'Low', 'Settings', 'NO', NULL),
(17, 'TC-017', 'api,integration', 'Verify API authentication', 'API key exists', 'Auth successful', 'High', 'API Integration', 'YES', NULL),
(18, 'TC-018', 'api,integration', 'Verify rate limiting', 'API access', 'Rate limit enforced', 'Medium', 'API Integration', 'YES', NULL),
(19, 'TC-019', 'api,integration', 'Verify webhook delivery', 'Webhook configured', 'Webhook received', 'Medium', 'API Integration', 'NO', NULL),
(20, 'TC-020', 'search,filter', 'Verify search functionality', 'Data exists', 'Results returned', 'High', 'Search', 'YES', NULL),
(21, 'TC-021', 'search,filter', 'Verify advanced filters', 'Data exists', 'Filtered correctly', 'Medium', 'Search', 'NO', NULL),
(22, 'TC-022', 'notification,alert', 'Verify email notifications', 'Email configured', 'Email sent', 'High', 'Notifications', 'YES', NULL),
(23, 'TC-023', 'notification,alert', 'Verify in-app notifications', 'User logged in', 'Notification shown', 'Medium', 'Notifications', 'YES', NULL),
(24, 'TC-024', 'notification,alert', 'Verify SMS notifications', 'Phone configured', 'SMS sent', 'Low', 'Notifications', 'NO', NULL),
(25, 'TC-025', 'data,import', 'Verify CSV import', 'File prepared', 'Data imported', 'High', 'Data Management', 'YES', NULL),
(26, 'TC-026', 'data,import', 'Verify data validation', 'Data imported', 'Validation errors shown', 'Medium', 'Data Management', 'NO', NULL),
(27, 'TC-027', 'data,backup', 'Verify backup creation', 'System running', 'Backup created', 'High', 'Data Management', 'YES', NULL),
(28, 'TC-028', 'data,backup', 'Verify backup restoration', 'Backup exists', 'Data restored', 'High', 'Data Management', 'NO', NULL),
(29, 'TC-029', 'audit,log', 'Verify audit log creation', 'Actions performed', 'Logs recorded', 'High', 'Audit', 'YES', NULL),
(30, 'TC-030', 'audit,log', 'Verify audit log filtering', 'Logs exist', 'Filtered results', 'Medium', 'Audit', 'YES', NULL);

-- Transform raw data to analytics
SELECT transform_raw_to_analytics();

-- Verify the transformation
SELECT 'Raw Data Count:', COUNT(*) FROM test_cases_raw;
SELECT 'Analytics Data Count:', COUNT(*) FROM test_cases;
SELECT 'Module Summary:' AS info;
SELECT * FROM module_automation_summary;
SELECT 'Overall Summary:' AS info;
SELECT * FROM overall_summary;

