import "./globals.css";
import type { ReactNode } from "react";

export const metadata = {
  title: "Agenda SaaS",
  description: "Agenda online para estética e serviços"
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="pt-BR">
      <body className="min-h-screen antialiased">{children}</body>
    </html>
  );
}
