import type { Metadata, Viewport } from "next";
import { Inter } from "next/font/google";
import "./globals.css";

const inter = Inter({
  subsets: ["latin"],
  variable: "--font-sans",
  display: "swap",
});

export const viewport: Viewport = {
  width: 'device-width',
  initialScale: 1,
  maximumScale: 5,
  themeColor: '#0a0f1a',
};

export const metadata: Metadata = {
  title: "ATOM Test Cases Report",
  description: "QA Automation Coverage Dashboard - Track test automation progress across all modules",
  keywords: ["ATOM", "QA", "automation", "testing", "dashboard", "coverage"],
  authors: [{ name: "QA Team" }],
  openGraph: {
    title: "ATOM Test Cases Report",
    description: "QA Automation Coverage Dashboard",
    type: "website",
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en" className="dark">
      <body className={`${inter.variable} font-sans antialiased bg-[#0a0f1a]`}>
        {children}
      </body>
    </html>
  );
}
