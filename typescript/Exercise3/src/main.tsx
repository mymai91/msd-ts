import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import './index.css'
import CardDeck from './features/deck/CardDeck'
// import App from './App.tsx'

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    {/* <App /> */}
    <CardDeck />
  </StrictMode>,
)
