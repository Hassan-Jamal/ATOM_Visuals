import { createClient } from '@supabase/supabase-js';

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL!;
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!;

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

// ============================================================================
// Type Definitions
// ============================================================================

export interface ModuleAutomationSummary {
  module: string;
  total_tests: number;
  automated: number;
  not_automated: number;
  automation_percentage: number;
  parent_module?: string;
  display_order?: number;
}

export interface PrioritySummary {
  priority: string;
  total_tests: number;
  automated: number;
  not_automated: number;
  automation_percentage: number;
}

export interface OverallSummary {
  total_tests: number;
  automated_tests: number;
  not_automated_tests: number;
  automation_coverage_percentage: number;
  total_modules: number;
  high_priority_count: number;
  medium_priority_count: number;
  low_priority_count: number;
}

// Module ordering - Main modules first, then sub-modules
const MODULE_ORDER: { [key: string]: number } = {
  'Login': 1,
  'Logout': 2,
  'Leads': 3,
  'Leads>Subleads': 4,
  'Leads>Opportunities': 5,
  'Contacts': 6,
  'Dashboard': 7,
  'Opportunity': 8,
  'Capabilities': 9,
  'Investigator': 10,
  'Sites': 11,
  'Planning Modules': 12,
  'Rando Planning': 13,
};

// Main module groupings
export const MAIN_MODULES = ['Leads', 'Contacts', 'Dashboard', 'Opportunity', 'Capabilities', 'Planning Modules'];

function sortModules(data: ModuleAutomationSummary[]): ModuleAutomationSummary[] {
  return [...data].sort((a, b) => {
    const orderA = MODULE_ORDER[a.module] ?? 999;
    const orderB = MODULE_ORDER[b.module] ?? 999;
    return orderA - orderB;
  });
}

// ============================================================================
// Data Fetching Functions
// ============================================================================

export async function fetchModuleAutomationSummary(): Promise<ModuleAutomationSummary[]> {
  try {
    const { data, error } = await supabase
      .from('module_automation_summary')
      .select('*');

    if (error) {
      console.error('Error fetching module automation summary:', error.message);
      return [];
    }

    return sortModules(data || []);
  } catch (err) {
    console.error('Exception in fetchModuleAutomationSummary:', err);
    return [];
  }
}

export async function fetchPrioritySummary(): Promise<PrioritySummary[]> {
  try {
    const { data, error } = await supabase
      .from('priority_summary')
      .select('*');

    if (error) {
      console.error('Error fetching priority summary:', error.message);
      return [];
    }

    return data || [];
  } catch (err) {
    console.error('Exception in fetchPrioritySummary:', err);
    return [];
  }
}

export async function fetchOverallSummary(): Promise<OverallSummary | null> {
  try {
    const { data, error } = await supabase
      .from('overall_summary')
      .select('*')
      .single();

    if (error) {
      console.error('Error fetching overall summary:', error.message);
      return {
        total_tests: 0,
        automated_tests: 0,
        not_automated_tests: 0,
        automation_coverage_percentage: 0,
        total_modules: 0,
        high_priority_count: 0,
        medium_priority_count: 0,
        low_priority_count: 0,
      };
    }

    return data;
  } catch (err) {
    console.error('Exception in fetchOverallSummary:', err);
    return null;
  }
}

export async function fetchDashboardData() {
  const [moduleSummary, prioritySummary, overallSummary] = await Promise.all([
    fetchModuleAutomationSummary(),
    fetchPrioritySummary(),
    fetchOverallSummary(),
  ]);

  return {
    moduleSummary,
    prioritySummary,
    overallSummary,
  };
}

// ============================================================================
// Realtime Subscription
// ============================================================================

export function subscribeToTestCasesChanges(callback: () => void) {
  const channel = supabase
    .channel('qa-metrics')
    .on(
      'postgres_changes',
      { event: '*', schema: 'public', table: 'test_cases' },
      () => {
        callback();
      }
    )
    .subscribe();

  return channel;
}
