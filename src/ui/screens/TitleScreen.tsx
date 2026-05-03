import { useGameStore } from '../../store/gameStore';

interface Props {
  onStart: () => void;
}

export function TitleScreen({ onStart }: Props) {
  const initialized = useGameStore((s) => s.initialized);
  const newGame = useGameStore((s) => s.newGame);

  return (
    <div className="w-full h-full flex flex-col items-center justify-center p-6 text-center bg-gradient-to-b from-sky2 to-cream">
      <div className="text-6xl mb-4">🏠</div>
      <h1 className="text-4xl md:text-5xl font-extrabold text-cocoa mb-2">
        ちいさなお店の物語
      </h1>
      <p className="text-cocoa/80 mb-8">のんびり作って、のんびり売ろう。</p>
      <div className="flex flex-col gap-3 w-64">
        {initialized && (
          <button
            className="btn-primary text-lg py-3"
            onClick={onStart}
          >
            つづきから
          </button>
        )}
        <button
          className={initialized ? 'btn-secondary text-lg py-3' : 'btn-primary text-lg py-3'}
          onClick={() => {
            if (initialized) {
              if (!confirm('セーブを消して新しく始めますか？')) return;
            }
            newGame();
            onStart();
          }}
        >
          {initialized ? 'はじめから' : 'ニューゲーム'}
        </button>
      </div>
      <p className="mt-10 text-xs text-cocoa/60">v0.1 MVP</p>
    </div>
  );
}
