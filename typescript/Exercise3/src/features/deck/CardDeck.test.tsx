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
})