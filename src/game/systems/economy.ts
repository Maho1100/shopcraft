import { recipes, customers, upgradeMap } from '../../data';
import type { GameState, ProductInstance } from '../../types';

export function getSignMultiplier(state: GameState): number {
  const lvl = state.upgradeLevels.sign ?? 0;
  if (lvl <= 0) return 1;
  const def = upgradeMap.sign;
  return def.levels[lvl - 1]?.effectValue ?? 1;
}

export function getShelfCapacity(state: GameState): number {
  const lvl = state.upgradeLevels.shelfSlot ?? 0;
  if (lvl <= 0) return 1;
  const def = upgradeMap.shelfSlot;
  return def.levels[lvl - 1]?.effectValue ?? 1;
}

export function getGatherSpeedFactor(state: GameState): number {
  const lvl = state.upgradeLevels.gatherSpeed ?? 0;
  if (lvl <= 0) return 1;
  const def = upgradeMap.gatherSpeed;
  return def.levels[lvl - 1]?.effectValue ?? 1;
}

const BASE_SPAWN_INTERVAL_MS = 8000;

export function getSpawnIntervalMs(state: GameState): number {
  const mult = getSignMultiplier(state);
  return Math.max(1500, BASE_SPAWN_INTERVAL_MS / mult);
}

export function unlockedRecipes(state: GameState) {
  return recipes.filter((r) => r.unlockShopLevel <= state.shopLevel);
}

export function unlockedCustomers(state: GameState) {
  return customers.filter((c) => c.unlockShopLevel <= state.shopLevel);
}

export function priceFor(recipeId: string): number {
  const r = recipes.find((x) => x.id === recipeId);
  return r ? r.basePrice : 0;
}

/** Returns coins earned from offline shelf sales for the given elapsed milliseconds. */
export function computeOfflineSales(
  state: GameState,
  elapsedMs: number
): { coins: number; soldUids: string[] } {
  const interval = getSpawnIntervalMs(state);
  const customersInWindow = Math.floor(elapsedMs / interval);
  if (customersInWindow <= 0) return { coins: 0, soldUids: [] };

  const pool = unlockedCustomers(state);
  if (pool.length === 0) return { coins: 0, soldUids: [] };
  const totalWeight = pool.reduce((s, c) => s + c.weight, 0);
  const avgSpend = pool.reduce((s, c) => s + (c.weight / totalWeight) * c.spendMultiplier, 0);

  const shelf = [...state.shelf];
  let coins = 0;
  const soldUids: string[] = [];
  for (let i = 0; i < customersInWindow; i++) {
    const filledIdxs = shelf
      .map((p, idx) => (p ? idx : -1))
      .filter((idx) => idx >= 0);
    if (filledIdxs.length === 0) break;
    const idx = filledIdxs[Math.floor(Math.random() * filledIdxs.length)];
    const product = shelf[idx] as ProductInstance;
    coins += Math.round(product.price * avgSpend);
    soldUids.push(product.uid);
    shelf[idx] = null;
  }
  return { coins, soldUids };
}

/** Determine new shop level based on totalEarned thresholds. */
export function shopLevelFor(totalEarned: number): number {
  if (totalEarned >= 2000) return 4;
  if (totalEarned >= 600) return 3;
  if (totalEarned >= 150) return 2;
  return 1;
}
