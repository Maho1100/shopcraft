import { create } from 'zustand';
import { persist, createJSONStorage } from 'zustand/middleware';
import type { GameState, MaterialId, RecipeId, UpgradeId, ProductInstance } from '../types';
import { materials, recipeMap, upgradeMap } from '../data';
import { uid } from '../utils/random';
import {
  computeOfflineSales,
  getGatherSpeedFactor,
  getShelfCapacity,
  priceFor,
  shopLevelFor
} from '../game/systems/economy';

interface Actions {
  newGame: () => void;
  loadAndApplyOffline: () => { offlineCoins: number; offlineSold: number } | null;
  startGather: (materialId: MaterialId) => boolean;
  collectGather: (materialId: MaterialId) => boolean;
  craft: (recipeId: RecipeId) => boolean;
  placeOnShelf: (productUid: string, slotIndex: number) => boolean;
  takeFromShelf: (slotIndex: number) => boolean;
  sellSlot: (slotIndex: number, payout: number) => void;
  buyUpgrade: (upgradeId: UpgradeId) => boolean;
  touchSeen: () => void;
  hardReset: () => void;
}

const DEFAULT_STATE: GameState = {
  initialized: false,
  coins: 0,
  shopLevel: 1,
  materials: { wood: 0, stone: 0 },
  inventory: [],
  shelf: [null, null, null],
  upgradeLevels: {},
  gatherCooldownEndsAt: {},
  lastSeenAt: 0,
  totalEarned: 0,
  customersServed: 0
};

function freshState(): GameState {
  const mats: Record<string, number> = {};
  for (const m of materials) mats[m.id] = 0;
  return {
    ...DEFAULT_STATE,
    initialized: true,
    materials: mats,
    shelf: [null, null, null],
    lastSeenAt: Date.now()
  };
}

export type GameStore = GameState & Actions;

export const useGameStore = create<GameStore>()(
  persist(
    (set, get) => ({
      ...DEFAULT_STATE,

      newGame: () => set(freshState()),

      loadAndApplyOffline: () => {
        const s = get();
        if (!s.initialized) return null;
        const now = Date.now();
        const elapsed = Math.max(0, now - (s.lastSeenAt || now));
        if (elapsed < 30_000) {
          set({ lastSeenAt: now });
          return { offlineCoins: 0, offlineSold: 0 };
        }
        const cappedElapsed = Math.min(elapsed, 1000 * 60 * 60 * 8);
        const { coins, soldUids } = computeOfflineSales(s, cappedElapsed);
        if (coins <= 0) {
          set({ lastSeenAt: now });
          return { offlineCoins: 0, offlineSold: 0 };
        }
        const remainingShelf = s.shelf.map((p) =>
          p && soldUids.includes(p.uid) ? null : p
        );
        const totalEarned = s.totalEarned + coins;
        set({
          shelf: remainingShelf,
          coins: s.coins + coins,
          totalEarned,
          shopLevel: shopLevelFor(totalEarned),
          customersServed: s.customersServed + soldUids.length,
          lastSeenAt: now
        });
        return { offlineCoins: coins, offlineSold: soldUids.length };
      },

      startGather: (materialId) => {
        const s = get();
        const def = materials.find((m) => m.id === materialId);
        if (!def) return false;
        const now = Date.now();
        const ready = (s.gatherCooldownEndsAt[materialId] ?? 0) <= now;
        if (!ready) return false;
        const factor = getGatherSpeedFactor(s);
        const endsAt = now + def.gatherTimeMs * factor;
        set({
          gatherCooldownEndsAt: { ...s.gatherCooldownEndsAt, [materialId]: endsAt }
        });
        return true;
      },

      collectGather: (materialId) => {
        const s = get();
        const endsAt = s.gatherCooldownEndsAt[materialId] ?? 0;
        if (endsAt === 0 || Date.now() < endsAt) return false;
        set({
          materials: { ...s.materials, [materialId]: (s.materials[materialId] ?? 0) + 1 },
          gatherCooldownEndsAt: { ...s.gatherCooldownEndsAt, [materialId]: 0 }
        });
        return true;
      },

      craft: (recipeId) => {
        const s = get();
        const def = recipeMap[recipeId];
        if (!def) return false;
        if (def.unlockShopLevel > s.shopLevel) return false;
        for (const [mid, qty] of Object.entries(def.cost)) {
          if ((s.materials[mid] ?? 0) < qty) return false;
        }
        const newMats = { ...s.materials };
        for (const [mid, qty] of Object.entries(def.cost)) {
          newMats[mid] = (newMats[mid] ?? 0) - qty;
        }
        const product: ProductInstance = {
          uid: uid(),
          recipeId: def.id,
          price: def.basePrice
        };
        set({
          materials: newMats,
          inventory: [...s.inventory, product]
        });
        return true;
      },

      placeOnShelf: (productUid, slotIndex) => {
        const s = get();
        const cap = getShelfCapacity(s);
        if (slotIndex < 0 || slotIndex >= cap) return false;
        if (s.shelf[slotIndex]) return false;
        const product = s.inventory.find((p) => p.uid === productUid);
        if (!product) return false;
        const newShelf = [...s.shelf];
        newShelf[slotIndex] = product;
        set({
          shelf: newShelf,
          inventory: s.inventory.filter((p) => p.uid !== productUid)
        });
        return true;
      },

      takeFromShelf: (slotIndex) => {
        const s = get();
        const product = s.shelf[slotIndex];
        if (!product) return false;
        const newShelf = [...s.shelf];
        newShelf[slotIndex] = null;
        set({
          shelf: newShelf,
          inventory: [...s.inventory, product]
        });
        return true;
      },

      sellSlot: (slotIndex, payout) => {
        const s = get();
        const product = s.shelf[slotIndex];
        if (!product) return;
        const newShelf = [...s.shelf];
        newShelf[slotIndex] = null;
        const totalEarned = s.totalEarned + payout;
        set({
          shelf: newShelf,
          coins: s.coins + payout,
          totalEarned,
          shopLevel: shopLevelFor(totalEarned),
          customersServed: s.customersServed + 1
        });
      },

      buyUpgrade: (upgradeId) => {
        const s = get();
        const def = upgradeMap[upgradeId];
        if (!def) return false;
        const currentLvl = s.upgradeLevels[upgradeId] ?? 0;
        const next = def.levels[currentLvl];
        if (!next) return false;
        if (s.coins < next.cost) return false;
        set({
          coins: s.coins - next.cost,
          upgradeLevels: { ...s.upgradeLevels, [upgradeId]: currentLvl + 1 }
        });
        return true;
      },

      touchSeen: () => set({ lastSeenAt: Date.now() }),

      hardReset: () => set({ ...DEFAULT_STATE })
    }),
    {
      name: 'cozystore-save-v1',
      storage: createJSONStorage(() => localStorage),
      partialize: (state): GameState => ({
        initialized: state.initialized,
        coins: state.coins,
        shopLevel: state.shopLevel,
        materials: state.materials,
        inventory: state.inventory,
        shelf: state.shelf,
        upgradeLevels: state.upgradeLevels,
        gatherCooldownEndsAt: state.gatherCooldownEndsAt,
        lastSeenAt: state.lastSeenAt,
        totalEarned: state.totalEarned,
        customersServed: state.customersServed
      })
    }
  )
);

export { priceFor };
