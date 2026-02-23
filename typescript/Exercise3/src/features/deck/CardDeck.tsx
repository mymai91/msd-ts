import { useMachine } from "@xstate/react"
import { deckMachine } from "../../machines/deckMachine"
import Card from "../../components/Card"
import { GiHearts, GiDiamonds, GiClubs, GiSpades } from 'react-icons/gi'


const CardDeck: React.FC = () => {
  const [state, send] = useMachine(deckMachine)
  const { cardList, shuffleCount } = state.context
  const isShuffling = state.matches('shuffling')

  return (
    <main className="min-h-screen bg-gray-100 flex flex-col items-center py-8 px-4">
      <div className="mb-8 text-center">
        <h1 className="text-3xl text-gray-800">Green Fields Project</h1>
        <p className="mt-1 text-gray-800">
          <span className="font-bold">Status:</span>{' '}
          <span data-testid="status-text">{shuffleCount == 0 ? 'Deck is ready' : `Deck has been shuffled ${shuffleCount} time${shuffleCount > 1 ? 's' : ''}`}</span>
        </p>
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
        onAnimationEnd={() => send({ type: 'SHUFFLE_COMPLETE' })}
        className={`grid grid-cols-3 xs:grid-cols-4 sm:grid-cols-7 md:grid-cols-13 gap-2 max-w-3xl w-full ${isShuffling ? 'card-shuffle' : ''}`}
      >
        {cardList.map((card, index) => (
          <Card key={index} suit={card.suit} rank={card.rank} />
        ))}
      </div>

      <div className="mt-8 bg-yellow-50 rounded-xl shadow p-4 max-w-3xl w-full text-gray-600">
        <p><span className="font-bold">Deck: </span>52 cards</p>
        <p className="flex items-center gap-1 mt-1">
          <span className="font-bold">Suits: </span>
          <GiHearts className="text-red-500" /> Hearts
          <GiDiamonds className="text-red-500" /> Diamonds
          <GiClubs className="text-gray-800" /> Clubs
          <GiSpades className="text-gray-800" /> Spades
        </p>
        <p className="mt-1">
          <span className="font-bold">Ranks: </span>
          2, 3, 4, 5, 6, 7, 8, 9, 10, J, Q, K, A
        </p>
      </div>
    </main>
  )
}

export default CardDeck 