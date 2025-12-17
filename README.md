# ATOM Test Cases Report

A real-time QA Automation Coverage Dashboard built with Next.js, Supabase, and Recharts.

## Features

- 📊 **Real-time Charts** - Bar chart and Donut chart with live updates
- 📈 **KPI Cards** - Total tests, automated, manual, coverage percentage
- 📋 **Module Table** - Sortable and searchable data table
- 🔄 **Live Updates** - Supabase Realtime integration
- 📱 **Responsive** - Works on all devices

## Tech Stack

- **Frontend**: Next.js 16 (App Router), React 19, TypeScript
- **Styling**: Tailwind CSS
- **Charts**: Recharts
- **Table**: TanStack Table
- **Backend**: Supabase (PostgreSQL + Realtime)
- **Icons**: Lucide React

## Getting Started

1. Clone the repository
2. Install dependencies:
   ```bash
   npm install
   ```

3. Create `.env.local` file with your Supabase credentials:
   ```
   NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your_anon_key
   ```

4. Run the SQL files in Supabase:
   - `supabase/schema.sql` - Creates tables and views
   - `supabase/import_atom_complete.sql` - Imports test data
   - `supabase/fix_permissions.sql` - Sets up permissions

5. Start the development server:
   ```bash
   npm run dev
   ```

6. Open [http://localhost:3000/dashboard](http://localhost:3000/dashboard)

## Deployment

Deploy to Vercel:
1. Push code to GitHub
2. Import project in Vercel
3. Add environment variables in Vercel dashboard
4. Deploy!

## License

MIT
