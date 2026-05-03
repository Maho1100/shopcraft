import { useGameStore } from '../../store/gameStore';
import { upgrades } from '../../data';

export function UpgradeMenu() {
  const coins = useGameStore((s) => s.coins);
  const levels = useGameStore((s) => s.upgradeLevels);
  const buy = useGameStore((s) => s.buyUpgrade);

  return (
    <div className="space-y-3">
      {upgrades.map((u) => {
        const cur = levels[u.id] ?? 0;
        const next = u.levels[cur];
        const maxed = !next;
        return (
          <div
            key={u.id}
            className="bg-white border-2 border-wheat rounded-2xl p-3 flex items-center gap-3"
          >
            <div className="text-4xl">{u.emoji}</div>
            <div className="flex-1">
              <div className="font-bold">
                {u.name}{' '}
                <span className="text-xs text-cocoa/60">
                  Lv.{cur}
                  {!maxed && ` → ${cur + 1}`}
                </span>
              </div>
              <div className="text-xs text-cocoa/80">
                {maxed ? '最大レベルです！' : next.description}
              </div>
            </div>
            <button
              className="btn-primary text-sm"
              disabled={maxed || coins < (next?.cost ?? 0)}
              onClick={() => buy(u.id)}
            >
              {maxed ? 'MAX' : `${next.cost}🪙`}
            </button>
          </div>
        );
      })}
    </div>
  );
}
