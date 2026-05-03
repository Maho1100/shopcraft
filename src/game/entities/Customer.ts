import Phaser from 'phaser';
import type { CustomerDef } from '../../types';

export class Customer {
  scene: Phaser.Scene;
  def: CustomerDef;
  container: Phaser.GameObjects.Container;
  body: Phaser.GameObjects.Rectangle;
  emoji: Phaser.GameObjects.Text;
  bubble: Phaser.GameObjects.Container | null = null;

  constructor(scene: Phaser.Scene, def: CustomerDef, x: number, y: number) {
    this.scene = scene;
    this.def = def;
    this.body = scene.add.rectangle(0, 0, 28, 40, Phaser.Display.Color.HexStringToColor(def.color).color)
      .setStrokeStyle(2, 0x5b3a1d)
      .setOrigin(0.5, 1);
    this.emoji = scene.add.text(0, -22, def.emoji, { fontSize: '22px' }).setOrigin(0.5);
    this.container = scene.add.container(x, y, [this.body, this.emoji]);
    this.container.setDepth(5);
  }

  walkTo(x: number, durationMs: number, onArrive?: () => void) {
    this.scene.tweens.add({
      targets: this.container,
      x,
      duration: durationMs,
      ease: 'Linear',
      onUpdate: () => {
        const t = (this.scene.time.now / 150) % 2;
        this.container.y = (this.container.y | 0) - 0;
        this.body.scaleY = 1 + Math.sin(t * Math.PI) * 0.04;
      },
      onComplete: () => onArrive?.()
    });
  }

  showBubble(text: string, color = 0xffffff) {
    this.hideBubble();
    const t = this.scene.add.text(0, -54, text, {
      fontSize: '18px',
      color: '#5b3a1d',
      backgroundColor: '#ffffff',
      padding: { x: 8, y: 4 }
    }).setOrigin(0.5).setDepth(20);
    const bg = this.scene.add.rectangle(0, -54, t.width + 16, t.height + 8, color)
      .setStrokeStyle(2, 0x5b3a1d).setOrigin(0.5).setDepth(19);
    this.bubble = this.scene.add.container(0, 0, [bg, t]);
    this.container.add(this.bubble);
  }

  hideBubble() {
    if (this.bubble) {
      this.bubble.destroy();
      this.bubble = null;
    }
  }

  destroy() {
    this.hideBubble();
    this.container.destroy();
  }
}
