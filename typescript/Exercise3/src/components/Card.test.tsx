import { render, screen } from "@testing-library/react"
import Card from "./Card"

describe('Card', () => {
  const cardData = { rank: '3', suit: 'clubs' };
  it("renders the card component", () => {
    render(<Card rank={cardData.rank} suit={cardData.suit} />);

    const cardElement = screen.getByTestId('card');
    expect(cardElement).toBeInTheDocument();
  })

  it("displays the correct rank and suit", () => {
    const cardData = { rank: '3', suit: 'clubs' };
    render(<Card rank={cardData.rank} suit={cardData.suit} />);
    const rankElement = screen.getByText(cardData.rank);
    const suitElement = screen.getByTestId('suit-icon');

    expect(rankElement).toBeInTheDocument();
    expect(suitElement).toBeInTheDocument();

    // check displays rank above suit icon
    const cardElement = screen.getByTestId('card')
    expect(cardElement.firstChild).toBe(rankElement)
    expect(cardElement.lastChild).toBe(suitElement)
  })

  it("applies the correct styles based on suit", () => {
    render(<Card rank={cardData.rank} suit={cardData.suit} />);

    const rankElement = screen.getByText(cardData.rank);
    expect(rankElement).toHaveClass('text-gray-800');
  })
})