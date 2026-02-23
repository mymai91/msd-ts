import { useMachine } from "@xstate/react"
import { deckMachine } from "../../machines/deckMachine"
import Card from "../../components/Card"

const CardDeck: React.FC = () => {
  const [state] = useMachine(deckMachine)
  const { cardList } = state.context

  return (
    <main className="min-h-screen bg-green-900 flex flex-col items-center py-12 px-6">
      <h2 className="sr-only">Card Deck</h2>
      <div data-testid="card-area" className="flex flex-wrap gap-2 p-4">
        {cardList.map((card, index) => (
          <Card key={index} suit={card.suit} rank={card.rank} />
        ))}
      </div>
    </main >
  )
}

export default CardDeck 