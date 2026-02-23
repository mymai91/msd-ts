import { useMachine } from "@xstate/react"
import { deckMachine } from "../../machines/deckMachine"
import Card from "../../components/Card"

const CardDeck: React.FC = () => {
  const [state, send] = useMachine(deckMachine)
  const { cardList } = state.context

  const handleShuffle = () => {
    send({ type: 'SHUFFLE' })
  }

  return (
    <main className="min-h-screen bg-green-900 flex flex-col items-center py-12 px-6">
      <h2 className="sr-only">Card Deck</h2>
      <button onClick={handleShuffle} className="mb-6 px-6 py-2 bg-blue-600 text-white font-bold rounded-lg shadow hover:bg-blue-500 active:scale-95 transition-all">
        Shuffle
      </button>
      <div data-testid="card-area" className="flex flex-wrap gap-2 p-4">
        {cardList.map((card, index) => (
          <Card key={index} suit={card.suit} rank={card.rank} />
        ))}
      </div>
    </main >
  )
}

export default CardDeck 