import { customers as allCustomers } from '../../data';
import type { CustomerDef, GameState } from '../../types';
import { pickWeighted } from '../../utils/random';

export function pickCustomer(state: GameState): CustomerDef | null {
  const pool = allCustomers.filter((c) => c.unlockShopLevel <= state.shopLevel);
  return pickWeighted(pool);
}
