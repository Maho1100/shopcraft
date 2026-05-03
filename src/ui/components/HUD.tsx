import { useGameStore } from '../../store/gameStore';

export function HUD() {
  const coins = useGameStore((s) => s.coins);
  const shopLevel = useGameStore((s) => s.shopLevel);
  const served = useGameStore((s) => s.customersServed);

  return (
    <div className="flex items-center gap-3 px-3 py-2 bg-cream/95 rounded-2xl border-4 border-wheat pixel-shadow">
      <div className="flex items-center gap-1 font-bold">
        <span className="text-xl">🪙</span>
        <span className="tabular-nums">{coins}</span>
      </div>
      <div className="w-px h-6 bg-wheat" />
      <div className="flex items-center gap-1 font-bold">
        <span className="text-xl">🏠</span>
        <span>Lv.{shopLevel}</span>
      </div>
      <div className="w-px h-6 bg-wheat" />
      <div className="flex items-center gap-1 text-sm">
        <span>👥</span>
        <span className="tabular-nums">{served}</span>
      </div>
    </div>
  );
}
