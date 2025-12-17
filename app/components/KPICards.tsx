'use client';

import { OverallSummary } from '@/app/lib/supabase';
import { 
  FileText, 
  CheckCircle, 
  XCircle, 
  TrendingUp,
  Layers,
  AlertTriangle,
  AlertCircle,
  Info
} from 'lucide-react';

interface KPICardsProps {
  data: OverallSummary | null;
  isLoading?: boolean;
}

interface KPICardProps {
  title: string;
  value: string | number;
  subtitle: string;
  icon: React.ReactNode;
  iconBg: string;
  iconColor: string;
  valueColor: string;
  isLoading?: boolean;
}

function KPICard({ title, value, subtitle, icon, iconBg, iconColor, valueColor, isLoading }: KPICardProps) {
  return (
    <div className="rounded-lg border border-slate-800 bg-slate-900/50 p-3 sm:p-4">
      <div className="flex items-start justify-between gap-2">
        <div className="min-w-0 flex-1">
          {isLoading ? (
            <div className="h-6 w-12 animate-pulse rounded bg-slate-700 sm:h-8 sm:w-16" />
          ) : (
            <p className={`text-xl font-bold sm:text-2xl ${valueColor}`}>{value}</p>
          )}
          <p className="mt-0.5 truncate text-xs font-medium text-slate-300 sm:text-sm">{title}</p>
          <p className="truncate text-[10px] text-slate-500 sm:text-xs">{subtitle}</p>
        </div>
        <div className={`shrink-0 rounded-lg p-1.5 sm:p-2 ${iconBg}`}>
          <div className={`${iconColor} [&>svg]:h-3.5 [&>svg]:w-3.5 sm:[&>svg]:h-4 sm:[&>svg]:w-4`}>{icon}</div>
        </div>
      </div>
    </div>
  );
}

export default function KPICards({ data, isLoading }: KPICardsProps) {
  return (
    <div className="grid grid-cols-2 gap-2 sm:gap-3 md:gap-4 lg:grid-cols-4">
      <KPICard
        title="Total Test Cases"
        value={data?.total_tests ?? 0}
        subtitle="All test cases"
        icon={<FileText />}
        iconBg="bg-sky-500/10"
        iconColor="text-sky-400"
        valueColor="text-sky-400"
        isLoading={isLoading}
      />
      
      <KPICard
        title="Automated Tests"
        value={data?.automated_tests ?? 0}
        subtitle="Successfully automated"
        icon={<CheckCircle />}
        iconBg="bg-emerald-500/10"
        iconColor="text-emerald-400"
        valueColor="text-emerald-400"
        isLoading={isLoading}
      />
      
      <KPICard
        title="Not Automated"
        value={data?.not_automated_tests ?? 0}
        subtitle="Pending automation"
        icon={<XCircle />}
        iconBg="bg-rose-500/10"
        iconColor="text-rose-400"
        valueColor="text-rose-400"
        isLoading={isLoading}
      />
      
      <KPICard
        title="Coverage"
        value={data?.automation_coverage_percentage ? `${data.automation_coverage_percentage}%` : '0%'}
        subtitle="Overall coverage"
        icon={<TrendingUp />}
        iconBg="bg-violet-500/10"
        iconColor="text-violet-400"
        valueColor="text-violet-400"
        isLoading={isLoading}
      />

      <KPICard
        title="Total Modules"
        value={data?.total_modules ?? 0}
        subtitle="Active modules"
        icon={<Layers />}
        iconBg="bg-slate-500/10"
        iconColor="text-slate-400"
        valueColor="text-slate-300"
        isLoading={isLoading}
      />
      
      <KPICard
        title="High Priority"
        value={data?.high_priority_count ?? 0}
        subtitle="Critical tests"
        icon={<AlertTriangle />}
        iconBg="bg-red-500/10"
        iconColor="text-red-400"
        valueColor="text-red-400"
        isLoading={isLoading}
      />
      
      <KPICard
        title="Medium Priority"
        value={data?.medium_priority_count ?? 0}
        subtitle="Standard tests"
        icon={<AlertCircle />}
        iconBg="bg-amber-500/10"
        iconColor="text-amber-400"
        valueColor="text-amber-400"
        isLoading={isLoading}
      />
      
      <KPICard
        title="Low Priority"
        value={data?.low_priority_count ?? 0}
        subtitle="Minor tests"
        icon={<Info />}
        iconBg="bg-green-500/10"
        iconColor="text-green-400"
        valueColor="text-green-400"
        isLoading={isLoading}
      />
    </div>
  );
}
