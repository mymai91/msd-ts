import { useMachine } from "@xstate/react"
import { deckMachine } from "../../machines/deckMachine"
import Card from "../../components/Card"

const CardDeck: React.FC = () => {
  const [state, send] = useMachine(deckMachine)
  const { cardList } = state.context
  const isShuffling = state.matches('shuffling')

  return (
    <main className="min-h-screen bg-gray-100 flex flex-col items-center py-8 px-4">
      <div className="mb-8 text-center">
        <h1 className="text-3xl text-gray-800">Green Fields Project</h1>
        <p className="sr-only">Card Deck</p>
      </div>

      <button
        onClick={() => send({ type: 'SHUFFLE' })}
        className="mb-8 px-8 py-2 bg-blue-500 text-white rounded-md shadow-lg hover:bg-blue-600 text-lg"
      >
        Shuffle
      </button>

      <div
        data-testid="card-area"
        className={`grid grid-cols-3 xs:grid-cols-4 sm:grid-cols-7 md:grid-cols-13 gap-2 max-w-3xl w-full ${isShuffling ? 'card-shuffle' : ''}`}
      >
        {cardList.map((card, index) => (
          <Card key={index} suit={card.suit} rank={card.rank} />
        ))}
      </div>
    </main>
  )
}

export default CardDeck 