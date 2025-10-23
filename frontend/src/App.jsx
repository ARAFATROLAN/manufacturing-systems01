import { useState } from 'react'
import reactLogo from './assets/react.svg'
import viteLogo from '/vite.svg'
import './App.css'
import Navbar from './components/Navbar'
import Dashboard from './components/Dashboard'

function App() {
  const [count, setCount] = useState(0)

  return (
    <div>
      <Navbar />
      <div className="container mt-5">
        <div className="d-flex justify-content-center mb-4">
          <a href="https://vite.dev" target="_blank" className="me-3">
            <img src={viteLogo} className="logo" alt="Vite logo" />
          </a>
          <a href="https://react.dev" target="_blank">
            <img src={reactLogo} className="logo react" alt="React logo" />
          </a>
        </div>
        <h1 className="text-primary">Vite + React</h1>
        <div className="card p-4 shadow-sm mb-4">
          <button className="btn btn-success mb-3" onClick={() => setCount((count) => count + 1)}>
            count is {count}
          </button>
          <p>
            Edit <code>src/App.jsx</code> and save to test HMR
          </p>
        </div>
        <Dashboard />
        <p className="read-the-docs mt-3">
          Click on the Vite and React logos to learn more
        </p>
      </div>
    </div>
  )
}

export default App