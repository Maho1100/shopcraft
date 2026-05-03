#!/usr/bin/env bash
set -e
cd /workspaces/shopcraft

mkdir -p .github/workflows public/icons \
  src/data src/game/entities src/game/scenes src/game/systems \
  src/store src/types src/ui/components src/ui/screens src/utils

cat <<'EOF' > package.json
{
  "name": "shopcraft",
  "private": true,
  "version": "0.1.0",
  "type": "module",
  "description": "ちいさなお店の物語 - a cozy shop management game",
  "scripts": {
    "dev": "vite",
    "build": "tsc -b && vite build",
    "preview": "vite preview",
    "typecheck": "tsc -b --noEmit",
    "cap:sync": "cap sync",
    "cap:add:ios": "cap add ios"
  },
  "dependencies": {
    "@capacitor/core": "^6.1.2",
    "@capacitor/ios": "^6.1.2",
    "phaser": "^3.80.1",
    "react": "^18.3.1",
    "react-dom": "^18.3.1",
    "zustand": "^4.5.5"
  },
  "devDependencies": {
    "@capacitor/cli": "^6.1.2",
    "@types/react": "^18.3.12",
    "@types/react-dom": "^18.3.1",
    "@vitejs/plugin-react": "^4.3.3",
    "autoprefixer": "^10.4.20",
    "postcss": "^8.4.47",
    "tailwindcss": "^3.4.14",
    "typescript": "^5.6.3",
    "vite": "^5.4.10",
    "vite-plugin-pwa": "^0.20.5"
  }
}
EOF

cat <<'EOF' > tsconfig.json
{
  "files": [],
  "references": [
    { "path": "./tsconfig.app.json" },
    { "path": "./tsconfig.node.json" }
  ]
}
EOF

cat <<'EOF' > tsconfig.app.json
{
  "compilerOptions": {
    "target": "ES2020",
    "useDefineForClassFields": true,
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "resolveJsonModule": true,
    "isolatedModules": true,
    "moduleDetection": "force",
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noFallthroughCasesInSwitch": true
  },
  "include": ["src"]
}
EOF

cat <<'EOF' > tsconfig.node.json
{
  "compilerOptions": {
    "target": "ES2022",
    "lib": ["ES2023"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "isolatedModules": true,
    "moduleDetection": "force",
    "noEmit": true,
    "strict": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noFallthroughCasesInSwitch": true
  },
  "include": ["vite.config.ts"]
}
EOF

cat <<'EOF' > vite.config.ts
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import { VitePWA } from 'vite-plugin-pwa';

export default defineConfig({
  base: '/shopcraft/',
  plugins: [
    react(),
    VitePWA({
      registerType: 'autoUpdate',
      includeAssets: ['favicon.svg', 'icons/icon-192.svg', 'icons/icon-512.svg'],
      manifest: {
        name: 'ちいさなお店の物語',
        short_name: 'CozyStore',
        description: '小さなお店を切り盛りする経営シミュレーション',
        theme_color: '#f5deb3',
        background_color: '#fff8e7',
        display: 'standalone',
        orientation: 'landscape',
        scope: '/shopcraft/',
        start_url: '/shopcraft/',
        icons: [
          {
            src: 'icons/icon-192.svg',
            sizes: '192x192',
            type: 'image/svg+xml',
            purpose: 'any maskable'
          },
          {
            src: 'icons/icon-512.svg',
            sizes: '512x512',
            type: 'image/svg+xml',
            purpose: 'any maskable'
          }
        ]
      },
      workbox: {
        globPatterns: ['**/*.{js,css,html,svg,png,json}']
      }
    })
  ]
});
EOF

cat <<'EOF' > tailwind.config.js
/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{ts,tsx}'],
  theme: {
    extend: {
      colors: {
        cream: '#fff8e7',
        wheat: '#f5deb3',
        cocoa: '#5b3a1d',
        leaf: '#7caa55',
        sky2: '#bfe5f3'
      },
      fontFamily: {
        round: ['"M PLUS Rounded 1c"', '"Hiragino Maru Gothic ProN"', 'system-ui', 'sans-serif']
      }
    }
  },
  plugins: []
};
EOF

cat <<'EOF' > postcss.config.js
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {}
  }
};
EOF

cat <<'EOF' > capacitor.config.ts
import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.example.cozystore',
  appName: 'ちいさなお店の物語',
  webDir: 'dist',
  ios: {
    contentInset: 'always'
  },
  server: {
    androidScheme: 'https'
  }
};

export default config;
EOF

cat <<'EOF' > .gitignore
node_modules
dist
dist-ssr
*.local
.DS_Store
.vite
*.log
*.tsbuildinfo
ios/App/Pods
ios/App/build
ios/App/App.xcworkspace
.env
.env.local
EOF

cat <<'EOF' > index.html
<!doctype html>
<html lang="ja">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/shopcraft/favicon.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, user-scalable=no" />
    <meta name="theme-color" content="#f5deb3" />
    <meta name="apple-mobile-web-app-capable" content="yes" />
    <meta name="apple-mobile-web-app-status-bar-style" content="default" />
    <meta name="apple-mobile-web-app-title" content="ちいさなお店の物語" />
    <link rel="apple-touch-icon" href="/shopcraft/icons/icon-192.svg" />
    <title>ちいさなお店の物語</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=M+PLUS+Rounded+1c:wght@400;700&display=swap" rel="stylesheet" />
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.tsx"></script>
  </body>
</html>
EOF

cat <<'EOF' > .github/workflows/deploy.yml
name: Deploy to GitHub Pages

on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: 'pages'
  cancel-in-progress: false

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
      - run: npm ci
      - run: npm run build
      - uses: actions/configure-pages@v5
      - uses: actions/upload-pages-artifact@v3
        with:
          path: ./dist

  deploy:
    needs: build
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    steps:
      - id: deployment
        uses: actions/deploy-pages@v4
EOF

cat <<'EOF' > public/favicon.svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <rect width="64" height="64" rx="12" fill="#f5deb3"/>
  <path d="M10 30 L32 12 L54 30 L54 54 L10 54 Z" fill="#a87250" stroke="#5b3a1d" stroke-width="2"/>
  <rect x="26" y="36" width="12" height="18" fill="#5b3a1d"/>
  <rect x="14" y="34" width="10" height="10" fill="#bfe5f3" stroke="#5b3a1d" stroke-width="1.5"/>
  <rect x="40" y="34" width="10" height="10" fill="#bfe5f3" stroke="#5b3a1d" stroke-width="1.5"/>
</svg>
EOF

cat <<'EOF' > public/icons/icon-192.svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 192 192" width="192" height="192">
  <rect width="192" height="192" rx="36" fill="#fff8e7"/>
  <rect x="8" y="8" width="176" height="176" rx="28" fill="#f5deb3"/>
  <path d="M30 96 L96 36 L162 96 L162 162 L30 162 Z" fill="#a87250" stroke="#5b3a1d" stroke-width="6"/>
  <rect x="78" y="110" width="36" height="52" fill="#5b3a1d"/>
  <circle cx="106" cy="138" r="3" fill="#f5deb3"/>
  <rect x="42" y="106" width="28" height="28" fill="#bfe5f3" stroke="#5b3a1d" stroke-width="4"/>
  <rect x="122" y="106" width="28" height="28" fill="#bfe5f3" stroke="#5b3a1d" stroke-width="4"/>
  <rect x="60" y="20" width="72" height="22" rx="6" fill="#fffbe8" stroke="#5b3a1d" stroke-width="4"/>
  <text x="96" y="36" text-anchor="middle" font-family="sans-serif" font-weight="700" font-size="14" fill="#5b3a1d">SHOP</text>
</svg>
EOF

cat <<'EOF' > public/icons/icon-512.svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512" width="512" height="512">
  <rect width="512" height="512" rx="96" fill="#fff8e7"/>
  <rect x="24" y="24" width="464" height="464" rx="72" fill="#f5deb3"/>
  <path d="M80 256 L256 96 L432 256 L432 432 L80 432 Z" fill="#a87250" stroke="#5b3a1d" stroke-width="14"/>
  <rect x="208" y="294" width="96" height="138" fill="#5b3a1d"/>
  <circle cx="282" cy="368" r="8" fill="#f5deb3"/>
  <rect x="112" y="282" width="76" height="76" fill="#bfe5f3" stroke="#5b3a1d" stroke-width="10"/>
  <rect x="324" y="282" width="76" height="76" fill="#bfe5f3" stroke="#5b3a1d" stroke-width="10"/>
  <rect x="160" y="56" width="192" height="60" rx="16" fill="#fffbe8" stroke="#5b3a1d" stroke-width="10"/>
  <text x="256" y="98" text-anchor="middle" font-family="sans-serif" font-weight="700" font-size="36" fill="#5b3a1d">SHOP</text>
</svg>
EOF

cat <<'EOF' > src/index.css
@tailwind base;
@tailwind components;
@tailwind utilities;

html, body, #root {
  height: 100%;
  margin: 0;
  padding: 0;
  overscroll-behavior: none;
  -webkit-tap-highlight-color: transparent;
  background-color: #fff8e7;
  font-family: 'M PLUS Rounded 1c', 'Hiragino Maru Gothic ProN', system-ui, sans-serif;
  color: #5b3a1d;
}

button {
  -webkit-user-select: none;
  user-select: none;
  touch-action: manipulation;
}

#root {
  display: flex;
  align-items: center;
  justify-content: center;
}

@layer components {
  .pixel-shadow {
    box-shadow: 0 4px 0 rgba(91, 58, 29, 0.25);
  }
  .btn-primary {
    @apply bg-leaf text-white font-bold rounded-2xl px-4 py-2 pixel-shadow active:translate-y-0.5 active:shadow-none disabled:opacity-50 disabled:cursor-not-allowed;
  }
  .btn-secondary {
    @apply bg-wheat text-cocoa font-bold rounded-2xl px-4 py-2 pixel-shadow active:translate-y-0.5 active:shadow-none disabled:opacity-50;
  }
  .panel {
    @apply bg-cream/95 rounded-3xl border-4 border-wheat p-4 shadow-xl;
  }
}
EOF

cat <<'EOF' > src/main.tsx
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';
import './index.css';
import { registerSW } from 'virtual:pwa-register';

registerSW({ immediate: true });

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
EOF

cat <<'EOF' > src/vite-env.d.ts
/// <reference types="vite/client" />
/// <reference types="vite-plugin-pwa/client" />
EOF

cat <<'EOF' > src/App.tsx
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
EOF

cat <<'EOF' > src/types/index.ts
export type MaterialId = string;
export type RecipeId = string;
export type CustomerId = string;
export type UpgradeId = string;

export interface MaterialDef {
  id: MaterialId;
  name: string;
  emoji: string;
  color: string;
  gatherTimeMs: number;
}

export interface RecipeDef {
  id: RecipeId;
  name: string;
  emoji: string;
  cost: Record<MaterialId, number>;
  basePrice: number;
  craftTimeMs: number;
  unlockShopLevel: number;
}

export interface CustomerDef {
  id: CustomerId;
  name: string;
  emoji: string;
  color: string;
  walkSpeed: number;
  spendMultiplier: number;
  weight: number;
  unlockShopLevel: number;
}

export type UpgradeKind = 'sign' | 'shelfSlot' | 'gatherSpeed';

export interface UpgradeLevel {
  level: number;
  cost: number;
  effectValue: number;
  description: string;
}

export interface UpgradeDef {
  id: UpgradeId;
  kind: UpgradeKind;
  name: string;
  emoji: string;
  levels: UpgradeLevel[];
}

export interface ProductInstance {
  uid: string;
  recipeId: RecipeId;
  price: number;
}

export type ShelfSlot = ProductInstance | null;

export interface GameState {
  initialized: boolean;
  coins: number;
  shopLevel: number;
  materials: Record<MaterialId, number>;
  inventory: ProductInstance[];
  shelf: ShelfSlot[];
  upgradeLevels: Record<UpgradeId, number>;
  gatherCooldownEndsAt: Record<MaterialId, number>;
  lastSeenAt: number;
  totalEarned: number;
  customersServed: number;
}
EOF

cat <<'EOF' > src/data/materials.json
[
  {
    "id": "wood",
    "name": "木",
    "emoji": "🪵",
    "color": "#a07040",
    "gatherTimeMs": 5000
  },
  {
    "id": "stone",
    "name": "石",
    "emoji": "🪨",
    "color": "#8a8a8a",
    "gatherTimeMs": 5000
  }
]
EOF

cat <<'EOF' > src/data/recipes.json
[
  {
    "id": "wood_toy",
    "name": "木のおもちゃ",
    "emoji": "🪀",
    "cost": { "wood": 2 },
    "basePrice": 12,
    "craftTimeMs": 0,
    "unlockShopLevel": 1
  },
  {
    "id": "stone_charm",
    "name": "石の置物",
    "emoji": "🗿",
    "cost": { "stone": 2 },
    "basePrice": 14,
    "craftTimeMs": 0,
    "unlockShopLevel": 1
  },
  {
    "id": "wood_chair",
    "name": "木の椅子",
    "emoji": "🪑",
    "cost": { "wood": 3, "stone": 1 },
    "basePrice": 28,
    "craftTimeMs": 0,
    "unlockShopLevel": 2
  },
  {
    "id": "stone_lantern",
    "name": "石灯ろう",
    "emoji": "🏮",
    "cost": { "wood": 1, "stone": 3 },
    "basePrice": 32,
    "craftTimeMs": 0,
    "unlockShopLevel": 3
  }
]
EOF

cat <<'EOF' > src/data/customers.json
[
  {
    "id": "villager",
    "name": "村人さん",
    "emoji": "🧑",
    "color": "#e0a070",
    "walkSpeed": 60,
    "spendMultiplier": 1.0,
    "weight": 70,
    "unlockShopLevel": 1
  },
  {
    "id": "child",
    "name": "こども",
    "emoji": "🧒",
    "color": "#f0c060",
    "walkSpeed": 90,
    "spendMultiplier": 0.7,
    "weight": 25,
    "unlockShopLevel": 1
  },
  {
    "id": "merchant",
    "name": "行商人",
    "emoji": "🧓",
    "color": "#9070d0",
    "walkSpeed": 45,
    "spendMultiplier": 1.8,
    "weight": 8,
    "unlockShopLevel": 2
  },
  {
    "id": "noble",
    "name": "貴族",
    "emoji": "🤴",
    "color": "#d0a0e0",
    "walkSpeed": 50,
    "spendMultiplier": 2.5,
    "weight": 3,
    "unlockShopLevel": 3
  }
]
EOF

cat <<'EOF' > src/data/upgrades.json
[
  {
    "id": "sign",
    "kind": "sign",
    "name": "看板",
    "emoji": "🪧",
    "levels": [
      { "level": 1, "cost": 50, "effectValue": 1.5, "description": "客足が1.5倍に" },
      { "level": 2, "cost": 200, "effectValue": 2.0, "description": "客足が2倍に" },
      { "level": 3, "cost": 800, "effectValue": 3.0, "description": "客足が3倍に" }
    ]
  },
  {
    "id": "shelfSlot",
    "kind": "shelfSlot",
    "name": "陳列棚の追加",
    "emoji": "🗄️",
    "levels": [
      { "level": 1, "cost": 80, "effectValue": 2, "description": "棚が2マスに" },
      { "level": 2, "cost": 300, "effectValue": 3, "description": "棚が3マスに" }
    ]
  },
  {
    "id": "gatherSpeed",
    "kind": "gatherSpeed",
    "name": "採集の道具",
    "emoji": "⛏️",
    "levels": [
      { "level": 1, "cost": 60, "effectValue": 0.7, "description": "採集が30%速く" },
      { "level": 2, "cost": 250, "effectValue": 0.5, "description": "採集が50%速く" },
      { "level": 3, "cost": 1000, "effectValue": 0.3, "description": "採集が70%速く" }
    ]
  }
]
EOF

cat <<'EOF' > src/data/index.ts
import materialsRaw from './materials.json';
import recipesRaw from './recipes.json';
import customersRaw from './customers.json';
import upgradesRaw from './upgrades.json';
import type { MaterialDef, RecipeDef, CustomerDef, UpgradeDef } from '../types';

export const materials = materialsRaw as MaterialDef[];
export const recipes = recipesRaw as RecipeDef[];
export const customers = customersRaw as CustomerDef[];
export const upgrades = upgradesRaw as UpgradeDef[];

export const materialMap: Record<string, MaterialDef> = Object.fromEntries(
  materials.map((m) => [m.id, m])
);
export const recipeMap: Record<string, RecipeDef> = Object.fromEntries(
  recipes.map((r) => [r.id, r])
);
export const customerMap: Record<string, CustomerDef> = Object.fromEntries(
  customers.map((c) => [c.id, c])
);
export const upgradeMap: Record<string, UpgradeDef> = Object.fromEntries(
  upgrades.map((u) => [u.id, u])
);
EOF

cat <<'EOF' > src/utils/random.ts
export function pickWeighted<T extends { weight: number }>(items: T[]): T | null {
  if (items.length === 0) return null;
  const total = items.reduce((sum, item) => sum + item.weight, 0);
  if (total <= 0) return items[0];
  let r = Math.random() * total;
  for (const item of items) {
    r -= item.weight;
    if (r <= 0) return item;
  }
  return items[items.length - 1];
}

export function uid(): string {
  return Math.random().toString(36).slice(2, 10) + Date.now().toString(36).slice(-4);
}

export function randInt(min: number, max: number): number {
  return Math.floor(Math.random() * (max - min + 1)) + min;
}
EOF

cat <<'EOF' > src/game/systems/economy.ts
import { recipes, customers, upgradeMap } from '../../data';
import type { GameState, ProductInstance } from '../../types';

export function getSignMultiplier(state: GameState): number {
  const lvl = state.upgradeLevels.sign ?? 0;
  if (lvl <= 0) return 1;
  const def = upgradeMap.sign;
  return def.levels[lvl - 1]?.effectValue ?? 1;
}

export function getShelfCapacity(state: GameState): number {
  const lvl = state.upgradeLevels.shelfSlot ?? 0;
  if (lvl <= 0) return 1;
  const def = upgradeMap.shelfSlot;
  return def.levels[lvl - 1]?.effectValue ?? 1;
}

export function getGatherSpeedFactor(state: GameState): number {
  const lvl = state.upgradeLevels.gatherSpeed ?? 0;
  if (lvl <= 0) return 1;
  const def = upgradeMap.gatherSpeed;
  return def.levels[lvl - 1]?.effectValue ?? 1;
}

const BASE_SPAWN_INTERVAL_MS = 8000;

export function getSpawnIntervalMs(state: GameState): number {
  const mult = getSignMultiplier(state);
  return Math.max(1500, BASE_SPAWN_INTERVAL_MS / mult);
}

export function unlockedRecipes(state: GameState) {
  return recipes.filter((r) => r.unlockShopLevel <= state.shopLevel);
}

export function unlockedCustomers(state: GameState) {
  return customers.filter((c) => c.unlockShopLevel <= state.shopLevel);
}

export function priceFor(recipeId: string): number {
  const r = recipes.find((x) => x.id === recipeId);
  return r ? r.basePrice : 0;
}

/** Returns coins earned from offline shelf sales for the given elapsed milliseconds. */
export function computeOfflineSales(
  state: GameState,
  elapsedMs: number
): { coins: number; soldUids: string[] } {
  const interval = getSpawnIntervalMs(state);
  const customersInWindow = Math.floor(elapsedMs / interval);
  if (customersInWindow <= 0) return { coins: 0, soldUids: [] };

  const pool = unlockedCustomers(state);
  if (pool.length === 0) return { coins: 0, soldUids: [] };
  const totalWeight = pool.reduce((s, c) => s + c.weight, 0);
  const avgSpend = pool.reduce((s, c) => s + (c.weight / totalWeight) * c.spendMultiplier, 0);

  const shelf = [...state.shelf];
  let coins = 0;
  const soldUids: string[] = [];
  for (let i = 0; i < customersInWindow; i++) {
    const filledIdxs = shelf
      .map((p, idx) => (p ? idx : -1))
      .filter((idx) => idx >= 0);
    if (filledIdxs.length === 0) break;
    const idx = filledIdxs[Math.floor(Math.random() * filledIdxs.length)];
    const product = shelf[idx] as ProductInstance;
    coins += Math.round(product.price * avgSpend);
    soldUids.push(product.uid);
    shelf[idx] = null;
  }
  return { coins, soldUids };
}

/** Determine new shop level based on totalEarned thresholds. */
export function shopLevelFor(totalEarned: number): number {
  if (totalEarned >= 2000) return 4;
  if (totalEarned >= 600) return 3;
  if (totalEarned >= 150) return 2;
  return 1;
}
EOF

cat <<'EOF' > src/game/systems/spawning.ts
import { customers as allCustomers } from '../../data';
import type { CustomerDef, GameState } from '../../types';
import { pickWeighted } from '../../utils/random';

export function pickCustomer(state: GameState): CustomerDef | null {
  const pool = allCustomers.filter((c) => c.unlockShopLevel <= state.shopLevel);
  return pickWeighted(pool);
}
EOF

cat <<'EOF' > src/store/gameStore.ts
import { create } from 'zustand';
import { persist, createJSONStorage } from 'zustand/middleware';
import type { GameState, MaterialId, RecipeId, UpgradeId, ProductInstance } from '../types';
import { materials, recipeMap, upgradeMap } from '../data';
import { uid } from '../utils/random';
import {
  computeOfflineSales,
  getGatherSpeedFactor,
  getShelfCapacity,
  priceFor,
  shopLevelFor
} from '../game/systems/economy';

interface Actions {
  newGame: () => void;
  loadAndApplyOffline: () => { offlineCoins: number; offlineSold: number } | null;
  startGather: (materialId: MaterialId) => boolean;
  collectGather: (materialId: MaterialId) => boolean;
  craft: (recipeId: RecipeId) => boolean;
  placeOnShelf: (productUid: string, slotIndex: number) => boolean;
  takeFromShelf: (slotIndex: number) => boolean;
  sellSlot: (slotIndex: number, payout: number) => void;
  buyUpgrade: (upgradeId: UpgradeId) => boolean;
  touchSeen: () => void;
  hardReset: () => void;
}

const DEFAULT_STATE: GameState = {
  initialized: false,
  coins: 0,
  shopLevel: 1,
  materials: { wood: 0, stone: 0 },
  inventory: [],
  shelf: [null, null, null],
  upgradeLevels: {},
  gatherCooldownEndsAt: {},
  lastSeenAt: 0,
  totalEarned: 0,
  customersServed: 0
};

function freshState(): GameState {
  const mats: Record<string, number> = {};
  for (const m of materials) mats[m.id] = 0;
  return {
    ...DEFAULT_STATE,
    initialized: true,
    materials: mats,
    shelf: [null, null, null],
    lastSeenAt: Date.now()
  };
}

export type GameStore = GameState & Actions;

export const useGameStore = create<GameStore>()(
  persist(
    (set, get) => ({
      ...DEFAULT_STATE,

      newGame: () => set(freshState()),

      loadAndApplyOffline: () => {
        const s = get();
        if (!s.initialized) return null;
        const now = Date.now();
        const elapsed = Math.max(0, now - (s.lastSeenAt || now));
        if (elapsed < 30_000) {
          set({ lastSeenAt: now });
          return { offlineCoins: 0, offlineSold: 0 };
        }
        const cappedElapsed = Math.min(elapsed, 1000 * 60 * 60 * 8);
        const { coins, soldUids } = computeOfflineSales(s, cappedElapsed);
        if (coins <= 0) {
          set({ lastSeenAt: now });
          return { offlineCoins: 0, offlineSold: 0 };
        }
        const remainingShelf = s.shelf.map((p) =>
          p && soldUids.includes(p.uid) ? null : p
        );
        const totalEarned = s.totalEarned + coins;
        set({
          shelf: remainingShelf,
          coins: s.coins + coins,
          totalEarned,
          shopLevel: shopLevelFor(totalEarned),
          customersServed: s.customersServed + soldUids.length,
          lastSeenAt: now
        });
        return { offlineCoins: coins, offlineSold: soldUids.length };
      },

      startGather: (materialId) => {
        const s = get();
        const def = materials.find((m) => m.id === materialId);
        if (!def) return false;
        const now = Date.now();
        const ready = (s.gatherCooldownEndsAt[materialId] ?? 0) <= now;
        if (!ready) return false;
        const factor = getGatherSpeedFactor(s);
        const endsAt = now + def.gatherTimeMs * factor;
        set({
          gatherCooldownEndsAt: { ...s.gatherCooldownEndsAt, [materialId]: endsAt }
        });
        return true;
      },

      collectGather: (materialId) => {
        const s = get();
        const endsAt = s.gatherCooldownEndsAt[materialId] ?? 0;
        if (endsAt === 0 || Date.now() < endsAt) return false;
        set({
          materials: { ...s.materials, [materialId]: (s.materials[materialId] ?? 0) + 1 },
          gatherCooldownEndsAt: { ...s.gatherCooldownEndsAt, [materialId]: 0 }
        });
        return true;
      },

      craft: (recipeId) => {
        const s = get();
        const def = recipeMap[recipeId];
        if (!def) return false;
        if (def.unlockShopLevel > s.shopLevel) return false;
        for (const [mid, qty] of Object.entries(def.cost)) {
          if ((s.materials[mid] ?? 0) < qty) return false;
        }
        const newMats = { ...s.materials };
        for (const [mid, qty] of Object.entries(def.cost)) {
          newMats[mid] = (newMats[mid] ?? 0) - qty;
        }
        const product: ProductInstance = {
          uid: uid(),
          recipeId: def.id,
          price: def.basePrice
        };
        set({
          materials: newMats,
          inventory: [...s.inventory, product]
        });
        return true;
      },

      placeOnShelf: (productUid, slotIndex) => {
        const s = get();
        const cap = getShelfCapacity(s);
        if (slotIndex < 0 || slotIndex >= cap) return false;
        if (s.shelf[slotIndex]) return false;
        const product = s.inventory.find((p) => p.uid === productUid);
        if (!product) return false;
        const newShelf = [...s.shelf];
        newShelf[slotIndex] = product;
        set({
          shelf: newShelf,
          inventory: s.inventory.filter((p) => p.uid !== productUid)
        });
        return true;
      },

      takeFromShelf: (slotIndex) => {
        const s = get();
        const product = s.shelf[slotIndex];
        if (!product) return false;
        const newShelf = [...s.shelf];
        newShelf[slotIndex] = null;
        set({
          shelf: newShelf,
          inventory: [...s.inventory, product]
        });
        return true;
      },

      sellSlot: (slotIndex, payout) => {
        const s = get();
        const product = s.shelf[slotIndex];
        if (!product) return;
        const newShelf = [...s.shelf];
        newShelf[slotIndex] = null;
        const totalEarned = s.totalEarned + payout;
        set({
          shelf: newShelf,
          coins: s.coins + payout,
          totalEarned,
          shopLevel: shopLevelFor(totalEarned),
          customersServed: s.customersServed + 1
        });
      },

      buyUpgrade: (upgradeId) => {
        const s = get();
        const def = upgradeMap[upgradeId];
        if (!def) return false;
        const currentLvl = s.upgradeLevels[upgradeId] ?? 0;
        const next = def.levels[currentLvl];
        if (!next) return false;
        if (s.coins < next.cost) return false;
        set({
          coins: s.coins - next.cost,
          upgradeLevels: { ...s.upgradeLevels, [upgradeId]: currentLvl + 1 }
        });
        return true;
      },

      touchSeen: () => set({ lastSeenAt: Date.now() }),

      hardReset: () => set({ ...DEFAULT_STATE })
    }),
    {
      name: 'cozystore-save-v1',
      storage: createJSONStorage(() => localStorage),
      partialize: (state): GameState => ({
        initialized: state.initialized,
        coins: state.coins,
        shopLevel: state.shopLevel,
        materials: state.materials,
        inventory: state.inventory,
        shelf: state.shelf,
        upgradeLevels: state.upgradeLevels,
        gatherCooldownEndsAt: state.gatherCooldownEndsAt,
        lastSeenAt: state.lastSeenAt,
        totalEarned: state.totalEarned,
        customersServed: state.customersServed
      })
    }
  )
);

export { priceFor };
EOF

cat <<'EOF' > src/game/entities/Customer.ts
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
EOF

cat <<'EOF' > src/game/entities/Material.ts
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
EOF

cat <<'EOF' > src/game/scenes/ShopScene.ts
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
EOF

cat <<'EOF' > src/game/scenes/GatheringScene.ts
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
EOF

cat <<'EOF' > src/game/PhaserGame.tsx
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
EOF

cat <<'EOF' > src/ui/components/HUD.tsx
import { useGameStore } from '../../store/gameStore';

export function HUD() {
  const coins = useGameStore((s) => s.coins);
  const shopLevel = useGameStore((s) => s.shopLevel);
  const served = useGameStore((s) => s.customersServed);

  return (
    <div className="flex items-center gap-3 px-3 py-2 bg-cream/95 rounded-2xl border-4 border-wheat pixel-shadow">
      <div className="flex items-center gap-1 font-bold">
        <span className="text-xl">🪙</span>
        <span className="tabular-nums">{coins}</span>
      </div>
      <div className="w-px h-6 bg-wheat" />
      <div className="flex items-center gap-1 font-bold">
        <span className="text-xl">🏠</span>
        <span>Lv.{shopLevel}</span>
      </div>
      <div className="w-px h-6 bg-wheat" />
      <div className="flex items-center gap-1 text-sm">
        <span>👥</span>
        <span className="tabular-nums">{served}</span>
      </div>
    </div>
  );
}
EOF

cat <<'EOF' > src/ui/components/MaterialBadges.tsx
import { useGameStore } from '../../store/gameStore';
import { materials } from '../../data';

export function MaterialBadges() {
  const mats = useGameStore((s) => s.materials);
  return (
    <div className="flex gap-2">
      {materials.map((m) => (
        <div
          key={m.id}
          className="flex items-center gap-1 bg-cream/95 border-2 border-wheat rounded-xl px-2 py-1 text-sm font-bold"
        >
          <span>{m.emoji}</span>
          <span className="tabular-nums">{mats[m.id] ?? 0}</span>
        </div>
      ))}
    </div>
  );
}
EOF

cat <<'EOF' > src/ui/components/Modal.tsx
import type { ReactNode } from 'react';

interface Props {
  open: boolean;
  title: string;
  onClose: () => void;
  children: ReactNode;
}

export function Modal({ open, title, onClose, children }: Props) {
  if (!open) return null;
  return (
    <div
      className="fixed inset-0 z-30 bg-black/40 flex items-center justify-center p-4"
      onClick={onClose}
    >
      <div
        className="panel w-full max-w-2xl max-h-[85vh] flex flex-col"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="flex items-center justify-between mb-3">
          <h2 className="text-xl font-bold text-cocoa">{title}</h2>
          <button onClick={onClose} className="btn-secondary text-sm">
            閉じる
          </button>
        </div>
        <div className="overflow-y-auto pr-1">{children}</div>
      </div>
    </div>
  );
}
EOF

cat <<'EOF' > src/ui/screens/TitleScreen.tsx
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
EOF

cat <<'EOF' > src/ui/screens/CraftMenu.tsx
import { useGameStore } from '../../store/gameStore';
import { recipes, materialMap } from '../../data';

export function CraftMenu() {
  const shopLevel = useGameStore((s) => s.shopLevel);
  const mats = useGameStore((s) => s.materials);
  const craft = useGameStore((s) => s.craft);
  const inventoryCount = useGameStore((s) => s.inventory.length);

  const visible = recipes.filter((r) => r.unlockShopLevel <= shopLevel);
  const locked = recipes.filter((r) => r.unlockShopLevel > shopLevel);

  return (
    <div className="space-y-3">
      <p className="text-sm text-cocoa/80">
        在庫: <span className="font-bold">{inventoryCount}</span> 個
      </p>
      <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
        {visible.map((r) => {
          const canMake = Object.entries(r.cost).every(
            ([mid, qty]) => (mats[mid] ?? 0) >= qty
          );
          return (
            <div
              key={r.id}
              className="bg-white border-2 border-wheat rounded-2xl p-3 flex items-center gap-3"
            >
              <div className="text-4xl">{r.emoji}</div>
              <div className="flex-1">
                <div className="font-bold text-cocoa">{r.name}</div>
                <div className="text-xs text-cocoa/70">基本価格 {r.basePrice}🪙</div>
                <div className="flex flex-wrap gap-1 mt-1">
                  {Object.entries(r.cost).map(([mid, qty]) => {
                    const m = materialMap[mid];
                    const ok = (mats[mid] ?? 0) >= qty;
                    return (
                      <span
                        key={mid}
                        className={`text-xs px-2 py-0.5 rounded-full border ${
                          ok ? 'bg-leaf/20 border-leaf text-cocoa' : 'bg-red-100 border-red-300 text-red-800'
                        }`}
                      >
                        {m?.emoji}×{qty}
                      </span>
                    );
                  })}
                </div>
              </div>
              <button
                className="btn-primary text-sm"
                disabled={!canMake}
                onClick={() => craft(r.id)}
              >
                作る
              </button>
            </div>
          );
        })}
      </div>
      {locked.length > 0 && (
        <div className="opacity-60">
          <p className="text-xs mb-2">🔒 解放されていないレシピ</p>
          <div className="grid grid-cols-2 gap-2">
            {locked.map((r) => (
              <div
                key={r.id}
                className="bg-wheat/40 border border-wheat rounded-xl p-2 text-xs"
              >
                {r.emoji} {r.name}（店Lv.{r.unlockShopLevel}〜）
              </div>
            ))}
          </div>
        </div>
      )}
    </div>
  );
}
EOF

cat <<'EOF' > src/ui/screens/DisplayMenu.tsx
import { useState } from 'react';
import { useGameStore } from '../../store/gameStore';
import { recipeMap } from '../../data';
import { getShelfCapacity } from '../../game/systems/economy';

export function DisplayMenu() {
  const inventory = useGameStore((s) => s.inventory);
  const shelf = useGameStore((s) => s.shelf);
  const placeOnShelf = useGameStore((s) => s.placeOnShelf);
  const takeFromShelf = useGameStore((s) => s.takeFromShelf);
  const cap = useGameStore((s) => getShelfCapacity(s));
  const [selected, setSelected] = useState<string | null>(null);

  return (
    <div className="space-y-4">
      <div>
        <h3 className="font-bold mb-2">📦 在庫から選ぶ</h3>
        {inventory.length === 0 ? (
          <p className="text-sm text-cocoa/70">クラフト画面で商品を作ってください。</p>
        ) : (
          <div className="grid grid-cols-3 sm:grid-cols-4 gap-2">
            {inventory.map((p) => {
              const def = recipeMap[p.recipeId];
              const isSel = selected === p.uid;
              return (
                <button
                  key={p.uid}
                  onClick={() => setSelected(isSel ? null : p.uid)}
                  className={`rounded-xl border-2 p-2 text-center transition ${
                    isSel ? 'border-leaf bg-leaf/20' : 'border-wheat bg-white'
                  }`}
                >
                  <div className="text-3xl">{def?.emoji}</div>
                  <div className="text-xs font-bold">{def?.name}</div>
                  <div className="text-xs">{p.price}🪙</div>
                </button>
              );
            })}
          </div>
        )}
      </div>

      <div>
        <h3 className="font-bold mb-2">🪟 棚に置く</h3>
        <div className="flex gap-2">
          {shelf.map((slot, i) => {
            const enabled = i < cap;
            return (
              <div
                key={i}
                className={`flex-1 aspect-square rounded-xl border-2 p-2 flex flex-col items-center justify-center text-center ${
                  enabled
                    ? 'border-wheat bg-white'
                    : 'border-cocoa/20 bg-cocoa/10 opacity-60'
                }`}
              >
                {!enabled ? (
                  <div className="text-xs">🔒 ロック中</div>
                ) : slot ? (
                  <>
                    <div className="text-3xl">{recipeMap[slot.recipeId]?.emoji}</div>
                    <div className="text-xs">{slot.price}🪙</div>
                    <button
                      className="btn-secondary text-xs mt-1 px-2 py-0.5"
                      onClick={() => takeFromShelf(i)}
                    >
                      取る
                    </button>
                  </>
                ) : (
                  <button
                    className="btn-primary text-xs"
                    disabled={!selected}
                    onClick={() => {
                      if (!selected) return;
                      if (placeOnShelf(selected, i)) setSelected(null);
                    }}
                  >
                    置く
                  </button>
                )}
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
EOF

cat <<'EOF' > src/ui/screens/UpgradeMenu.tsx
import { useGameStore } from '../../store/gameStore';
import { upgrades } from '../../data';

export function UpgradeMenu() {
  const coins = useGameStore((s) => s.coins);
  const levels = useGameStore((s) => s.upgradeLevels);
  const buy = useGameStore((s) => s.buyUpgrade);

  return (
    <div className="space-y-3">
      {upgrades.map((u) => {
        const cur = levels[u.id] ?? 0;
        const next = u.levels[cur];
        const maxed = !next;
        return (
          <div
            key={u.id}
            className="bg-white border-2 border-wheat rounded-2xl p-3 flex items-center gap-3"
          >
            <div className="text-4xl">{u.emoji}</div>
            <div className="flex-1">
              <div className="font-bold">
                {u.name}{' '}
                <span className="text-xs text-cocoa/60">
                  Lv.{cur}
                  {!maxed && ` → ${cur + 1}`}
                </span>
              </div>
              <div className="text-xs text-cocoa/80">
                {maxed ? '最大レベルです！' : next.description}
              </div>
            </div>
            <button
              className="btn-primary text-sm"
              disabled={maxed || coins < (next?.cost ?? 0)}
              onClick={() => buy(u.id)}
            >
              {maxed ? 'MAX' : `${next.cost}🪙`}
            </button>
          </div>
        );
      })}
    </div>
  );
}
EOF

cat <<'EOF' > src/ui/screens/OfflineReport.tsx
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
EOF

cat <<'EOF' > src/ui/screens/ShopUI.tsx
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
EOF

cat <<'EOF' > README.md
# ちいさなお店の物語 (CozyStore) 🏠

のんびり遊べる経営シミュレーションゲーム。素材を集め、商品を作り、お客さまに売って店を大きくしましょう。

- **Web (PWA)**: ブラウザでそのまま遊べる、ホーム画面追加可
- **iOS** (予定): Capacitor 経由でネイティブアプリ化可能

## 技術スタック

- Vite + TypeScript + React 18
- Phaser 3 — 店内・採集の描画レイヤー
- Zustand — 状態管理 (localStorage 自動セーブ)
- Tailwind CSS — UI
- vite-plugin-pwa — PWA (オフライン動作 / ホーム画面追加)
- Capacitor 6 — iOS アプリ化

## セットアップ

    npm install

## 開発

    npm run dev

ブラウザで `http://localhost:5173/shopcraft/` を開いてください。横向き推奨。

## ビルド

    npm run build
    npm run preview

`dist/` 以下に静的ファイルが出力されます。

## PWA 動作確認

1. `npm run build && npm run preview` で配信
2. Chrome / Safari でアクセスし「ホーム画面に追加」
3. 機内モードで起動してオフライン動作を確認

## iOS アプリ化 (Mac 必須)

    npm run build
    npx cap add ios          # 初回のみ
    npx cap sync ios
    npx cap open ios         # Xcode が起動

`appId` は `capacitor.config.ts` で `com.example.cozystore` (仮) を指定。

## デプロイ (GitHub Pages)

- `main` ブランチにプッシュすると `.github/workflows/deploy.yml` が自動実行
- リポジトリの **Settings → Pages → Source** を **GitHub Actions** に設定
- 公開 URL: `https://<user>.github.io/shopcraft/`

## データを増やす

すべてのゲームコンテンツは `src/data/*.json` に定義されています。エントリを追加すれば自動で反映されます。

| ファイル | 追加できるもの |
| --- | --- |
| `materials.json` | 採集できる素材 |
| `recipes.json` | 商品レシピ |
| `customers.json` | 客タイプ |
| `upgrades.json` | アップグレード |

## ディレクトリ構成

    src/
    ├── game/        # Phaser のゲーム本体
    │   ├── scenes/      # ShopScene, GatheringScene
    │   ├── entities/    # Customer, MaterialNode
    │   └── systems/     # economy, spawning
    ├── ui/          # React 製 UI
    │   ├── screens/     # Title, ShopUI, Craft, Display, Upgrade, OfflineReport
    │   └── components/  # HUD, MaterialBadges, Modal
    ├── store/       # Zustand store + localStorage 永続化
    ├── data/        # JSON ゲームデータ
    ├── types/       # TypeScript 型定義
    └── utils/

## 操作

- タップ / クリックで全操作（横向き推奨）
- 画面下のタブ: 🏠 お店 / 🌳 採集
- ボタン: 🛠️ 作る / 🪟 並べる / ⭐ 強化

## オフライン進行

- ブラウザを閉じている間も棚の在庫がある分だけ売上が発生（最大 8 時間）
- 素材採集はオフラインでは進みません
EOF

git status

git add .
git commit -m "init"
git push