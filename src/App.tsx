import { useEffect, useState } from 'react';
import { TitleScreen } from './ui/screens/TitleScreen';
import { ShopUI } from './ui/screens/ShopUI';
import { OfflineReport } from './ui/screens/OfflineReport';
import { useGameStore } from './store/gameStore';

type View = 'title' | 'game';

export default function App() {
  const [view, setView] = useState<View>('title');
  const [offline, setOffline] = useState<{ coins: number; sold: number } | null>(null);
  const loadAndApplyOffline = useGameStore((s) => s.loadAndApplyOffline);

  useEffect(() => {
    if (view !== 'game') return;
    const r = loadAndApplyOffline();
    if (r && r.offlineCoins > 0) setOffline({ coins: r.offlineCoins, sold: r.offlineSold });
  }, [view, loadAndApplyOffline]);

  return (
    <div className="w-screen h-screen overflow-hidden">
      {view === 'title' ? (
        <TitleScreen onStart={() => setView('game')} />
      ) : (
        <ShopUI onTitle={() => setView('title')} />
      )}
      {offline && (
        <OfflineReport
          coins={offline.coins}
          sold={offline.sold}
          onClose={() => setOffline(null)}
        />
      )}
    </div>
  );
}
