import materialsRaw from './materials.json';
import recipesRaw from './recipes.json';
import customersRaw from './customers.json';
import upgradesRaw from './upgrades.json';
import type { MaterialDef, RecipeDef, CustomerDef, UpgradeDef } from '../types';

export const materials = materialsRaw as MaterialDef[];
export const recipes = recipesRaw as RecipeDef[];
export const customers = customersRaw as CustomerDef[];
export const upgrades = upgradesRaw as UpgradeDef[];

export const materialMap: Record<string, MaterialDef> = Object.fromEntries(
  materials.map((m) => [m.id, m])
);
export const recipeMap: Record<string, RecipeDef> = Object.fromEntries(
  recipes.map((r) => [r.id, r])
);
export const customerMap: Record<string, CustomerDef> = Object.fromEntries(
  customers.map((c) => [c.id, c])
);
export const upgradeMap: Record<string, UpgradeDef> = Object.fromEntries(
  upgrades.map((u) => [u.id, u])
);
