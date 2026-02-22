export default function CardDeck() {
  const suits = ['Hearts', 'Diamonds', 'Clubs', 'Spades'];
  const ranks = ['2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K', 'A'];
  const cardList = suits.flatMap(suit => ranks.map(rank => `${rank}-${suit}`));

  return (
    <main>
      <h2>Card Deck</h2>
      <div data-testid="card-area">
        {cardList.map((card, index) => (
          <div key={index} data-testid="card" className={`card ${card}`}>{card}</div>
        ))}
      </div>
    </main>
  )
}