import Phaser from 'phaser';
import { useGameStore } from '../../store/gameStore';
import { recipeMap } from '../../data';
import { Customer } from '../entities/Customer';
import { pickCustomer } from '../systems/spawning';
import { getShelfCapacity, getSpawnIntervalMs } from '../systems/economy';

const SHELF_Y = 360;
const FLOOR_Y = 470;

export class ShopScene extends Phaser.Scene {
  private shelfSlots: Phaser.GameObjects.Container[] = [];
  private nextSpawnAt = 0;
  private storeUnsub?: () => void;

  constructor() {
    super('Shop');
  }

  create() {
    const { width, height } = this.scale;
    this.add.rectangle(width / 2, height / 2, width, height, 0xffeec2);
    this.add.rectangle(width / 2, FLOOR_Y + (height - FLOOR_Y) / 2, width, height - FLOOR_Y, 0xd9b07a);
    const door = this.add.rectangle(width - 60, FLOOR_Y - 60, 70, 110, 0x6e4324)
      .setStrokeStyle(3, 0x4a2a13).setOrigin(0.5, 1);
    door.setDepth(2);
    this.add.text(width - 60, FLOOR_Y - 178, '🚪', { fontSize: '40px' }).setOrigin(0.5).setDepth(3);
    this.add.rectangle(80, 120, 130, 100, 0xbfe5f3).setStrokeStyle(4, 0x5b3a1d);
    this.add.text(80, 120, '🌤️', { fontSize: '40px' }).setOrigin(0.5);
    this.add.text(width / 2, 60, '🪧 ちいさなお店', {
      fontSize: '32px',
      color: '#5b3a1d',
      fontStyle: 'bold'
    }).setOrigin(0.5);

    this.buildShelves();

    this.storeUnsub = useGameStore.subscribe((s, prev) => {
      if (s.upgradeLevels.shelfSlot !== prev.upgradeLevels?.shelfSlot) {
        this.buildShelves();
      }
    });

    this.scheduleNextSpawn();
  }

  private buildShelves() {
    for (const c of this.shelfSlots) c.destroy();
    this.shelfSlots = [];
    const state = useGameStore.getState();
    const cap = getShelfCapacity(state);
    const { width } = this.scale;
    const slotW = 110;
    const gap = 24;
    const totalW = cap * slotW + (cap - 1) * gap;
    const startX = (width - totalW) / 2 + slotW / 2;
    for (let i = 0; i < 3; i++) {
      const x = startX + i * (slotW + gap);
      const enabled = i < cap;
      const bg = this.add.rectangle(0, 0, slotW, 90, enabled ? 0xffffff : 0x9b8a6a)
        .setStrokeStyle(3, 0x5b3a1d).setOrigin(0.5);
      const label = this.add.text(0, 60, enabled ? `棚 ${i + 1}` : 'ロック中', {
        fontSize: '14px',
        color: '#5b3a1d'
      }).setOrigin(0.5);
      const c = this.add.container(x, SHELF_Y, [bg, label]);
      c.setData('index', i);
      c.setData('enabled', enabled);
      this.shelfSlots.push(c);
    }
    this.refreshShelves();
  }

  private refreshShelves() {
    const state = useGameStore.getState();
    for (const c of this.shelfSlots) {
      const idx = c.getData('index') as number;
      while (c.length > 2) c.removeAt(2, true);
      const product = state.shelf[idx];
      if (product) {
        const def = recipeMap[product.recipeId];
        const e = this.add.text(0, -8, def?.emoji ?? '❔', { fontSize: '40px' }).setOrigin(0.5);
        const p = this.add.text(0, 28, `${product.price}🪙`, {
          fontSize: '14px',
          color: '#5b3a1d',
          fontStyle: 'bold'
        }).setOrigin(0.5);
        c.add([e, p]);
      }
    }
  }

  private scheduleNextSpawn() {
    const state = useGameStore.getState();
    const interval = getSpawnIntervalMs(state);
    const jitter = interval * 0.4 * (Math.random() - 0.5);
    this.nextSpawnAt = this.time.now + interval + jitter;
  }

  update() {
    if (this.time.now >= this.nextSpawnAt) {
      this.spawnCustomer();
      this.scheduleNextSpawn();
    }
    this.refreshShelves();
  }

  private spawnCustomer() {
    const state = useGameStore.getState();
    const def = pickCustomer(state);
    if (!def) return;
    const { width } = this.scale;
    const customer = new Customer(this, def, width + 30, FLOOR_Y - 4);
    const filledSlots = state.shelf
      .map((p, i) => (p ? i : -1))
      .filter((i) => i >= 0);

    if (filledSlots.length === 0) {
      customer.showBubble('🥲', 0xffd0d0);
      customer.walkTo(-40, 6000, () => customer.destroy());
      return;
    }

    const targetIdx = filledSlots[Math.floor(Math.random() * filledSlots.length)];
    const slotContainer = this.shelfSlots[targetIdx];
    const targetX = slotContainer.x;
    const distance = Math.abs((width + 30) - targetX);
    const duration = (distance / def.walkSpeed) * 1000;

    customer.walkTo(targetX, duration, () => {
      const cur = useGameStore.getState();
      const product = cur.shelf[targetIdx];
      if (!product) {
        customer.showBubble('💭', 0xffffff);
        customer.walkTo(-40, 4000, () => customer.destroy());
        return;
      }
      const payout = Math.round(product.price * def.spendMultiplier);
      useGameStore.getState().sellSlot(targetIdx, payout);
      customer.showBubble(`+${payout}🪙`, 0xfff3a8);
      const coin = this.add.text(targetX, SHELF_Y - 20, '🪙', { fontSize: '28px' }).setOrigin(0.5).setDepth(30);
      this.tweens.add({
        targets: coin,
        y: SHELF_Y - 80,
        alpha: 0,
        duration: 700,
        onComplete: () => coin.destroy()
      });
      this.time.delayedCall(700, () => {
        customer.walkTo(width + 60, duration, () => customer.destroy());
      });
    });
  }

  shutdown() {
    this.storeUnsub?.();
  }
}
