-- ============================================================================
-- QA Automation Coverage Dashboard - Supabase Schema
-- 003: Create Idempotent Transform Function
-- ============================================================================
-- This function transforms raw staging data into analytics data.
-- It is IDEMPOTENT - safe to run multiple times without creating duplicates.
-- ============================================================================

-- Create function to transform raw data to analytics
CREATE OR REPLACE FUNCTION transform_raw_to_analytics()
RETURNS void AS $$
BEGIN
  -- Delete existing analytics data and re-insert from staging
  -- This ensures idempotency and handles updates to source data
  DELETE FROM test_cases;
  
  -- Insert transformed data from staging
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

-- Alternative: Upsert-based transformation (updates existing, inserts new)
CREATE OR REPLACE FUNCTION transform_raw_to_analytics_upsert()
RETURNS void AS $$
BEGIN
  -- Insert or update test cases from raw data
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
  WHERE tc_id IS NOT NULL AND tc_id != ''
  ON CONFLICT (tc_id) DO UPDATE SET
    module = EXCLUDED.module,
    sub_module = EXCLUDED.sub_module,
    priority = EXCLUDED.priority,
    automation_status = EXCLUDED.automation_status;
END;
$$ LANGUAGE plpgsql;

-- Create unique constraint for upsert functionality (if using upsert method)
-- Note: Run this only if you want to use the upsert-based transformation
-- ALTER TABLE test_cases ADD CONSTRAINT unique_tc_id UNIQUE (tc_id);

-- Create trigger to auto-transform on raw data insert
CREATE OR REPLACE FUNCTION trigger_transform_on_insert()
RETURNS TRIGGER AS $$
BEGIN
  -- Call the main transform function
  PERFORM transform_raw_to_analytics();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Optional: Create trigger that fires after bulk insert to staging table
-- Uncomment if you want automatic transformation on CSV upload
-- DROP TRIGGER IF EXISTS trg_transform_after_insert ON test_cases_raw;
-- CREATE TRIGGER trg_transform_after_insert
--   AFTER INSERT ON test_cases_raw
--   FOR EACH STATEMENT
--   EXECUTE FUNCTION trigger_transform_on_insert();

-- Add comment for the function
COMMENT ON FUNCTION transform_raw_to_analytics() IS 'Idempotent function to transform staging data to analytics table';

