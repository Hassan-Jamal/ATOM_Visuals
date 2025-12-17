'use client';

import { ModuleAutomationSummary } from '@/app/lib/supabase';
import {
  BarChart,
  Bar,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
} from 'recharts';

interface AutomationBarChartProps {
  data: ModuleAutomationSummary[];
  isLoading?: boolean;
}

export default function AutomationBarChart({ data, isLoading }: AutomationBarChartProps) {
  if (isLoading) {
    return (
      <div className="flex items-center justify-center rounded-lg border border-slate-800 bg-slate-900/50 p-4 h-[420px]">
        <div className="h-8 w-8 animate-spin rounded-full border-4 border-emerald-500 border-t-transparent" />
      </div>
    );
  }

  if (!data || data.length === 0) {
    return (
      <div className="flex items-center justify-center rounded-lg border border-slate-800 bg-slate-900/50 p-4 h-[420px]">
        <p className="text-slate-500">No data available</p>
      </div>
    );
  }

  const chartData = data.map(item => ({
    name: item.module,
    Automated: item.automated,
    'Not Automated': item.not_automated,
  }));

  return (
    <div className="rounded-lg border border-slate-800 bg-slate-900/50 p-4">
      <div className="flex items-center justify-between mb-3">
        <div>
          <h3 className="text-base font-semibold text-white">Automation by Module</h3>
          <p className="text-xs text-slate-500">Stacked bar: Automated vs Not Automated</p>
        </div>
        <div className="flex items-center gap-4">
          <div className="flex items-center gap-1.5">
            <div className="w-2.5 h-2.5 rounded-sm bg-emerald-500"></div>
            <span className="text-xs text-slate-400">Automated</span>
          </div>
          <div className="flex items-center gap-1.5">
            <div className="w-2.5 h-2.5 rounded-sm bg-rose-500"></div>
            <span className="text-xs text-slate-400">Not Automated</span>
          </div>
        </div>
      </div>
      
      <div style={{ width: '100%', height: '340px' }}>
        <ResponsiveContainer>
          <BarChart 
            data={chartData} 
            margin={{ top: 5, right: 5, left: -15, bottom: 80 }}
          >
            <CartesianGrid strokeDasharray="3 3" stroke="#334155" vertical={false} />
            <XAxis 
              dataKey="name" 
              tick={{ fill: '#94a3b8', fontSize: 10 }}
              tickLine={{ stroke: '#475569' }}
              axisLine={{ stroke: '#475569' }}
              angle={-45}
              textAnchor="end"
              interval={0}
            />
            <YAxis 
              tick={{ fill: '#94a3b8', fontSize: 10 }}
              tickLine={{ stroke: '#475569' }}
              axisLine={{ stroke: '#475569' }}
              width={30}
            />
            <Tooltip 
              contentStyle={{ 
                backgroundColor: '#1e293b', 
                border: '1px solid #475569',
                borderRadius: '6px',
                color: '#fff',
                fontSize: '12px'
              }}
            />
            <Bar dataKey="Automated" stackId="a" fill="#10b981" />
            <Bar dataKey="Not Automated" stackId="a" fill="#f43f5e" radius={[3, 3, 0, 0]} />
          </BarChart>
        </ResponsiveContainer>
      </div>
    </div>
  );
}
