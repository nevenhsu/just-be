# The Animal Grove（動物桃花源）

> **v2 重構中（2026-11-17 起）**：設定以 `STORY.md` 為唯一來源。專案只做 Higgsfield 起的影音製作；v1 的 day 01～04 故事頁、設定與網頁部署一律忽略（2026-12-10 移出 git，只留本機 `archive/`，不讀、不參考）。網頁自動部署已停用。
> **正篇**：`STORY.md` 定案前不寫故事頁、不生正篇素材。
> **實驗期（2026-12-08 ～ 12-22）**：發到 X／IG 的實驗作品不受此限，規則與兩個工作流工具見 `AGENTS.md`。

## 文件分工
- `STORY.md`：故事設定（定案內容），含〈生活態度〉。
- `PRODUCTION.md`：單篇作品的製作流程（圖片 → 影片 → 剪輯、聲音 → 交付 Google Drive），含〈審美與品味〉。
- `TECHNIQUES.md`：可重複用的說故事手法（附標籤）。
- `WORKS.md`：用手法做出的單篇作品與製作規格。
- `AGENTS.md`：協作規範、實驗期規則、【第一性原理拆解】與【剃刀審計】。
- `HIGGSFIELD.md`：模型分工與省點規則。
- `PITFALLS.md`：避坑紀錄，是累積的經驗。**每次生圖、改圖、做影片前先查有沒有對應的經驗**，照已驗證的做法寫 prompt、選模型；生成後再對照檢查。
- `WORKFLOW.md`：故事開發到動畫製作的流程（要做動畫時才用）。
- `scripts/style-*.txt`、`scripts/style-prompt.txt`：畫風文字的唯一來源。
- `experiments/LOG.md`：每次實驗一行。

## 生圖
圖片用 Higgsfield CLI 生成（`scripts/gen-image.sh` 是包裝腳本，預設 `gpt_image_2_6`），由 Claude 自動執行，不需再詢問：

```bash
scripts/gen-image.sh <輸出路徑.jpg> <landscape|square|portrait|sheet> "<英文畫面描述>" [參考圖 ...]
```

- 改圖用 `edit`：`scripts/gen-image.sh <輸出.jpg> edit "<要改什麼，其他不變>" <底圖> [設定稿 ...]`。**修改細節一律優先用 `nano_banana_3`＋遮罩**（`edit` 預設）：加 `HF_BOX="x,y,w,h"`（底圖像素座標，多框用 `;` 隔開）框住要改的地方，框外不動（見 `PITFALLS.md` 第 8 節）；一次框一個錯處、寫明現在錯在哪。nano_banana_3 改錯（例如數量一直不對）時，**自動換 `HF_IMAGE_MODEL=seedream_5_5` 同一個框再試**，結果只把框內貼回底圖；從零生圖預設 `gpt_image_2_6`（見 `PITFALLS.md` 第 5 節）。
- **換比例做影片／Story 的參考圖，優先用 `nano_banana_3`**：`edit` 加 `HF_RATIO`。Story 固定 9:16，短片固定 16:9，流程見 `PRODUCTION.md` 二-1。
- 預設 `2k`＋`medium`（約 1 點）；試構圖用 `HF_QUALITY=low`。換畫風用 `HF_STYLE_FILE=scripts/style-xxx.txt`。
- 參考圖放畫面裡出場角色的設定稿；需要時加風格參考圖（如 `ref/style-clay.jpg`）。不放無關角色。
- 並行執行沒問題（腳本靠 job id 找圖）；多張圖用 Bash 背景執行並行處理。
- 生成後用 Read 看一眼：有文字、錯物種、多餘的東西，或看不出手作材質（跑成平面插畫、光滑 CG、真實照片），就重生一次。
- `<img>` 一律附中文 `alt`，用相對路徑。

## 發到 X／IG
每件要發的作品都主動標 AI：附可直接貼的說明文字（含「AI 生成／Higgsfield」聲明與 #AIart #AIgenerated #Higgsfield），並提醒在 IG 打開「AI 資訊」標示。
