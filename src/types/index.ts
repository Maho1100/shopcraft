export type MaterialId = string;
export type RecipeId = string;
export type CustomerId = string;
export type UpgradeId = string;

export interface MaterialDef {
  id: MaterialId;
  name: string;
  emoji: string;
  color: string;
  gatherTimeMs: number;
}

export interface RecipeDef {
  id: RecipeId;
  name: string;
  emoji: string;
  cost: Record<MaterialId, number>;
  basePrice: number;
  craftTimeMs: number;
  unlockShopLevel: number;
}

export interface CustomerDef {
  id: CustomerId;
  name: string;
  emoji: string;
  color: string;
  walkSpeed: number;
  spendMultiplier: number;
  weight: number;
  unlockShopLevel: number;
}

export type UpgradeKind = 'sign' | 'shelfSlot' | 'gatherSpeed';

export interface UpgradeLevel {
  level: number;
  cost: number;
  effectValue: number;
  description: string;
}

export interface UpgradeDef {
  id: UpgradeId;
  kind: UpgradeKind;
  name: string;
  emoji: string;
  levels: UpgradeLevel[];
}

export interface ProductInstance {
  uid: string;
  recipeId: RecipeId;
  price: number;
}

export type ShelfSlot = ProductInstance | null;

export interface GameState {
  initialized: boolean;
  coins: number;
  shopLevel: number;
  materials: Record<MaterialId, number>;
  inventory: ProductInstance[];
  shelf: ShelfSlot[];
  upgradeLevels: Record<UpgradeId, number>;
  gatherCooldownEndsAt: Record<MaterialId, number>;
  lastSeenAt: number;
  totalEarned: number;
  customersServed: number;
}
