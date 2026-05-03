import { useEffect, useState } from 'react';
import { PhaserGame, type GameSceneKey } from '../../game/PhaserGame';
import { useGameStore } from '../../store/gameStore';
import { HUD } from '../components/HUD';
import { MaterialBadges } from '../components/MaterialBadges';
import { Modal } from '../components/Modal';
import { CraftMenu } from './CraftMenu';
import { DisplayMenu } from './DisplayMenu';
import { UpgradeMenu } from './UpgradeMenu';

type Panel = null | 'craft' | 'display' | 'upgrade';

interface Props {
  onTitle: () => void;
}

export function ShopUI({ onTitle }: Props) {
  const [scene, setScene] = useState<GameSceneKey>('Shop');
  const [panel, setPanel] = useState<Panel>(null);
  const touchSeen = useGameStore((s) => s.touchSeen);

  useEffect(() => {
    const id = window.setInterval(() => touchSeen(), 10_000);
    const onHide = () => touchSeen();
    document.addEventListener('visibilitychange', onHide);
    return () => {
      window.clearInterval(id);
      document.removeEventListener('visibilitychange', onHide);
    };
  }, [touchSeen]);

  return (
    <div className="relative w-full h-full">
      <div className="absolute inset-0">
        <PhaserGame scene={scene} />
      </div>

      <div className="absolute top-2 left-2 right-2 flex items-start justify-between pointer-events-none z-10">
        <div className="pointer-events-auto"><HUD /></div>
        <div className="pointer-events-auto"><MaterialBadges /></div>
      </div>

      <div className="absolute top-2 right-2 z-10 pointer-events-auto" style={{ marginTop: 56 }}>
        <button className="btn-secondary text-xs" onClick={onTitle}>タイトルへ</button>
      </div>

      <div className="absolute bottom-2 left-1/2 -translate-x-1/2 z-10 pointer-events-auto">
        <div className="flex gap-2 panel py-2 px-2">
          <button
            className={scene === 'Shop' ? 'btn-primary text-xs' : 'btn-secondary text-xs'}
            onClick={() => setScene('Shop')}
          >
            🏠 お店
          </button>
          <button
            className={scene === 'Gathering' ? 'btn-primary text-xs' : 'btn-secondary text-xs'}
            onClick={() => setScene('Gathering')}
          >
            🌳 採集
          </button>
          <div className="w-px bg-wheat" />
          <button className="btn-secondary text-xs" onClick={() => setPanel('craft')}>🛠️ 作る</button>
          <button className="btn-secondary text-xs" onClick={() => setPanel('display')}>🪟 並べる</button>
          <button className="btn-secondary text-xs" onClick={() => setPanel('upgrade')}>⭐ 強化</button>
        </div>
      </div>

      <Modal open={panel === 'craft'} title="🛠️ クラフト" onClose={() => setPanel(null)}>
        <CraftMenu />
      </Modal>
      <Modal open={panel === 'display'} title="🪟 商品を並べる" onClose={() => setPanel(null)}>
        <DisplayMenu />
      </Modal>
      <Modal open={panel === 'upgrade'} title="⭐ アップグレード" onClose={() => setPanel(null)}>
        <UpgradeMenu />
      </Modal>
    </div>
  );
}
