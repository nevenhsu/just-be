# HIGGSFIELD.md — Higgsfield AI 製作與點數控管規範

> 本文件定義《The Animal Grove（動物桃花源）》進行視覺、角色設定、分鏡、影片與音訊製作的標準流程與省點規範。
> 故事設定與世界觀以 [`STORY.md`](./STORY.md) 為唯一準則；**在 `STORY.md` 設定定案且確定進入動畫製作前，不提前產出正式故事素材、不生影片與配樂。**

---

## 1. 視覺風格基準（Prompt 關鍵字）

> **畫風文字的唯一來源是 `scripts/` 裡的風格檔**，`gen-image.sh` 會自動加在 prompt 前面；換風格用 `HF_STYLE_FILE=scripts/style-xxx.txt`。要改畫風就改那些檔，不在這裡重寫關鍵字。
> 也可以上傳**風格參考圖**（`--image`，模型的基本功能）：陶藝風格為 `ref/style-clay.jpg`（`ref/IMG_6896.HEIC` 的 JPG 版）。

| 風格 | 檔案 | 用途 |
|---|---|---|
| 捷克／當代獨立毛氈與軟陶偶動畫 | `scripts/style-prompt.txt`（預設） | 主視覺（常態正篇） |
| 陶藝生活風格（實驗） | `scripts/style-clay-lifestyle.txt` | 實驗期 X／IG 作品 |
| 木雕與銅線腳定格偶 | `scripts/style-woodcopper.txt` | 特別節目／番外 |
| 東亞民藝・一刀彫與張子 | `scripts/style-mingei.txt` | 特別節目／番外 |

### 已定案參考圖庫（`ref/`）
- **參考圖原則**：生圖時上傳**該畫面出現角色的設定稿**＋需要時的**風格參考圖**（`--image`），不上傳無關角色的設定稿。
- **已定案人類主角**：
  - 小男生：`ref/characters/boy-sheet.jpg`
  - 小女生：`ref/characters/girl-sheet.jpg`

---

## 2. 標準製作順序（避免重工與風格跑偏）

嚴格依照以下順序推進，確保每個階段的產出都能直接作為下一階段的參考：

```text
1. 定故事（STORY.md）
   ↓
2. 定風格（用 gpt_image_2_6＋第 1 節文字關鍵字定下主視覺與角色初稿）
   ↓
3. 出角色設定稿（初稿參考圖產出三視圖，作為後續唯一基準）
   ↓
4. 畫分鏡與空景（草圖先試構圖 → 文字關鍵字＋出場角色的設定稿出關鍵幀；純空景只用文字關鍵字；局部修正用 edit 模式改圖）
   ↓
5. 測動態（seedance_2_5 草稿模式 --draft true 測運鏡與節奏）
   ↓
6. 出正片（seedance_2_5 正式模式跑定案關鍵幀，--generate_audio false）
   ↓
7. 加台詞、音效與配樂（四軌分離混音）
```

---

## 3. 點數保護鐵則（Credit-Efficiency Rules）

1. **從零生圖用 `gpt_image_2_6`**：走 `scripts/gen-image.sh`，腳本會把風格檔（預設 `scripts/style-prompt.txt`，可用 `HF_STYLE_FILE` 換）的文字加在 prompt 前面。
2. **細節修改優先用 `nano_banana_3`＋遮罩**（2026-12-09 使用者定）：`edit` 模式預設就是它，加 `HF_BOX="x,y,w,h"` 框住要改的地方，框外完全不動（見 `PITFALLS.md` 第 8 節）。GPT 連續改圖會越改越「燒」，Seedream 會整張微微重畫、褪色（見第 5 節），所以不當預設；但 **nano_banana_3 改錯時自動換 Seedream 再試**（`HF_IMAGE_MODEL=seedream_5_5`，同一個框；它不吃遮罩、只看紅框，結果只把框內貼回底圖）。2026-12-09 W06 實例：條紋數量 nano_banana_3 三次都錯，Seedream 一次對。
3. **先草稿、後精修**：探索構圖與分鏡用 `z_image` 或 `gpt_image_2_6` 的 `1k`＋`--quality low`；確認後才出 `2k` 定稿。微調服裝或配件時用 `edit` 模式改圖，不從零重抽。
4. **動態測試用正片同一個模型的草稿模式**：測出的運鏡與節奏才能直接沿用。測動態用 `seedance_2_5 --draft true`，確認節奏後再正式出片。只想粗略試構圖時，可用更便宜的 `seedance_2_0_mini`。
5. **送單前查點數**：執行影片或批次任務前，先用 `higgsfield account status` 檢查餘額，並用 `higgsfield generate cost <model> <參數>` 確認實際單價。
6. **同時送單上限（2026-12-09 實測）**：plus 方案 `concurrent_jobs_limit` 是 **6 個工作**，`batch_size 2` 算 2 個。超過就回 `rate_limit_reached`、不扣點，工作根本沒開始。平行送單時算好總數（例：7 個聲音 × 2 版＝14，要分批），或改成一次 2～3 個；送完要檢查每個 JSON 是不是真的 `completed`，不是就重送。
7. **安全過濾（nsfw）**：`seed_audio_1_5` 的提示寫「7 歲小女孩＋倒抽一口氣」會被判 `nsfw`、不出檔。角色聲音改寫成「handmade puppet character with a light high child-like voice」，避免寫實際年齡。

---

## 4. 模型任務分工表

| 製作階段／任務 | 推薦模型／工具 | 選擇理由與省點策略 |
|---|---|---|
| **分鏡草圖／構圖試錯** | `z_image` / `gpt_image_2_6`（`1k`＋`--quality low`） | 單價最低；草圖本來就會丟掉，只用來快速確認鏡頭構圖。 |
| **定風格／角色初稿／設定稿／空景／關鍵幀** | `gpt_image_2_6` | 從零生圖；測試先用 `1k`，定稿用 `2k`。 |
| **細節微調（手指、表情、配件、局部修正）** | `nano_banana_3`＋`HF_BOX` 遮罩（`edit` 模式預設） | 只動框內，框外不變；一次框一個錯處。 |
| **框選局部修改（只改某一塊）** | `nano_banana_3`（`HF_BOX` 預設） | 真遮罩，框外像素不變；要搬位置、改構圖仍然重新生成。 |
| **換比例（影片／Story 關鍵幀參考圖）** | `nano_banana_3`（`edit` 模式；Story 固定 `HF_RATIO=9:16`，短片固定 `16:9`） | 2026-12-09 使用者定。W06 第 2 格方圖擴成 9:16 時，角色、動作、質感都保留，天空和沙灘自然延伸；整個畫面縮小到配合寬度。 |
| **動態預覽／運鏡測試** | `seedance_2_5 --draft true`（粗略試構圖可用 `seedance_2_0_mini`） | 和正片同一個模型，測出的運鏡與節奏最能沿用到正片，避免跨廠重測。 |
| **正式正片動畫鏡頭（I2V）** | `seedance_2_5` 草稿 → `bytedance_video_upscale`（pro） | 一張場景關鍵幀＋出場角色設計稿；草稿確認後用 pro upscale 成 1080p（2026-12-09 使用者定），畫面和草稿一致、點數只要 1～10；不重跑 `seedance_2_5 1080p`（80 點）。 |
| **角色台詞配音（TTS）** | `qwen_audio_tts` / `inworld_text_to_speech` / 外部配音 | 先產出乾淨無雜音的乾聲台詞音檔（Dry Voice）。 |
| **環境音效／配樂** | `seed_audio` / `sonilo_music` | `seed_audio` 專責環境音與 Foley 音效；`sonilo_music` 專責背景配樂。 |

---

## 5. 參考單價（2026-11-17 用 `higgsfield generate cost` 估價）

> 價格會變動，送單前仍以 `higgsfield generate cost` 為準。

| 模型與設定 | 點數 |
|---|---|
| `z_image` | 0.15 |
| `gpt_image_2_6` `1k` `low` | 0.25 |
| `gpt_image_2_6` `2k` `low` | 0.5 |
| `gpt_image_2_6` `2k` `medium` | 1 |
| `gpt_image_2_6` `1k` `high` | 1.5 |
| `gpt_image_2_6` `2k` `high` | 2.75 |
| `seedream_5_5` `2k`（2026-12-08 估價） | 1.5 |
| `nano_banana_3` `2k`（2026-12-09 估價） | 1.75 |
| `nano_banana_2_lite`（不建議，比 `gpt_image_2_6` 低品質貴） | 1 |
| `seedance_2_0_mini` `720p` 5 秒 | 5 |
| `seedance_2_5 --draft true` 5 秒 | 15 |
| `seedance_2_5` `720p` 5 秒 | 35 |
| `seedance_2_5` `1080p` 5 秒 | 80 |
| `bytedance_video_upscale` `1080p` 5 秒（standard／pro，2026-12-09 估價） | 1／10 |

---

## 6. 四軌分離與音訊／對話製作規範

為避免影片模型的原生音軌將「環境音、台詞與配樂」混死導致後期無法更換，統一採用 **畫面、台詞、音效、配樂四軌分離**：

1. **生片一律關閉原生音軌（純畫面輸出）**
   - `seedance_2_5` 的 `generate_audio` 預設是開啟的，生成純動作鏡頭時一律帶入 **`--generate_audio false`**，只產出乾淨畫面，方便後期自由更換音效與配樂。
2. **對話／台詞製作流程（先配音、後對嘴或疊音）**
   - **先產出乾聲台詞音檔**：以 TTS 或真人錄音先完成乾淨無背景音的台詞檔，確認語氣與停頓。
   - **一般對話鏡頭（推薦大量採用）**：利用軟陶偶極簡表情的美學特性，以 `--generate_audio false` 生成純肢體表演（點頭、歪頭、遞物、轉身），後期直接疊上台詞音軌，最省點數且畫面破綻最少。
   - **關鍵特寫對嘴鏡頭**：僅在需要明顯開口說話的特寫鏡頭，才將乾聲台詞透過 `--audio <台詞音檔>` 傳入 `seedance_2_5` 生成對嘴動作（Prompt 明確要求不要背景音樂）。
3. **音效與配樂後期獨立生成**
   - 畫面剪輯定案後，再用 `seed_audio` 補齊霧中風聲、落葉、木偶腳步聲等 Foley 音效，最後由 `sonilo_music` 依整場時長與情緒一次生成背景配樂並混音。
