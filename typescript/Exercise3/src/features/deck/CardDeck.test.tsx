import { render, screen, waitFor } from "@testing-library/react";
import userEvent from '@testing-library/user-event'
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

  it("renders a shuffle button", () => {
    render(<CardDeck />);

    const shuffleButton = screen.getByRole('button', { name: /shuffle/i });
    expect(shuffleButton).toBeInTheDocument();
  })

  it("clicks the shuffle button so card order changes", async () => {
    render(<CardDeck />);

    const shuffleButton = screen.getByRole('button', { name: /shuffle/i });
    const cardElements = screen.getAllByTestId('card');
    const cardOrderBeforeShuffle = cardElements.map(card => card.textContent);

    await userEvent.click(shuffleButton)

    const cardElementsAfterShuffle = screen.getAllByTestId('card');
    const cardOrderAfterShuffle = cardElementsAfterShuffle.map(card => card.textContent);

    expect(cardOrderBeforeShuffle).not.toEqual(cardOrderAfterShuffle);
  })

  it("displays the correct shuffle count after clicking shuffle button", async () => {
    render(<CardDeck />);

    const shuffleButton = screen.getByRole('button', { name: /shuffle/i });
    const statusText = screen.getByTestId('status-text');
    expect(statusText).toHaveTextContent('Deck is ready');

    await userEvent.click(shuffleButton);
    await waitFor(() =>
      expect(statusText).toHaveTextContent('Deck has been shuffled 1 time')
    );
  })
})