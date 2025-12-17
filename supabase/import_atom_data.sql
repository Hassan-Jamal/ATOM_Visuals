-- ============================================================================
-- ATOM Test Cases - Direct SQL Import
-- ============================================================================
-- Run this in Supabase SQL Editor after running schema.sql
-- ============================================================================

-- Clear existing data (optional - remove if you want to append)
TRUNCATE test_cases_raw CASCADE;
TRUNCATE test_cases CASCADE;

-- Insert ATOM Test Cases Data
INSERT INTO test_cases_raw (sr, tc_id, tags, description, preconditions, expected_result, priority, module_feature, automated, recording) VALUES
(1, 'TC_01', '@regression @smoke', 'Validate that user can login to ATOM', 'User should have account on ATOM', 'User successfully logged in to ATOM', 'High', 'Login', 'YES', NULL),
(2, 'TC_02', '@regression @smoke', 'Validate that user can logout from ATOM', 'User is logged in to ATOM', 'After clicking on top right icon of homepage, user successfully logged out of ATOM', 'Medium', 'Logout', 'YES', NULL),
(3, 'TC_03', NULL, 'Verify user is able to navigate to Leads screen', 'User is logged in to ATOM', 'User is able to view Leads screen', 'High', 'Leads', 'YES', 'https://jam.dev/c/79a46096-3497-44ac-b7a9-5d8645fa16e9'),
(4, 'TC_04', NULL, 'Verify whether ATOM logo is clickable from Leads screen', 'User is on Leads screen', 'Logo should be clickable and user will navigate to homepage', 'Low', 'Leads', 'YES', 'https://jam.dev/c/79a46096-3497-44ac-b7a9-5d8645fa16e9'),
(5, 'TC_05', NULL, 'Verify whether CREATE LEAD button is clickable on Leads screen', 'User is on Leads screen', 'CREATE LEAD button should be clickable and Create Lead popup screen will appear on clicking that', 'High', 'Leads', 'YES', 'https://jam.dev/c/ad48ebe2-41ae-4db2-b060-6fcb31c92f8a'),
(6, 'TC_06', NULL, 'Verify user is able to view Leads detail screen', 'User is on Leads screen', 'user is able to view Leads detail screen by clicking on toggle', 'High', 'Leads', 'YES', 'https://jam.dev/c/a13caad6-b1ce-4a58-bae0-5ead5f47d14a'),
(7, 'TC_07', NULL, 'Verify user is able to mark a lead as inactive', 'User is on Leads screen', 'user successfully marked the lead as inactive', 'Medium', 'Leads', 'YES', 'https://jam.dev/c/0af53aa0-e517-4269-b4ed-c2d73874acc8'),
(8, 'TC_08', NULL, 'Verify user is able to view Inactive leads', 'User is on Leads screen', 'User is able to view inactive leads', 'High', 'Leads', 'YES', 'https://jam.dev/c/c61eeb1e-372a-4ed3-953a-725d21aa0426'),
(9, 'TC_09', NULL, 'Verify user is able to mark a lead as active', 'User is on Leads screen', 'user successfully marked the lead as active', 'Medium', 'Leads', 'YES', 'https://jam.dev/c/5495b3bd-5ec8-49c3-8f2f-2f204e034302'),
(10, 'TC_10', NULL, 'Verify user is able to apply filter on any field on Leads screen', 'User is on Leads screen', 'User is able to apply filter', 'Medium', 'Leads', 'YES', 'https://jam.dev/c/5495b3bd-5ec8-49c3-8f2f-2f204e034302'),
(11, 'TC_11', NULL, 'Verify user is able to clear filter on Leads screen by clicking on Clear Filters button', 'User has applied filter on Leads screen', 'User is able to clear filter on Leads screen', 'Medium', 'Leads', 'YES', 'https://jam.dev/c/c80cbb0f-9779-4353-af34-0ace71c5c6e8'),
(12, 'TC_12', NULL, 'Verify whether user is able to click on Edit option of lead', 'User is on Leads detail screen', 'User should be able to click on Edit option', 'High', 'Leads', 'YES', 'https://jam.dev/c/c95351ef-c915-4a78-b027-2f13f0ec7a53'),
(13, 'TC_13', NULL, 'Verify user is able to edit all fields of Leads', 'User is on Edit Lead page', 'User should be able to edit all fields', 'High', 'Leads', 'YES', 'https://jam.dev/c/1afca6a9-ad67-4e42-a8c5-39d0bb2fde6e'),
(14, 'TC_14', NULL, 'Verify whether user can attach attachments from Edit lead screen', 'User is on Edit Lead screen', 'User should be able to attach attachments', 'Medium', 'Leads', 'YES', 'https://jam.dev/c/ccf20821-654f-4c93-bd46-eba2d6e14a8c'),
(15, 'TC_15', NULL, 'Verify user is able to attach attachments by using Attachments option on Leads detail screen', 'User has opened detail view of Lead', 'User should be able to attach attachments', 'High', 'Leads', 'YES', 'https://jam.dev/c/f73816b5-1cdb-48d6-9204-e4b6a091ea36'),
(16, 'TC_16', NULL, 'Verify Sublead icon is clickable on Leads detail screen', 'User is on Leads detail screen', 'User is able to click on Sublead icon and Subleads appear on clicking that icon', 'High', 'Leads', 'YES', 'https://jam.dev/c/62790d4a-ebe9-4176-b7cb-83e6c6244164'),
(17, 'TC_17', NULL, 'Verify user is able to click on Add SubLead button', 'User is on Subleads screen', 'User is able to click on Add SubLead button and a popup screen will appear on clicking Add Sublead button so that user can add Sub Lead', 'High', 'Leads>Subleads', 'YES', 'https://jam.dev/c/a6177488-a8d1-49e7-87b1-8042b6f9b23b'),
(18, 'TC_18', NULL, 'Verify user is able to click on Active/Inactive toggle of sublead', 'User is on Subleads screen', 'Active/Inactive toggle should be clickable', 'High', 'Leads>Subleads', 'YES', NULL),
(19, 'TC_19', NULL, 'Verify whether Edit icon is clickable', 'User is on Subleads screen', 'User is able to click on Edit icon', 'Medium', 'Leads>Subleads', 'YES', 'https://jam.dev/c/3ef648c1-59df-4de6-b5b3-0a6fe17717b0'),
(20, 'TC_20', NULL, 'Verify Opportunity List icon is clickable on Leads detail screen', 'User is on Leads detail screen', 'User is able to click on Opportunity List icon and Opportunities appear on clicking that icon', 'High', 'Leads', 'YES', 'https://jam.dev/c/eb0aa112-4056-4a8d-980b-09111fc24c4b'),
(21, 'TC_21', NULL, 'Verify user is able to click on Add Opportunity icon', 'User is on Opportunity List screen', 'User is able to click on Add Opportunity icon and Create Opportunity popup screen will appear', 'High', 'Leads>Opportunities', 'YES', 'https://jam.dev/c/eb0aa112-4056-4a8d-980b-09111fc24c4b'),
(22, 'TC_22', NULL, 'Verify whether Edit icon is clickable', 'User is on Opportunity List screen', 'User is able to click on Edit icon of particular opportunity', 'Medium', 'Leads>Opportunities', 'YES', 'https://jam.dev/c/257c5db6-270c-4096-8165-e804489bcf29'),
(23, 'TC_23', NULL, 'Verify Expand icon is clickable on Leads detail screen', 'User is on Leads detail screen', 'Expand icon is clickable', 'Low', 'Leads', 'YES', 'https://jam.dev/c/5b33b268-66cc-48d2-b29a-c7766fcb165f');

-- ============================================================================
-- ADD MORE TEST CASES BELOW (copy the format above)
-- ============================================================================
-- Example:
-- (24, 'TC_24', NULL, 'Description here', 'Precondition', 'Expected Result', 'High', 'ModuleName', 'YES', NULL),

-- ============================================================================
-- Transform raw data to analytics table
-- ============================================================================
SELECT transform_raw_to_analytics();

-- ============================================================================
-- Verify the import
-- ============================================================================
SELECT 'Raw Data Count:' AS info, COUNT(*) AS count FROM test_cases_raw;
SELECT 'Analytics Data Count:' AS info, COUNT(*) AS count FROM test_cases;
SELECT * FROM module_automation_summary;
SELECT * FROM overall_summary;

