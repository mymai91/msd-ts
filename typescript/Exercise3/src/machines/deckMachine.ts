import { setup } from 'xstate'
import type { Card } from '../types/type';

const suits = ['hearts', 'diamonds', 'clubs', 'spades'];
const ranks = ['2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K', 'A'];

const cardList = suits.flatMap(suit => ranks.map(rank => ({
  suit: suit,
  rank: rank
})));

export const deckMachine = setup({
  types: {
    context: {} as {
      cardList: Card[]
    },
  }
}).createMachine({
  id: 'deck',
  initial: 'idle',
  context: {
    cardList: cardList
  },
  states: {
    idle: {}
  }
})