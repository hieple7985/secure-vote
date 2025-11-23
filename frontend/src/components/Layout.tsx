import { ReactNode } from 'react'
import { Link } from 'react-router-dom'
import { ConnectButton } from '@mysten/dapp-kit'
import { Vote, Plus, History } from 'lucide-react'

interface LayoutProps {
  children: ReactNode
}

export default function Layout({ children }: LayoutProps) {
  return (
    <div className="min-h-screen flex flex-col">
      <header className="sticky top-0 z-50 w-full border-b bg-white/95 backdrop-blur supports-[backdrop-filter]:bg-white/60">
        <div className="container mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex h-16 items-center justify-between">
            <div className="flex items-center gap-8">
              <Link to="/" className="flex items-center gap-2">
                <div className="flex h-10 w-10 items-center justify-center rounded-lg bg-gradient-to-br from-primary-600 to-secondary-600">
                  <Vote className="h-6 w-6 text-white" />
                </div>
                <span className="text-xl font-bold">
                  <span className="text-primary-600">Secure</span>
                  <span className="text-gray-900">Vote</span>
                </span>
              </Link>

              <nav className="hidden md:flex items-center gap-6">
                <Link
                  to="/"
                  className="text-sm font-medium text-gray-600 hover:text-gray-900 transition-colors"
                >
                  Elections
                </Link>
                <Link
                  to="/my-votes"
                  className="text-sm font-medium text-gray-600 hover:text-gray-900 transition-colors flex items-center gap-1"
                >
                  <History className="h-4 w-4" />
                  My Votes
                </Link>
                <Link
                  to="/create"
                  className="text-sm font-medium text-gray-600 hover:text-gray-900 transition-colors flex items-center gap-1"
                >
                  <Plus className="h-4 w-4" />
                  Create Election
                </Link>
              </nav>
            </div>

            <div className="flex items-center gap-4">
              <ConnectButton />
            </div>
          </div>
        </div>
      </header>

      <main className="flex-1">
        {children}
      </main>

      <footer className="border-t bg-gray-50">
        <div className="container mx-auto px-4 sm:px-6 lg:px-8 py-8">
          <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
            <div>
              <h3 className="font-semibold text-gray-900 mb-3">SecureVote</h3>
              <p className="text-sm text-gray-600">
                Privacy-first blockchain voting powered by the Sui ecosystem.
              </p>
            </div>
            
            <div>
              <h3 className="font-semibold text-gray-900 mb-3">Powered By</h3>
              <ul className="space-y-2 text-sm text-gray-600">
                <li>🔒 Seal - Encryption</li>
                <li>💾 Walrus - Storage</li>
                <li>🔐 Nautilus - Privacy</li>
                <li>⚡ Enoki - Onboarding</li>
              </ul>
            </div>

            <div>
              <h3 className="font-semibold text-gray-900 mb-3">Resources</h3>
              <ul className="space-y-2 text-sm">
                <a href="#" className="text-gray-600 hover:text-gray-900 block">
                  Documentation
                </a>
                <a href="#" className="text-gray-600 hover:text-gray-900 block">
                  GitHub
                </a>
                <a href="#" className="text-gray-600 hover:text-gray-900 block">
                  Audit Trail
                </a>
              </ul>
            </div>
          </div>

          <div className="mt-8 pt-8 border-t text-center text-sm text-gray-600">
            <p>© 2025 SecureVote. Built for Sui Hackathon Marbella 2025.</p>
          </div>
        </div>
      </footer>
    </div>
  )
}
