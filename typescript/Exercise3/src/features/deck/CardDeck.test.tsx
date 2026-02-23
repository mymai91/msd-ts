import { render, screen } from "@testing-library/react";
import CardDeck from "./CardDeck";

describe('CardDeck', () => {
  it("renders the card deck component", () => {
    render(<CardDeck />);

    const titleElement = screen.getByText(/Card Deck/i);
    expect(titleElement).toBeInTheDocument();
  })

  it("renders the area for displaying 52 cards", () => {
    render(<CardDeck />);

    const cardAreaElement = screen.getByTestId('card-area');
    expect(cardAreaElement).toBeInTheDocument();
  })

  it("displays 52 cards in the card area", () => {
    render(<CardDeck />);

    const cardElements = screen.getAllByTestId('card');
    expect(cardElements.length).toBe(52);
  })

  it("displays the correct style for each suit and rank", () => {
    render(<CardDeck />);

    const cardElements = screen.getAllByTestId('card');
    cardElements.forEach((cardElement) => {
      const suitElement = cardElement.querySelector('span:first-child');
      const rankElement = cardElement.querySelector('span:last-child');

      if (suitElement && rankElement) {
        const suitClass = suitElement.className;
        const rankClass = rankElement.className;

        if (suitClass.includes('hearts') || suitClass.includes('diamonds')) {
          expect(rankClass).toBe('text-red-500');
        } else if (suitClass.includes('clubs') || suitClass.includes('spades')) {
          expect(rankClass).toBe('text-gray-800');
        }
      }
    });
  })
})