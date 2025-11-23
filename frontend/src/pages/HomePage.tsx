import { Link } from 'react-router-dom'
import { Vote, Shield, Database, Lock, Zap } from 'lucide-react'

export default function HomePage() {
  return (
    <div className="flex flex-col">
      <section className="relative overflow-hidden bg-gradient-to-br from-primary-600 via-primary-700 to-secondary-700 py-20 sm:py-32">
        <div className="container mx-auto px-4 sm:px-6 lg:px-8">
          <div className="mx-auto max-w-3xl text-center">
            <div className="mb-8 inline-flex items-center justify-center rounded-full bg-white/10 px-4 py-2 backdrop-blur-sm">
              <span className="text-sm font-medium text-white">Powered by Sui Ecosystem</span>
            </div>
            
            <h1 className="mb-6 text-4xl font-bold tracking-tight text-white sm:text-6xl">
              Secure, Private, Verifiable Voting
            </h1>
            
            <p className="mb-10 text-lg text-primary-100 sm:text-xl">
              SecureVote leverages blockchain technology to ensure election integrity, 
              voter privacy, and transparent results verification.
            </p>
            
            <div className="flex flex-col sm:flex-row gap-4 justify-center">
              <Link
                to="/create"
                className="inline-flex items-center justify-center rounded-lg bg-white px-8 py-3 text-base font-semibold text-primary-600 shadow-lg hover:bg-gray-50 transition-colors"
              >
                Create Election
              </Link>
              <a
                href="#elections"
                className="inline-flex items-center justify-center rounded-lg border-2 border-white px-8 py-3 text-base font-semibold text-white hover:bg-white/10 transition-colors"
              >
                View Elections
              </a>
            </div>
          </div>
        </div>
      </section>

      <section className="py-16 bg-white">
        <div className="container mx-auto px-4 sm:px-6 lg:px-8">
          <div className="mx-auto max-w-2xl text-center mb-12">
            <h2 className="text-3xl font-bold text-gray-900 mb-4">
              Built on Sui Ecosystem
            </h2>
            <p className="text-lg text-gray-600">
              Leveraging cutting-edge blockchain components for maximum security and privacy
            </p>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8">
            <div className="text-center">
              <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-primary-100">
                <Lock className="h-8 w-8 text-primary-600" />
              </div>
              <h3 className="mb-2 text-lg font-semibold text-gray-900">Seal</h3>
              <p className="text-sm text-gray-600">
                End-to-end encryption for ballot privacy
              </p>
            </div>

            <div className="text-center">
              <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-secondary-100">
                <Shield className="h-8 w-8 text-secondary-600" />
              </div>
              <h3 className="mb-2 text-lg font-semibold text-gray-900">Nautilus</h3>
              <p className="text-sm text-gray-600">
                Privacy-preserving identity verification
              </p>
            </div>

            <div className="text-center">
              <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-primary-100">
                <Database className="h-8 w-8 text-primary-600" />
              </div>
              <h3 className="mb-2 text-lg font-semibold text-gray-900">Walrus</h3>
              <p className="text-sm text-gray-600">
                Immutable storage for audit trails
              </p>
            </div>

            <div className="text-center">
              <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-secondary-100">
                <Zap className="h-8 w-8 text-secondary-600" />
              </div>
              <h3 className="mb-2 text-lg font-semibold text-gray-900">Enoki</h3>
              <p className="text-sm text-gray-600">
                Seamless user onboarding
              </p>
            </div>
          </div>
        </div>
      </section>

      <section id="elections" className="py-16 bg-gray-50">
        <div className="container mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex items-center justify-between mb-8">
            <h2 className="text-3xl font-bold text-gray-900">Active Elections</h2>
            <Link
              to="/create"
              className="text-sm font-medium text-primary-600 hover:text-primary-700"
            >
              Create New →
            </Link>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <div className="rounded-xl border border-gray-200 bg-white p-6 shadow-sm hover:shadow-md transition-shadow">
              <div className="mb-4 flex items-center justify-between">
                <span className="inline-flex items-center rounded-full bg-green-100 px-3 py-1 text-xs font-medium text-green-700">
                  Active
                </span>
                <span className="text-sm text-gray-500">Ends in 2 days</span>
              </div>
              
              <h3 className="mb-2 text-xl font-semibold text-gray-900">
                Sample Election 2025
              </h3>
              
              <p className="mb-4 text-sm text-gray-600">
                Vote for your preferred candidate in this demonstration election.
              </p>
              
              <div className="mb-4 flex items-center gap-4 text-sm text-gray-500">
                <span>1,234 votes</span>
                <span>•</span>
                <span>3 candidates</span>
              </div>
              
              <Link
                to="/election/demo"
                className="block w-full rounded-lg bg-primary-600 px-4 py-2 text-center text-sm font-semibold text-white hover:bg-primary-700 transition-colors"
              >
                Vote Now
              </Link>
            </div>

            <div className="rounded-xl border-2 border-dashed border-gray-300 bg-gray-50 p-6 flex flex-col items-center justify-center text-center">
              <Vote className="h-12 w-12 text-gray-400 mb-4" />
              <h3 className="mb-2 text-lg font-semibold text-gray-900">
                No Active Elections
              </h3>
              <p className="mb-4 text-sm text-gray-600">
                Create your first election to get started
              </p>
              <Link
                to="/create"
                className="inline-flex items-center text-sm font-medium text-primary-600 hover:text-primary-700"
              >
                Create Election →
              </Link>
            </div>
          </div>
        </div>
      </section>

      <section className="py-16 bg-white">
        <div className="container mx-auto px-4 sm:px-6 lg:px-8">
          <div className="mx-auto max-w-3xl">
            <h2 className="text-3xl font-bold text-gray-900 mb-8 text-center">
              How It Works
            </h2>
            
            <div className="space-y-8">
              <div className="flex gap-4">
                <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-primary-600 text-white font-bold">
                  1
                </div>
                <div>
                  <h3 className="mb-2 text-lg font-semibold text-gray-900">
                    Connect Your Wallet
                  </h3>
                  <p className="text-gray-600">
                    Use Nautilus wallet for privacy-preserving authentication. Your identity remains anonymous.
                  </p>
                </div>
              </div>

              <div className="flex gap-4">
                <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-primary-600 text-white font-bold">
                  2
                </div>
                <div>
                  <h3 className="mb-2 text-lg font-semibold text-gray-900">
                    Register to Vote
                  </h3>
                  <p className="text-gray-600">
                    Prove your eligibility with zero-knowledge proofs. One wallet equals one vote.
                  </p>
                </div>
              </div>

              <div className="flex gap-4">
                <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-primary-600 text-white font-bold">
                  3
                </div>
                <div>
                  <h3 className="mb-2 text-lg font-semibold text-gray-900">
                    Cast Your Vote
                  </h3>
                  <p className="text-gray-600">
                    Your vote is encrypted with Seal and stored on Walrus. No one can see your choice.
                  </p>
                </div>
              </div>

              <div className="flex gap-4">
                <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-primary-600 text-white font-bold">
                  4
                </div>
                <div>
                  <h3 className="mb-2 text-lg font-semibold text-gray-900">
                    Verify Results
                  </h3>
                  <p className="text-gray-600">
                    After the election closes, results are tallied transparently on-chain. Anyone can audit.
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
  )
}
