import Phaser from 'phaser';
import { useGameStore } from '../../store/gameStore';
import { materials } from '../../data';
import { MaterialNode } from '../entities/Material';

export class GatheringScene extends Phaser.Scene {
  private nodes: MaterialNode[] = [];

  constructor() {
    super('Gathering');
  }

  create() {
    const { width, height } = this.scale;
    this.add.rectangle(width / 2, height / 2, width, height, 0xc8e3a0);
    this.add.text(width / 2, 50, '🌳 採集の森 🌳', {
      fontSize: '32px',
      color: '#3a5a1d',
      fontStyle: 'bold'
    }).setOrigin(0.5);

    for (let i = 0; i < 6; i++) {
      const x = 40 + Math.random() * (width - 80);
      const y = 100 + Math.random() * (height - 250);
      const t = this.add.text(x, y, '🌲', { fontSize: '32px' }).setAlpha(0.4);
      t.setDepth(0);
    }

    const cy = height / 2 + 20;
    const spacing = Math.min(220, width / (materials.length + 1));
    materials.forEach((def, i) => {
      const x = (width / 2) + (i - (materials.length - 1) / 2) * spacing;
      const node = new MaterialNode(this, def, x, cy, () => this.tap(def.id));
      this.nodes.push(node);
    });
  }

  private tap(materialId: string) {
    const store = useGameStore.getState();
    const endsAt = store.gatherCooldownEndsAt[materialId] ?? 0;
    if (endsAt === 0) {
      store.startGather(materialId);
    } else if (Date.now() >= endsAt) {
      store.collectGather(materialId);
    }
  }

  update() {
    const store = useGameStore.getState();
    const now = Date.now();
    for (const node of this.nodes) {
      const endsAt = store.gatherCooldownEndsAt[node.def.id] ?? 0;
      if (endsAt === 0) {
        node.setReady(true, 1);
      } else if (now >= endsAt) {
        node.label.setText('タップで回収！');
        node.body.setAlpha(1);
        node.emoji.setAlpha(1);
        node.ready = true;
      } else {
        const total = node.def.gatherTimeMs;
        const remaining = endsAt - now;
        const progress = 1 - remaining / total;
        node.setReady(false, Math.max(0, Math.min(1, progress)));
      }
    }
  }
}
