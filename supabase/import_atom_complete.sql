-- ============================================================================
-- ATOM Test Cases - COMPLETE SQL Import (All Modules)
-- ============================================================================
-- Run this AFTER schema.sql in Supabase SQL Editor
-- Total Test Cases: 92
-- Modules: Login, Logout, Leads, Contacts, Dashboard, Opportunity, 
--          Capabilities (Investigator, Sites), Planning Modules (Rando Planning)
-- ============================================================================

-- Clear existing data
TRUNCATE test_cases_raw CASCADE;
TRUNCATE test_cases CASCADE;

-- ============================================================================
-- 1. LEAD MODULE (TC_01 - TC_23)
-- ============================================================================
INSERT INTO test_cases_raw (sr, tc_id, tags, description, preconditions, expected_result, priority, module_feature, automated, recording) VALUES
(1, 'TC_01', '@regression @smoke', 'Validate that user can login to ATOM', 'User should have account on ATOM', 'User successfully logged in to ATOM', 'High', 'Login', 'YES', NULL),
(2, 'TC_02', '@regression @smoke', 'Validate that user can logout from ATOM', 'User is logged in to ATOM', 'After clicking on top right icon of homepage, user successfully logged out of ATOM', 'Medium', 'Logout', 'YES', NULL),
(3, 'TC_03', NULL, 'Verify user is able to navigate to Leads screen', 'User is logged in to ATOM', 'User is able to view Leads screen', 'High', 'Leads', 'YES', NULL),
(4, 'TC_04', NULL, 'Verify whether ATOM logo is clickable from Leads screen', 'User is on Leads screen', 'Logo should be clickable and user will navigate to homepage', 'Low', 'Leads', 'YES', NULL),
(5, 'TC_05', NULL, 'Verify whether CREATE LEAD button is clickable on Leads screen', 'User is on Leads screen', 'CREATE LEAD button should be clickable and Create Lead popup screen will appear on clicking that', 'High', 'Leads', 'YES', NULL),
(6, 'TC_06', NULL, 'Verify user is able to view Leads detail screen', 'User is on Leads screen', 'user is able to view Leads detail screen by clicking on toggle', 'High', 'Leads', 'YES', NULL),
(7, 'TC_07', NULL, 'Verify user is able to mark a lead as inactive', 'User is on Leads screen', 'user successfully marked the lead as inactive', 'Medium', 'Leads', 'YES', NULL),
(8, 'TC_08', NULL, 'Verify user is able to view Inactive leads', 'User is on Leads screen', 'User is able to view inactive leads', 'High', 'Leads', 'YES', NULL),
(9, 'TC_09', NULL, 'Verify user is able to mark a lead as active', 'User is on Leads screen', 'user successfully marked the lead as active', 'Medium', 'Leads', 'YES', NULL),
(10, 'TC_10', NULL, 'Verify user is able to apply filter on any field on Leads screen', 'User is on Leads screen', 'User is able to apply filter', 'Medium', 'Leads', 'YES', NULL),
(11, 'TC_11', NULL, 'Verify user is able to clear filter on Leads screen by clicking on Clear Filters button', 'User has applied filter on Leads screen', 'User is able to clear filter on Leads screen', 'Medium', 'Leads', 'YES', NULL),
(12, 'TC_12', NULL, 'Verify whether user is able to click on Edit option of lead', 'User is on Leads detail screen', 'User should be able to click on Edit option', 'High', 'Leads', 'YES', NULL),
(13, 'TC_13', NULL, 'Verify user is able to edit all fields of Leads', 'User is on Edit Lead page', 'User should be able to edit all fields', 'High', 'Leads', 'YES', NULL),
(14, 'TC_14', NULL, 'Verify whether user can attach attachments from Edit lead screen', 'User is on Edit Lead screen', 'User should be able to attach attachments', 'Medium', 'Leads', 'YES', NULL),
(15, 'TC_15', NULL, 'Verify user is able to attach attachments by using Attachments option on Leads detail screen', 'User has opened detail view of Lead', 'User should be able to attach attachments', 'High', 'Leads', 'YES', NULL),
(16, 'TC_16', NULL, 'Verify Sublead icon is clickable on Leads detail screen', 'User is on Leads detail screen', 'User is able to click on Sublead icon and Subleads appear on clicking that icon', 'High', 'Leads', 'YES', NULL),
(17, 'TC_17', NULL, 'Verify user is able to click on Add SubLead button', 'User is on Subleads screen', 'User is able to click on Add SubLead button and a popup screen will appear on clicking Add Sublead button so that user can add Sub Lead', 'High', 'Leads>Subleads', 'YES', NULL),
(18, 'TC_18', NULL, 'Verify user is able to click on Active/Inactive toggle of sublead', 'User is on Subleads screen', 'Active/Inactive toggle should be clickable', 'High', 'Leads>Subleads', 'YES', NULL),
(19, 'TC_19', NULL, 'Verify whether Edit icon is clickable', 'User is on Subleads screen', 'User is able to click on Edit icon', 'Medium', 'Leads>Subleads', 'YES', NULL),
(20, 'TC_20', NULL, 'Verify Opportunity List icon is clickable on Leads detail screen', 'User is on Leads detail screen', 'User is able to click on Opportunity List icon and Opportunities appear on clicking that icon', 'High', 'Leads', 'YES', NULL),
(21, 'TC_21', NULL, 'Verify user is able to click on Add Opportunity icon', 'User is on Opportunity List screen', 'User is able to click on Add Opportunity icon and Create Opportunity popup screen will appear', 'High', 'Leads>Opportunities', 'YES', NULL),
(22, 'TC_22', NULL, 'Verify whether Edit icon is clickable', 'User is on Opportunity List screen', 'User is able to click on Edit icon of particular opportunity', 'Medium', 'Leads>Opportunities', 'YES', NULL),
(23, 'TC_23', NULL, 'Verify Expand icon is clickable on Leads detail screen', 'User is on Leads detail screen', 'Expand icon is clickable', 'Low', 'Leads', 'YES', NULL),

-- ============================================================================
-- 2. CONTACTS MODULE (TC_24 - TC_34)
-- ============================================================================
(24, 'TC_24', NULL, 'Verify user is able to navigate to Contacts screen', 'User is logged in to ATOM', 'User is able to view Contacts screen', 'High', 'Contacts', 'YES', NULL),
(25, 'TC_25', NULL, 'Verify whether ATOM logo is clickable from Contacts screen', 'User is on Contacts screen', 'Logo should be clickable and user will navigate to homepage', 'Low', 'Contacts', 'YES', NULL),
(26, 'TC_26', NULL, 'Verify whether New Contact button is clickable on Contacts screen', 'User is on Contacts screen', 'New Contact button should be clickable and New Contact popup screen will appear on clicking that', 'High', 'Contacts', 'YES', NULL),
(27, 'TC_27', NULL, 'Verify whether Import button is clickable on Contacts screen', 'User is on Contacts screen', 'Import button should be clickable and Import popup screen will appear on clicking that', 'High', 'Contacts', 'YES', NULL),
(28, 'TC_28', NULL, 'Verify whether Download CSV Template button is clickable on Import screen', 'User is on Import screen', 'Download CSV Template button should be clickable and CSV will be downloaded on clicking that', 'Medium', 'Contacts', 'YES', NULL),
(29, 'TC_29', NULL, 'Verify whether Browse Computer button is clickable on Import screen', 'User is on Import screen', 'Browse Computer button should be clickable and it allows user to select file from computer', 'High', 'Contacts', 'YES', NULL),
(30, 'TC_30', NULL, 'Verify import functionality on contacts module', 'User has selected CSV file after clicking Browse Computer button on Import screen', 'Contacts in CSV file should be added in contacts list after import and success message will appear on screen', 'High', 'Contacts', 'YES', NULL),
(31, 'TC_31', NULL, 'Verify Delete icon is clickable', 'User is on Contacts screen', 'Delete icon should be clickable and confirmation popup should appear on screen to select yes or No', 'High', 'Contacts', 'YES', NULL),
(32, 'TC_32', NULL, 'Verify user is able to delete contact', 'User is on Contacts screen', 'On clicking delete icon of contact, contact will get deleted and success message will appear on screen', 'High', 'Contacts', 'YES', NULL),
(33, 'TC_33', NULL, 'Verify View icon is clickable', 'User is on Contacts screen', 'View icon should be clickable and popup screen will appear that will show Details, Activity logs and opportunities', 'Medium', 'Contacts', 'YES', NULL),
(34, 'TC_34', NULL, 'Verify edit icon is clickable', 'User is on Contacts screen', 'Edit icon should be clickable and Edit Contact popup screen will appear', 'High', 'Contacts', 'YES', NULL),

-- ============================================================================
-- 3. DASHBOARD MODULE (TC_36 - TC_43)
-- ============================================================================
(36, 'TC_36', NULL, 'Verify user is able to view Study journey Dashboard', 'User is logged in to ATOM', 'user is able to view Study journey Dashboard after clicking on Study journey Dashboard option under Dashboards', 'High', 'Dashboard', 'YES', NULL),
(37, 'TC_37', NULL, 'Verify user is able to view BD Dashboard', 'User is logged in to ATOM', 'user is able to view BD Dashboard after clicking on BD Dashboard option under Dashboards', 'High', 'Dashboard', 'YES', NULL),
(38, 'TC_38', NULL, 'Verify user is able to view Subject Activity Dashboard', 'User is logged in to ATOM', 'user is able to view Subject Activity Dashboard after clicking on Subject Activity Dashboard option under Dashboards', 'High', 'Dashboard', 'YES', NULL),
(39, 'TC_39', NULL, 'Verify user is able to view SSU Metrices report', 'User is logged in to ATOM', 'user is able to view SSU Metrices report after clicking on SSU Metrices report option under Dashboards', 'High', 'Dashboard', 'YES', NULL),
(40, 'TC_40', NULL, 'Verify user is able to view Rando Plan dashboard', 'User is logged in to ATOM', 'user is able to view Rando Plan dashboard after clicking on Rando Plan dashboard option under Dashboards', 'High', 'Dashboard', 'YES', NULL),
(41, 'TC_41', NULL, 'Verify user is able to view Visits dashboard', 'User is logged in to ATOM', 'user is able to view Visits dashboard after clicking on Visits dashboard option under Dashboards', 'High', 'Dashboard', 'YES', NULL),
(42, 'TC_42', NULL, 'Verify user is able to view Site Activity Dashboard', 'User is logged in to ATOM', 'user is able to view Site Activity Dashboard after clicking on Site Activity Dashboard option under Dashboards', 'High', 'Dashboard', 'YES', NULL),
(43, 'TC_43', NULL, 'Verify user is able to view Monthly Visits Projection Report', 'User is logged in to ATOM', 'user is able to view Monthly Visits Projection Report after clicking on Monthly Visits Projection Report option under Dashboards', 'High', 'Dashboard', 'YES', NULL),

-- ============================================================================
-- 4. OPPORTUNITY MODULE (TC_44 - TC_63)
-- ============================================================================
(44, 'TC_44', NULL, 'Verify user is able to navigate to Opportunity screen', 'User is logged in to ATOM', 'User is able to view Opportunity screen', 'High', 'Opportunity', 'YES', NULL),
(45, 'TC_45', NULL, 'Verify whether ATOM logo is clickable from Opportunity screen', 'User is on Opportunity screen', 'Logo should be clickable and user will navigate to homepage', 'Low', 'Opportunity', 'YES', NULL),
(46, 'TC_46', NULL, 'Verify user is able to view Opportunity detail screen', 'User is on Opportunity screen', 'user is able to view Opportunity detail screen by clicking on toggle', 'High', 'Opportunity', 'YES', NULL),
(47, 'TC_47', NULL, 'Verify user is able to apply filter on any field on Opportunity screen', 'User is on Opportunity screen', 'User is able to apply filter', 'High', 'Opportunity', 'YES', NULL),
(48, 'TC_48', NULL, 'Verify user is able to clear filter on Opportunity screen by clicking on Clear Filters button', 'User has applied filter on Opportunity screen', 'User is able to clear filter on Opportunity screen', 'High', 'Opportunity', 'YES', NULL),
(49, 'TC_49', NULL, 'Verify user is able to export excel sheet through opportunity module', 'User is on Opportunity screen', 'user is able to export excel sheet by clicking on Export icon on top right corner of opportunity page', 'High', 'Opportunity', 'YES', NULL),
(50, 'TC_50', NULL, 'Verify user is able to view all Pipeline opportunities', 'User is on Opportunity screen', 'User is able to view all Pipeline opportunities by clicking on Pipeline option on top of grid', 'Medium', 'Opportunity', 'YES', NULL),
(51, 'TC_51', NULL, 'Verify user is able to view all Startup opportunities', 'User is on Opportunity screen', 'User is able to view all Startup opportunities by clicking on Startup option on top of grid', 'Medium', 'Opportunity', 'YES', NULL),
(52, 'TC_52', NULL, 'Verify user is able to view all Enrolling opportunities', 'User is on Opportunity screen', 'User is able to view all Enrolling opportunities by clicking on Enrolling option on top of grid', 'Medium', 'Opportunity', 'YES', NULL),
(53, 'TC_53', NULL, 'Verify user is able to view all Maintenance opportunities', 'User is on Opportunity screen', 'User is able to view all Maintenance opportunities by clicking on Maintenance option on top of grid', 'Medium', 'Opportunity', 'YES', NULL),
(54, 'TC_54', NULL, 'Verify user is able to view all Closed opportunities', 'User is on Opportunity screen', 'User is able to view all Closed opportunities by clicking on Closed option on top of grid', 'Medium', 'Opportunity', 'YES', NULL),
(55, 'TC_55', NULL, 'Verify user is able to edit any field through opportunity grid', 'User is on Opportunity screen', 'User is able to edit any field (that allow updation through grid) through opportunity grid', 'High', 'Opportunity', 'YES', NULL),
(56, 'TC_56', NULL, 'Verify Opportunity Details option is clickable on opportunity detail screen', 'User is on opportunity detail screen', 'Opportunity Details option is clickable on opportunity detail screen and it shows several option after clicking it', 'Medium', 'Opportunity', 'NO', NULL),
(57, 'TC_57', NULL, 'Verify Opportunity Stats option is clickable on opportunity detail screen', 'User is on opportunity detail screen', 'Opportunity Stats option is clickable on opportunity detail screen and it shows several option after clicking it', 'Medium', 'Opportunity', 'NO', NULL),
(58, 'TC_58', NULL, 'Verify Staff Information option is clickable on opportunity detail screen', 'User is on opportunity detail screen', 'Staff Information option is clickable on opportunity detail screen and it shows several option after clicking it', 'Medium', 'Opportunity', 'NO', NULL),
(59, 'TC_59', NULL, 'Verify Siblings option is clickable on opportunity detail screen', 'User is on opportunity detail screen', 'Siblings option is clickable on opportunity detail screen and it shows all siblings after clicking it', 'Medium', 'Opportunity', 'NO', NULL),
(60, 'TC_60', NULL, 'Verify Contacts option is clickable on opportunity detail screen', 'User is on opportunity detail screen', 'Contacts option is clickable on opportunity detail screen and two buttons will appear New Contact and Existing Contact', 'Medium', 'Opportunity', 'YES', NULL),
(61, 'TC_61', NULL, 'Verify Notes option is clickable on opportunity detail screen', 'User is on opportunity detail screen', 'Notes option is clickable on opportunity detail screen and Note button will appear', 'Medium', 'Opportunity', 'YES', NULL),
(62, 'TC_62', NULL, 'Verify +Note button is clickable on opportunity detail screen under Notes option', 'User has opened Notes option on opportunity detail screen', 'Note button is clickable and Add Note popup will appear', 'Medium', 'Opportunity', 'YES', NULL),
(63, 'TC_63', NULL, 'Verify user can add note through Add Note popup', 'User has clicked on Note button under Notes option on opportunity detail screen', 'User is able to add note', 'High', 'Opportunity', 'YES', NULL),

-- ============================================================================
-- 5. CAPABILITIES MODULE - INVESTIGATOR (TC_64 - TC_73)
-- ============================================================================
(64, 'TC_64', NULL, 'Verify user is able to navigate to Investigators screen', 'User is logged in to ATOM', 'User is able to view Investigator screen', 'High', 'Capabilities', 'YES', NULL),
(65, 'TC_65', NULL, 'Verify user is able to navigate to Site screen', 'User is logged in to ATOM', 'User is able to view Site screen', 'High', 'Capabilities', 'YES', NULL),
(66, 'TC_66', NULL, 'Verify user can view all Active Investigators', 'User is on Investigator page', 'User can view all Active Investigators by clicking on Active option on top', 'Medium', 'Investigator', 'YES', NULL),
(67, 'TC_67', NULL, 'Verify user can view all In-Active Investigators', 'User is on Investigator page', 'User can view all In-Active Investigators by clicking on In-Active option on top', 'Medium', 'Investigator', 'YES', NULL),
(68, 'TC_68', NULL, 'Verify user can search any investigator through search bar', 'User is on Investigator page', 'user can search any investigator through search bar', 'Medium', 'Investigator', 'YES', NULL),
(69, 'TC_69', NULL, 'Verify user is able to view profile of Investigator', 'User is on Investigator page', 'user is able to view profile of Investigator by clicking on profile icon', 'Medium', 'Investigator', 'YES', NULL),
(70, 'TC_70', NULL, 'Verify edit icon is clickable', 'User is on Investigator page', 'Edit icon is clickable and Update investigator popup appears on clicking that', 'High', 'Investigator', 'YES', NULL),
(71, 'TC_71', NULL, 'Verify user can mark an investigator as inactive', 'User is on Investigator page', 'user can mark an investigator as inactive by clicking on green toggle next to that investigator', 'High', 'Investigator', 'YES', NULL),
(72, 'TC_72', NULL, 'Verify user can mark an investigator as active', 'User is on Investigator page', 'user can mark an investigator as active by clicking on red toggle next to that investigator after adding site to that inactive investigator', 'High', 'Investigator', 'YES', NULL),
(73, 'TC_73', NULL, 'Verify Create New button is clickable', 'User is on Investigator page', 'Create New button is clickable and Create new investigator popup appears on clicking that', 'High', 'Investigator', 'YES', NULL),

-- ============================================================================
-- 5. CAPABILITIES MODULE - SITES (TC_74 - TC_82)
-- ============================================================================
(74, 'TC_74', NULL, 'Verify user can view all Active Sites', 'User is on Site page', 'User can view all Active Sites by clicking on Active option on top', 'Medium', 'Sites', 'YES', NULL),
(75, 'TC_75', NULL, 'Verify user can view all In-Active Sites', 'User is on Site page', 'User can view all In-Active Sites by clicking on In-Active option on top', 'Medium', 'Sites', 'YES', NULL),
(76, 'TC_76', NULL, 'Verify user can search any Site through search bar', 'User is on Site page', 'user can search any Site through search bar', 'Medium', 'Sites', 'YES', NULL),
(77, 'TC_77', NULL, 'Verify user can sort sites in Ascending order', 'User is on Site page', 'user can sort sites in Ascending order by clicking on Ascending option in Sort dropdown', 'Medium', 'Sites', 'YES', NULL),
(78, 'TC_78', NULL, 'Verify user can sort sites in Descending order', 'User is on Site page', 'user can sort sites in Descending order by clicking on Descending option in Sort dropdown', 'Medium', 'Sites', 'YES', NULL),
(79, 'TC_79', NULL, 'Verify site overview icon is clickable', 'User is on Site page', 'site overview icon is clickable and Manage Sites page will open', 'Medium', 'Sites', 'YES', NULL),
(80, 'TC_80', NULL, 'Verify edit icon is clickable', 'User is on Site page', 'Edit icon is clickable and Update Site popup appears on clicking that', 'High', 'Sites', 'YES', NULL),
(81, 'TC_81', NULL, 'Verify user can mark a Site as inactive', 'User is on Site page', 'user can mark a site as inactive by clicking on green toggle next to that Site', 'High', 'Sites', 'YES', NULL),
(82, 'TC_82', NULL, 'Verify user can mark a Site as active', 'User is on Site page', 'user can mark a Site as active by clicking on red toggle next to that Site', 'High', 'Sites', 'YES', NULL),

-- ============================================================================
-- 6. PLANNING MODULES - RANDO PLANNING (TC_83 - TC_92)
-- ============================================================================
(83, 'TC_83', NULL, 'Verify Planning Modules option is clickable from top', 'User is logged in to ATOM', 'Planning Modules option is clickable from top and on clicking that 5 options appears', 'High', 'Planning Modules', 'NO', NULL),
(84, 'TC_84', NULL, 'Verify user is able to navigate to Rando Planning under Planning modules', 'User is logged in to ATOM', 'user is able to navigate to Rando Planning under Planning modules', 'High', 'Rando Planning', 'NO', NULL),
(85, 'TC_85', NULL, 'Verify on Rando Planning page a published plan exists', 'User is on Rando Planning page', 'On Rando Planning page a plan exists with status Publish', 'High', 'Rando Planning', 'NO', NULL),
(86, 'TC_86', NULL, 'Verify user can search any plan using the search bar on Rando Planning page', 'User is on Rando Planning page', 'user can search any plan using the search bar', 'High', 'Rando Planning', 'NO', NULL),
(87, 'TC_87', NULL, 'Verify user is able to apply filter on any field on Rando Planning page', 'User is on Rando Planning page', 'User is able to apply filter', 'High', 'Rando Planning', 'NO', NULL),
(88, 'TC_88', NULL, 'Verify user is able to clear filter on Rando planning page', 'User has applied filter on Rando planning page', 'User is able to clear filter on Rando planning page', 'High', 'Rando Planning', 'NO', NULL),
(89, 'TC_89', NULL, 'Verify Create New button is clickable on Rando planning page', 'User is on Rando Planning page', 'Create New button is clickable and Create Plan popup appears on clicking that button', 'High', 'Rando Planning', 'NO', NULL),
(90, 'TC_90', NULL, 'Verify user is able to create a private plan', 'User is on Rando Planning page', 'User is able to create a private plan on Rando Planning page', 'High', 'Rando Planning', 'NO', NULL),
(91, 'TC_91', NULL, 'Verify user is able to delete the private plan that user created before', 'User is on Rando Planning page', 'Verify user is able to delete the private plan by clicking on delete icon next to private plan', 'High', 'Rando Planning', 'NO', NULL),
(92, 'TC_92', NULL, 'Verify edit icon is clickable', 'User is on Rando Planning page', 'Edit icon is clickable next to plan and Enrollment Date Range popup appears on clicking that icon', 'High', 'Rando Planning', 'NO', NULL);

-- ============================================================================
-- Transform raw data to analytics table
-- ============================================================================
SELECT transform_raw_to_analytics();

-- ============================================================================
-- Verify the import - Check counts
-- ============================================================================
SELECT '✅ IMPORT COMPLETE!' AS status;
SELECT 'Total Raw Records:' AS metric, COUNT(*) AS count FROM test_cases_raw;
SELECT 'Total Analytics Records:' AS metric, COUNT(*) AS count FROM test_cases;

-- Module Summary
SELECT '📊 MODULE AUTOMATION SUMMARY' AS report;
SELECT * FROM module_automation_summary;

-- Overall Summary
SELECT '🎯 OVERALL SUMMARY' AS report;
SELECT * FROM overall_summary;

