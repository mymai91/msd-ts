export interface Card {
  suit: string;
  rank: string;
}

export type DeckEvent = { type: 'SHUFFLE' } | { type: 'SHUFFLE_COMPLETE' };