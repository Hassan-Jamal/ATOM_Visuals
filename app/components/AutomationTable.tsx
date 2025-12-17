'use client';

import { useMemo, useState } from 'react';
import { ModuleAutomationSummary, MAIN_MODULES } from '@/app/lib/supabase';
import {
  useReactTable,
  getCoreRowModel,
  getSortedRowModel,
  getFilteredRowModel,
  flexRender,
  createColumnHelper,
  SortingState,
} from '@tanstack/react-table';
import { ChevronUp, ChevronDown, ChevronsUpDown, Search } from 'lucide-react';

interface AutomationTableProps {
  data: ModuleAutomationSummary[];
  isLoading?: boolean;
}

const columnHelper = createColumnHelper<ModuleAutomationSummary>();

function ProgressBar({ percentage }: { percentage: number }) {
  const color = percentage >= 80 ? 'bg-emerald-500' : percentage >= 50 ? 'bg-amber-500' : 'bg-rose-500';
  const textColor = percentage >= 80 ? 'text-emerald-400' : percentage >= 50 ? 'text-amber-400' : 'text-rose-400';

  return (
    <div className="flex items-center gap-2">
      <div className="h-2 w-20 overflow-hidden rounded-full bg-slate-700">
        <div className={`h-full ${color}`} style={{ width: `${Math.min(100, percentage)}%` }} />
      </div>
      <span className={`text-xs font-semibold tabular-nums ${textColor}`}>
        {percentage.toFixed(1)}%
      </span>
    </div>
  );
}

function ModuleBadge({ module }: { module: string }) {
  const isMainModule = MAIN_MODULES.includes(module);
  const isSubModule = module.includes('>');
  
  let dotColor = 'bg-slate-400';
  if (isMainModule) dotColor = 'bg-sky-400';
  else if (isSubModule) dotColor = 'bg-violet-400';
  else if (['Login', 'Logout'].includes(module)) dotColor = 'bg-amber-400';
  else if (['Investigator', 'Sites'].includes(module)) dotColor = 'bg-teal-400';
  else if (['Rando Planning'].includes(module)) dotColor = 'bg-orange-400';

  return (
    <div className="flex items-center gap-2">
      <span className={`h-2 w-2 shrink-0 rounded-full ${dotColor}`} />
      <span className="text-sm font-medium text-white">{module}</span>
    </div>
  );
}

export default function AutomationTable({ data, isLoading }: AutomationTableProps) {
  const [sorting, setSorting] = useState<SortingState>([]);
  const [globalFilter, setGlobalFilter] = useState('');

  const columns = useMemo(
    () => [
      columnHelper.accessor('module', {
        header: 'Module',
        cell: info => <ModuleBadge module={info.getValue()} />,
      }),
      columnHelper.accessor('total_tests', {
        header: 'Total',
        cell: info => <span className="text-sm tabular-nums text-slate-300">{info.getValue()}</span>,
      }),
      columnHelper.accessor('automated', {
        header: 'Automated',
        cell: info => (
          <span className="flex items-center gap-1.5 text-sm tabular-nums">
            <span className="h-1.5 w-1.5 rounded-full bg-emerald-500" />
            <span className="text-emerald-400">{info.getValue()}</span>
          </span>
        ),
      }),
      columnHelper.accessor('not_automated', {
        header: 'Manual',
        cell: info => (
          <span className="flex items-center gap-1.5 text-sm tabular-nums">
            <span className="h-1.5 w-1.5 rounded-full bg-rose-500" />
            <span className="text-rose-400">{info.getValue()}</span>
          </span>
        ),
      }),
      columnHelper.accessor('automation_percentage', {
        header: 'Coverage',
        cell: info => <ProgressBar percentage={info.getValue()} />,
      }),
    ],
    []
  );

  const table = useReactTable({
    data,
    columns,
    state: { sorting, globalFilter },
    onSortingChange: setSorting,
    onGlobalFilterChange: setGlobalFilter,
    getCoreRowModel: getCoreRowModel(),
    getSortedRowModel: getSortedRowModel(),
    getFilteredRowModel: getFilteredRowModel(),
  });

  if (isLoading) {
    return (
      <div className="flex h-64 items-center justify-center rounded-lg border border-slate-800 bg-slate-900/50">
        <div className="h-6 w-6 animate-spin rounded-full border-2 border-emerald-500 border-t-transparent" />
      </div>
    );
  }

  return (
    <div className="overflow-hidden rounded-lg border border-slate-800 bg-slate-900/50">
      {/* Header */}
      <div className="border-b border-slate-800 p-4">
        <div className="flex items-center justify-between gap-4">
          <div>
            <h3 className="text-base font-semibold text-white">Module Details</h3>
            <p className="text-xs text-slate-500">Automation coverage breakdown</p>
          </div>
          
          {/* Search Bar */}
          <div className="relative w-52">
            <input
              type="text"
              value={globalFilter}
              onChange={e => setGlobalFilter(e.target.value)}
              placeholder="Search modules..."
              className="w-full h-9 rounded-lg border border-slate-700 bg-slate-800/80 px-3 pr-9 text-sm text-white placeholder-slate-500 outline-none focus:border-emerald-500 focus:ring-1 focus:ring-emerald-500"
            />
            <Search className="absolute right-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-500" />
          </div>
        </div>
      </div>

      {/* Table */}
      <div className="overflow-x-auto">
        <table className="w-full">
          <thead>
            {table.getHeaderGroups().map(headerGroup => (
              <tr key={headerGroup.id} className="border-b border-slate-800 bg-slate-800/30">
                {headerGroup.headers.map(header => (
                  <th key={header.id} className="px-4 py-3 text-left text-xs font-medium uppercase tracking-wider text-slate-400">
                    {header.isPlaceholder ? null : (
                      <button
                        className="flex items-center gap-1 hover:text-white transition-colors"
                        onClick={header.column.getToggleSortingHandler()}
                      >
                        {flexRender(header.column.columnDef.header, header.getContext())}
                        {{ asc: <ChevronUp className="h-3 w-3" />, desc: <ChevronDown className="h-3 w-3" /> }[header.column.getIsSorted() as string] ?? <ChevronsUpDown className="h-3 w-3 opacity-40" />}
                      </button>
                    )}
                  </th>
                ))}
              </tr>
            ))}
          </thead>
          <tbody className="divide-y divide-slate-800/50">
            {table.getRowModel().rows.length === 0 ? (
              <tr>
                <td colSpan={5} className="py-8 text-center text-sm text-slate-500">No modules found</td>
              </tr>
            ) : (
              table.getRowModel().rows.map(row => (
                <tr key={row.id} className="transition-colors hover:bg-slate-800/30">
                  {row.getVisibleCells().map(cell => (
                    <td key={cell.id} className="px-4 py-3">
                      {flexRender(cell.column.columnDef.cell, cell.getContext())}
                    </td>
                  ))}
                </tr>
              ))
            )}
          </tbody>
        </table>
      </div>

      {/* Footer */}
      <div className="border-t border-slate-800 px-4 py-3 text-xs text-slate-500">
        Showing {table.getFilteredRowModel().rows.length} of {data.length} modules
      </div>
    </div>
  );
}
