import Phaser from 'phaser';
import type { MaterialDef } from '../../types';

export class MaterialNode {
  scene: Phaser.Scene;
  def: MaterialDef;
  container: Phaser.GameObjects.Container;
  body: Phaser.GameObjects.Arc;
  emoji: Phaser.GameObjects.Text;
  label: Phaser.GameObjects.Text;
  ready = true;

  constructor(scene: Phaser.Scene, def: MaterialDef, x: number, y: number, onTap: () => void) {
    this.scene = scene;
    this.def = def;
    this.body = scene.add.circle(0, 0, 56, Phaser.Display.Color.HexStringToColor(def.color).color)
      .setStrokeStyle(4, 0x5b3a1d);
    this.emoji = scene.add.text(0, -4, def.emoji, { fontSize: '52px' }).setOrigin(0.5);
    this.label = scene.add.text(0, 70, def.name, {
      fontSize: '20px',
      color: '#5b3a1d',
      fontStyle: 'bold'
    }).setOrigin(0.5);
    this.container = scene.add.container(x, y, [this.body, this.emoji, this.label]);
    this.container.setSize(120, 160);
    this.container.setInteractive(new Phaser.Geom.Circle(0, 0, 60), Phaser.Geom.Circle.Contains);
    this.container.on('pointerdown', () => {
      if (!this.ready) return;
      onTap();
      scene.tweens.add({
        targets: this.container,
        scale: { from: 0.9, to: 1 },
        duration: 200,
        ease: 'Back.out'
      });
    });
  }

  setReady(ready: boolean, progress: number) {
    this.ready = ready;
    this.body.setAlpha(ready ? 1 : 0.45);
    this.emoji.setAlpha(ready ? 1 : 0.45);
    this.label.setText(ready ? this.def.name : `準備中… ${Math.floor(progress * 100)}%`);
  }
}
