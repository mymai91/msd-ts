import { useMachine } from "@xstate/react"
import { deckMachine } from "../../machines/deckMachine"
import { GiSpades, GiHearts, GiDiamonds, GiClubs } from 'react-icons/gi'
import type React from "react"
import type { JSX } from "react/jsx-dev-runtime"

const CardDeck: React.FC = () => {
  const [state] = useMachine(deckMachine)

  const suitIcons: Record<string, JSX.Element> = {
    'hearts': <GiHearts className="text-red-500" />,
    'diamonds': <GiDiamonds className="text-red-500" />,
    'clubs': <GiClubs className="text-gray-800" />,
    'spades': <GiSpades className="text-gray-800" />
  }

  const cardColors: Record<string, string> = {
    'hearts': 'text-red-500',
    'diamonds': 'text-red-500',
    'clubs': 'text-gray-800',
    'spades': 'text-gray-800'
  }

  const { cardList } = state.context
  return (
    <main>
      <h2 className="sr-only">Card Deck</h2>
      <div data-testid="card-area" className="flex flex-wrap gap-2 p-4">
        {cardList.map((card, index) => (
          <div key={index}
            data-testid="card"
            className="card bg-white rounded-lg p-2 text-sm font-bold w-12 h-16 flex items-center justify-center shadow">
            <span>{suitIcons[card.suit]}</span>
            <span className={cardColors[card.suit]}>{card.rank}</span>
          </div>
        ))}

      </div>
    </main >
  )
}

export default CardDeck 