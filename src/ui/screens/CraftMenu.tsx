import { useGameStore } from '../../store/gameStore';
import { recipes, materialMap } from '../../data';

export function CraftMenu() {
  const shopLevel = useGameStore((s) => s.shopLevel);
  const mats = useGameStore((s) => s.materials);
  const craft = useGameStore((s) => s.craft);
  const inventoryCount = useGameStore((s) => s.inventory.length);

  const visible = recipes.filter((r) => r.unlockShopLevel <= shopLevel);
  const locked = recipes.filter((r) => r.unlockShopLevel > shopLevel);

  return (
    <div className="space-y-3">
      <p className="text-sm text-cocoa/80">
        在庫: <span className="font-bold">{inventoryCount}</span> 個
      </p>
      <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
        {visible.map((r) => {
          const canMake = Object.entries(r.cost).every(
            ([mid, qty]) => (mats[mid] ?? 0) >= qty
          );
          return (
            <div
              key={r.id}
              className="bg-white border-2 border-wheat rounded-2xl p-3 flex items-center gap-3"
            >
              <div className="text-4xl">{r.emoji}</div>
              <div className="flex-1">
                <div className="font-bold text-cocoa">{r.name}</div>
                <div className="text-xs text-cocoa/70">基本価格 {r.basePrice}🪙</div>
                <div className="flex flex-wrap gap-1 mt-1">
                  {Object.entries(r.cost).map(([mid, qty]) => {
                    const m = materialMap[mid];
                    const ok = (mats[mid] ?? 0) >= qty;
                    return (
                      <span
                        key={mid}
                        className={`text-xs px-2 py-0.5 rounded-full border ${
                          ok ? 'bg-leaf/20 border-leaf text-cocoa' : 'bg-red-100 border-red-300 text-red-800'
                        }`}
                      >
                        {m?.emoji}×{qty}
                      </span>
                    );
                  })}
                </div>
              </div>
              <button
                className="btn-primary text-sm"
                disabled={!canMake}
                onClick={() => craft(r.id)}
              >
                作る
              </button>
            </div>
          );
        })}
      </div>
      {locked.length > 0 && (
        <div className="opacity-60">
          <p className="text-xs mb-2">🔒 解放されていないレシピ</p>
          <div className="grid grid-cols-2 gap-2">
            {locked.map((r) => (
              <div
                key={r.id}
                className="bg-wheat/40 border border-wheat rounded-xl p-2 text-xs"
              >
                {r.emoji} {r.name}（店Lv.{r.unlockShopLevel}〜）
              </div>
            ))}
          </div>
        </div>
      )}
    </div>
  );
}
