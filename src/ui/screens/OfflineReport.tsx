interface Props {
  coins: number;
  sold: number;
  onClose: () => void;
}

export function OfflineReport({ coins, sold, onClose }: Props) {
  return (
    <div
      className="fixed inset-0 z-40 bg-black/50 flex items-center justify-center p-4"
      onClick={onClose}
    >
      <div
        className="panel max-w-sm text-center"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="text-4xl mb-2">📜</div>
        <h2 className="text-lg font-bold mb-2">おかえりなさい！</h2>
        <p className="text-sm mb-4">
          お留守の間に <span className="font-bold">{sold}</span> 人のお客さまが来店し、
          <br />
          <span className="text-2xl font-bold">{coins}🪙</span> の売上がありました。
        </p>
        <button className="btn-primary" onClick={onClose}>
          ありがとう！
        </button>
      </div>
    </div>
  );
}
