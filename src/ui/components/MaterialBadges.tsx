import { useGameStore } from '../../store/gameStore';
import { materials } from '../../data';

export function MaterialBadges() {
  const mats = useGameStore((s) => s.materials);
  return (
    <div className="flex gap-2">
      {materials.map((m) => (
        <div
          key={m.id}
          className="flex items-center gap-1 bg-cream/95 border-2 border-wheat rounded-xl px-2 py-1 text-sm font-bold"
        >
          <span>{m.emoji}</span>
          <span className="tabular-nums">{mats[m.id] ?? 0}</span>
        </div>
      ))}
    </div>
  );
}
