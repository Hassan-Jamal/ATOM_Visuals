'use client';

import { OverallSummary } from '@/app/lib/supabase';
import {
  PieChart,
  Pie,
  Cell,
  ResponsiveContainer,
  Tooltip,
} from 'recharts';

interface AutomationPieChartProps {
  data: OverallSummary | null;
  isLoading?: boolean;
}

const COLORS = ['#10b981', '#f43f5e'];

export default function AutomationPieChart({ data, isLoading }: AutomationPieChartProps) {
  if (isLoading) {
    return (
      <div className="flex items-center justify-center rounded-lg border border-slate-800 bg-slate-900/50 p-4 h-[420px]">
        <div className="h-8 w-8 animate-spin rounded-full border-4 border-emerald-500 border-t-transparent" />
      </div>
    );
  }

  if (!data || data.total_tests === 0) {
    return (
      <div className="flex items-center justify-center rounded-lg border border-slate-800 bg-slate-900/50 p-4 h-[420px]">
        <p className="text-slate-500">No data available</p>
      </div>
    );
  }

  const chartData = [
    { name: 'Automated', value: data.automated_tests },
    { name: 'Not Automated', value: data.not_automated_tests },
  ];

  const coveragePercent = data.automation_coverage_percentage?.toFixed(1) || '0';

  return (
    <div className="rounded-lg border border-slate-800 bg-slate-900/50 p-4">
      <div className="flex items-center justify-between mb-3">
        <div>
          <h3 className="text-base font-semibold text-white">Overall Coverage</h3>
          <p className="text-xs text-slate-500">Donut chart: Automated vs Manual</p>
        </div>
        <div className="flex items-center gap-4">
          <div className="flex items-center gap-1.5">
            <div className="w-2.5 h-2.5 rounded-full bg-emerald-500"></div>
            <span className="text-xs text-slate-400">{data.automated_tests} Auto</span>
          </div>
          <div className="flex items-center gap-1.5">
            <div className="w-2.5 h-2.5 rounded-full bg-rose-500"></div>
            <span className="text-xs text-slate-400">{data.not_automated_tests} Manual</span>
          </div>
        </div>
      </div>
      
      <div className="relative" style={{ height: '340px' }}>
        <ResponsiveContainer>
          <PieChart>
            <Pie
              data={chartData}
              cx="50%"
              cy="50%"
              innerRadius={90}
              outerRadius={130}
              paddingAngle={2}
              dataKey="value"
              stroke="none"
            >
              {chartData.map((entry, index) => (
                <Cell key={`cell-${index}`} fill={COLORS[index]} />
              ))}
            </Pie>
            <Tooltip 
              contentStyle={{ 
                backgroundColor: '#1e293b', 
                border: '1px solid #475569',
                borderRadius: '6px',
                color: '#fff',
                fontSize: '12px'
              }}
              formatter={(value: number, name: string) => [`${value} tests`, name]}
            />
          </PieChart>
        </ResponsiveContainer>
        
        {/* Center label */}
        <div className="absolute inset-0 flex items-center justify-center pointer-events-none">
          <div className="text-center">
            <div className="text-4xl font-bold text-white">{coveragePercent}%</div>
            <div className="text-sm text-slate-400">Coverage</div>
          </div>
        </div>
      </div>
    </div>
  );
}
