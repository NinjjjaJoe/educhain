import type { Metadata } from 'next'
import './globals.css'

export const metadata: Metadata = {
  title: 'EduChain | Blockchain Education Credentials',
  description: 'Decentralized academic credentials, verified degrees, and trustless education records on blockchain.',
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  )
}
