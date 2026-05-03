import { useState } from 'react';
import { useGameStore } from '../../store/gameStore';
import { recipeMap } from '../../data';
import { getShelfCapacity } from '../../game/systems/economy';

export function DisplayMenu() {
  const inventory = useGameStore((s) => s.inventory);
  const shelf = useGameStore((s) => s.shelf);
  const placeOnShelf = useGameStore((s) => s.placeOnShelf);
  const takeFromShelf = useGameStore((s) => s.takeFromShelf);
  const cap = useGameStore((s) => getShelfCapacity(s));
  const [selected, setSelected] = useState<string | null>(null);

  return (
    <div className="space-y-4">
      <div>
        <h3 className="font-bold mb-2">📦 在庫から選ぶ</h3>
        {inventory.length === 0 ? (
          <p className="text-sm text-cocoa/70">クラフト画面で商品を作ってください。</p>
        ) : (
          <div className="grid grid-cols-3 sm:grid-cols-4 gap-2">
            {inventory.map((p) => {
              const def = recipeMap[p.recipeId];
              const isSel = selected === p.uid;
              return (
                <button
                  key={p.uid}
                  onClick={() => setSelected(isSel ? null : p.uid)}
                  className={`rounded-xl border-2 p-2 text-center transition ${
                    isSel ? 'border-leaf bg-leaf/20' : 'border-wheat bg-white'
                  }`}
                >
                  <div className="text-3xl">{def?.emoji}</div>
                  <div className="text-xs font-bold">{def?.name}</div>
                  <div className="text-xs">{p.price}🪙</div>
                </button>
              );
            })}
          </div>
        )}
      </div>

      <div>
        <h3 className="font-bold mb-2">🪟 棚に置く</h3>
        <div className="flex gap-2">
          {shelf.map((slot, i) => {
            const enabled = i < cap;
            return (
              <div
                key={i}
                className={`flex-1 aspect-square rounded-xl border-2 p-2 flex flex-col items-center justify-center text-center ${
                  enabled
                    ? 'border-wheat bg-white'
                    : 'border-cocoa/20 bg-cocoa/10 opacity-60'
                }`}
              >
                {!enabled ? (
                  <div className="text-xs">🔒 ロック中</div>
                ) : slot ? (
                  <>
                    <div className="text-3xl">{recipeMap[slot.recipeId]?.emoji}</div>
                    <div className="text-xs">{slot.price}🪙</div>
                    <button
                      className="btn-secondary text-xs mt-1 px-2 py-0.5"
                      onClick={() => takeFromShelf(i)}
                    >
                      取る
                    </button>
                  </>
                ) : (
                  <button
                    className="btn-primary text-xs"
                    disabled={!selected}
                    onClick={() => {
                      if (!selected) return;
                      if (placeOnShelf(selected, i)) setSelected(null);
                    }}
                  >
                    置く
                  </button>
                )}
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
