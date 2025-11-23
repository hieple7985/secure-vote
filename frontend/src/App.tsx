import { Routes, Route } from 'react-router-dom'
import Layout from './components/Layout'
import HomePage from './pages/HomePage'
import ElectionPage from './pages/ElectionPage'
import CreateElectionPage from './pages/CreateElectionPage'
import ResultsPage from './pages/ResultsPage'
import MyVotesPage from './pages/MyVotesPage'

function App() {
  return (
    <Layout>
      <Routes>
        <Route path="/" element={<HomePage />} />
        <Route path="/election/:id" element={<ElectionPage />} />
        <Route path="/create" element={<CreateElectionPage />} />
        <Route path="/results/:id" element={<ResultsPage />} />
        <Route path="/my-votes" element={<MyVotesPage />} />
      </Routes>
    </Layout>
  )
}

export default App
