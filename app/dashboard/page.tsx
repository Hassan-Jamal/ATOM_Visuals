'use client';

import { useEffect, useState, useCallback } from 'react';
import {
  supabase,
  fetchDashboardData,
  subscribeToTestCasesChanges,
  ModuleAutomationSummary,
  OverallSummary,
} from '@/app/lib/supabase';
import KPICards from '@/app/components/KPICards';
import AutomationBarChart from '@/app/components/AutomationBarChart';
import AutomationPieChart from '@/app/components/AutomationPieChart';
import AutomationTable from '@/app/components/AutomationTable';
import { RefreshCw, FlaskConical } from 'lucide-react';

interface DashboardData {
  moduleSummary: ModuleAutomationSummary[];
  overallSummary: OverallSummary | null;
}

export default function DashboardPage() {
  const [data, setData] = useState<DashboardData>({
    moduleSummary: [],
    overallSummary: null,
  });
  const [isLoading, setIsLoading] = useState(true);
  const [isRefreshing, setIsRefreshing] = useState(false);
  const [lastUpdated, setLastUpdated] = useState<Date | null>(null);

  const loadData = useCallback(async (showRefreshing = false) => {
    try {
      if (showRefreshing) setIsRefreshing(true);
      const dashboardData = await fetchDashboardData();
      setData({
        moduleSummary: dashboardData.moduleSummary,
        overallSummary: dashboardData.overallSummary,
      });
      setLastUpdated(new Date());
    } catch (err) {
      console.error('Error loading dashboard data:', err);
    } finally {
      setIsLoading(false);
      setIsRefreshing(false);
    }
  }, []);

  useEffect(() => {
    loadData();
  }, [loadData]);

  useEffect(() => {
    const channel = subscribeToTestCasesChanges(() => {
      loadData(true);
    });
    return () => {
      supabase.removeChannel(channel);
    };
  }, [loadData]);

  const formatTime = (date: Date) => {
    return date.toLocaleTimeString('en-US', {
      hour: '2-digit',
      minute: '2-digit',
    });
  };

  return (
    <div className="min-h-screen w-full bg-slate-950">
      {/* Header - Full Width */}
      <header className="sticky top-0 z-50 w-full border-b border-slate-800 bg-slate-950/95 backdrop-blur-sm">
        <div className="flex h-16 items-center justify-between px-4 sm:px-6">
          {/* Logo & Title */}
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-gradient-to-br from-emerald-500 to-teal-600 shadow-lg shadow-emerald-500/20">
              <FlaskConical className="h-5 w-5 text-white" />
            </div>
            <div>
              <h1 className="text-lg font-bold text-white">ATOM Test Cases Report</h1>
              <p className="text-xs text-slate-500">QA Automation Dashboard</p>
            </div>
          </div>

          {/* Right side */}
          <div className="flex items-center gap-4">
            {lastUpdated && (
              <span className="hidden text-xs text-slate-500 lg:block">
                Updated: {formatTime(lastUpdated)}
              </span>
            )}
            
            {/* Live indicator */}
            <div className="flex items-center gap-2 rounded-full bg-emerald-500/10 px-3 py-1.5 text-xs font-medium text-emerald-400">
              <span className="relative flex h-2 w-2">
                <span className="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-75"></span>
                <span className="relative inline-flex h-2 w-2 rounded-full bg-emerald-400"></span>
              </span>
              <span>Live</span>
            </div>

            {/* Refresh button */}
            <button
              onClick={() => loadData(true)}
              disabled={isRefreshing}
              className="flex h-9 items-center gap-2 rounded-lg bg-slate-800 px-4 text-sm font-medium text-slate-300 transition-colors hover:bg-slate-700 hover:text-white disabled:opacity-50"
            >
              <RefreshCw className={`h-4 w-4 ${isRefreshing ? 'animate-spin' : ''}`} />
              <span className="hidden sm:inline">Refresh</span>
            </button>
          </div>
        </div>
      </header>

      {/* Main Content - Full Width */}
      <main className="w-full px-4 py-6 sm:px-6">
        {/* KPI Cards */}
        <section className="mb-6">
          <KPICards data={data.overallSummary} isLoading={isLoading} />
        </section>

        {/* Charts Row */}
        <section className="mb-6 grid gap-6 xl:grid-cols-2">
          <AutomationBarChart data={data.moduleSummary} isLoading={isLoading} />
          <AutomationPieChart data={data.overallSummary} isLoading={isLoading} />
        </section>

        {/* Table */}
        <section className="mb-6">
          <AutomationTable data={data.moduleSummary} isLoading={isLoading} />
        </section>
      </main>

      {/* Footer */}
      <footer className="border-t border-slate-800 py-4">
        <p className="text-center text-xs text-slate-600">
          ATOM Test Cases Report © 2024 • Real-time QA Dashboard
        </p>
      </footer>
    </div>
  );
}
