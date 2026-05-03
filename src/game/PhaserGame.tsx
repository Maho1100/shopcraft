import { useEffect, useRef } from 'react';
import Phaser from 'phaser';
import { ShopScene } from './scenes/ShopScene';
import { GatheringScene } from './scenes/GatheringScene';

export type GameSceneKey = 'Shop' | 'Gathering';

interface Props {
  scene: GameSceneKey;
}

export function PhaserGame({ scene }: Props) {
  const containerRef = useRef<HTMLDivElement>(null);
  const gameRef = useRef<Phaser.Game | null>(null);

  useEffect(() => {
    if (!containerRef.current || gameRef.current) return;
    const game = new Phaser.Game({
      type: Phaser.AUTO,
      parent: containerRef.current,
      backgroundColor: '#fff8e7',
      scale: {
        mode: Phaser.Scale.FIT,
        autoCenter: Phaser.Scale.CENTER_BOTH,
        width: 900,
        height: 540
      },
      scene: [ShopScene, GatheringScene],
      physics: { default: 'arcade' }
    });
    gameRef.current = game;
    game.scene.start(scene);
    return () => {
      game.destroy(true);
      gameRef.current = null;
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  useEffect(() => {
    const game = gameRef.current;
    if (!game) return;
    const target: GameSceneKey = scene;
    const all: GameSceneKey[] = ['Shop', 'Gathering'];
    for (const key of all) {
      if (key === target) {
        if (!game.scene.isActive(key)) {
          if (game.scene.getScene(key)) {
            game.scene.start(key);
          }
        }
      } else {
        if (game.scene.isActive(key)) game.scene.stop(key);
      }
    }
  }, [scene]);

  return (
    <div
      ref={containerRef}
      className="w-full h-full"
      style={{ touchAction: 'none' }}
    />
  );
}
