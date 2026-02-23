import { assign, setup } from 'xstate'
import type { Card } from '../types/type';
import _ from 'lodash'

const suits = ['hearts', 'diamonds', 'clubs', 'spades'];
const ranks = ['2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K', 'A'];

const cardList = suits.flatMap(suit => ranks.map(rank => ({
  suit: suit,
  rank: rank
})));

export const shuffleCards = (cards: Card[]): Card[] => {
  return _.shuffle(cards);
}

export const deckMachine = setup({
  types: {
    context: {} as {
      cardList: Card[]
    },
    events: {} as { type: 'SHUFFLE' }
  }
}).createMachine({
  id: 'deck',
  initial: 'idle',
  context: {
    cardList: cardList
  },
  states: {
    idle: {
      on: {
        SHUFFLE: {
          target: 'shuffling',
        }
      }
    },
    shuffling: {
      entry: assign({
        cardList: ({ context }) => shuffleCards(context.cardList)
      }),
      after: {
        500: 'idle'
      }
    }
  }
})