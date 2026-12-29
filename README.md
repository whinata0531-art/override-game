# OVERRIDE — 割り込み数値改変バトル

2〜5人オンライン対応の割り込みカードバトル。普通の「攻撃7」を割り込み連鎖で「威力56・盾破壊・対象1位」へ魔改造する。

## 遊ぶ
https://whinata0531-art.github.io/override-game/

- 友達と通信: 部屋を作って4桁コードを共有（ホストは待合室を開いたまま待つ）
- 1人＋AI
- 端末回し（スマホ1台、2〜5人）

## 開発
- 単一ファイル構成: `index.html`（Tailwind CDN / Tone.js / PeerJS）
- ローカル確認: `python3 -m http.server 8000` → http://localhost:8000
- 公開: main に push すると GitHub Pages に自動反映
- AIエージェント向けルール: [AGENTS.md](AGENTS.md)
