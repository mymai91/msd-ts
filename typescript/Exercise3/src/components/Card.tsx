import type { JSX } from "react";
import type React from "react";
import { GiSpades, GiHearts, GiDiamonds, GiClubs } from 'react-icons/gi'

interface Props {
  suit: string;
  rank: string;
}

const suitIcons: Record<string, JSX.Element> = {
  'hearts': <GiHearts className="text-red-500" />,
  'diamonds': <GiDiamonds className="text-red-500" />,
  'clubs': <GiClubs className="text-gray-800" />,
  'spades': <GiSpades className="text-gray-800" />
}

const cardColors: Record<string, string> = {
  'hearts': 'text-red-500',
  'diamonds': 'text-red-500',
  'clubs': 'text-gray-800',
  'spades': 'text-gray-800'
}

const Card: React.FC<Props> = ({ suit, rank }) => {
  return (
    <div
      data-testid="card"
      className="card bg-white rounded-sm p-2 text-sm font-bold w-14 h-18 flex flex-col items-center justify-center shadow">
      <span className={`block ${cardColors[suit]}`}>{rank}</span>
      <span data-testid="suit-icon">{suitIcons[suit]}</span>
    </div>
  );
};

export default Card