# W06 海鷗｜Story 鏡頭表（9:16）

- **成片長度**：約 14 秒（規格 10–15 秒）。
- **3 段影片**（使用者 2026-12-09 定）：四格不是一格一支影片，格子落在影片中段（見 `PRODUCTION.md`〈分鏡概念〉）。第 1 段＝新開頭 k0 → 圖 1；第 2 段＝圖 2 接圖 3；第 3 段＝圖 4 → 新結尾 k5。
- **關鍵幀**：格子 `keyframes/k1-v1.jpg`～`k4-v1.jpg`（2026-12-09 定案）；開頭 `k0-open-v1.jpg`、結尾 `k5-end-v4.jpg`（2026-12-09 定案）。
- **生成**：`seedance_2_5`，`--mode omni_reference --aspect_ratio 9:16 --generate_audio false`，用 `--start-image`／`--end-image` 帶起訖幀，格子關鍵幀若不是起訖就用 `--image` 當參考。先跑草稿（`--draft true`），確認後才出正式版（`1080p`）。一段確認完再做下一段。
- **觀景窗**：第 2 段是男主角的相機視角，觀景窗黑框（`scripts/viewfinder.sh` 的樣式，沒有測光燈）在剪輯時疊上，框本身不動；影片不生框。
- **轉場**：快門聲＋2 格黑畫面（像快門一眨眼），用在第 1→2 段、第 2→3 段。
- **畫面規則**：全場逆光、夕陽在右後方、影子朝左前方，淡淡的長影子；人偶是陶土＋毛氈手作定格動畫質感，動作要有一點定格的頓感，不要太滑順。女主角是麻花繩腿、5 根手指。

## 鏡頭

| 段 | 秒數 | 生成長度 | 關鍵幀 | 動作 | 運鏡 | 聲音提示（時間是成片時間） |
|---|---|---|---|---|---|---|
| 1 | 0.0–4.0 | 5 秒 | 起：k0（新開頭）；中段約 2.5 秒到 k1 | 女主角拿著薯條站定、回頭看夕陽，靈機一動，一手攤掌「托住」太陽，微微踮腳調整姿勢、得意地笑；男主角在左前景舉相機對準她，手指慢慢按下快門。浪輕輕拍岸。 | 從男主角肩後緩慢推近（約 10%） | 0.0 浪聲底噪、遠處海鷗叫起、音樂淡入；3.7 快門「喀嚓」 |
| 2 | 4.0–10.0 | 7 秒 | 起：k2；終：k3 | 銀鷗從左上俯衝，叼走一根薯條，貝雷帽被翅膀風掀飛，女主角嚇一跳、一腳抬起，薯條屑飛散；接著銀鷗飛落到木樁上、挺胸叼著薯條炫耀，女主角回過神，笑著靠過去、舉起剩一半的薯條筒，帽子落在沙上，停在合照。 | 觀景窗視角：前半手持晃動、畫面微斜跟著海鷗甩；後半穩住、對好構圖 | 4.0 黑畫面後切入；4.2 翅膀「呼」；4.5 海鷗叫；4.6 女主角「啊！」短促驚呼；4.8 薯條屑沙沙；6.5 翅膀落定「啪嗒」；7.5 女主角咯咯笑；8.5 海鷗得意「嘎」；9.7 快門「喀嚓」 |
| 3 | 10.0–14.0 | 5 秒 | 起：k4；終：k5（新結尾） | 兩人坐在沙灘上看夕陽；薯條筒倒在沙上，幾隻海鷗搶吃、兩隻拉扯同一根薯條、有的只是站著；第一隻海鷗站在女主角旁邊。太陽沉到一半，女主角把頭靠在男主角肩上；薯條吃光，海鷗吃飽了：兩隻並排坐下、一隻把頭埋進翅膀睡、小海鷗走向女主角、一隻偎在她身邊、一隻飛向夕陽。 | 慢慢往後拉、微微上搖帶到夕陽 | 10.0 黑畫面後切入；10.3 海鷗們吱吱喳喳；11.0 拉扯薯條的小拔河聲；12.5 音樂收尾；14.0 浪聲淡出 |

## 生成用 prompt（英文，送 seedance_2_5）

共通結尾（每段都加）：`Handmade stop-motion miniature, clay and wool-felt puppets, slightly stepped stop-motion movement. Backlit golden-hour sunset behind the subjects, soft faint long shadows toward the camera. Keep characters, outfits, braided cord legs, five-finger hands and colours exactly as in the reference frames. No text, no camera viewfinder frame, no new characters.`

1. `The girl stands holding her paper cone of chips and glances back at the setting sun, gets an idea, then raises her open palm under the sun as if holding it, adjusts her pose on tiptoe and smiles proudly; in the left foreground the boy, seen over his shoulder, steadies a vintage film camera and presses the shutter. Gentle waves. Slow push-in from behind the boy's shoulder.`
2. `Start: a silver gull dives in, snatches one chip from the girl's paper cone with wings spread wide; the wind from its wings lifts her mustard beret off into the air; she gasps, one foot lifted, chip crumbs flying. Then the gull lands on the wooden post and stands proudly holding the chip crosswise in its beak; the girl recovers, laughs and leans in with her head toward the gull, raising the half-empty chip cone, her beret lying on the sand — ending exactly on the end frame. Handheld camera, slightly tilted and shaky at first, then steadies into the final composition.`
3. `Seen from behind, the boy and the girl sit on the sand watching the sunset; the tipped-over chip cone lies on the sand while gulls peck at chips, two gulls tug the same chip, others just stand; the first gull stands beside the girl. The sun slowly sinks halfway into the sea; the girl rests her head on the boy's shoulder and one gull flies off toward the sun, ending on the end frame. Slow pull-back with a slight tilt up toward the sun.`

## 點數估計（送單前用 `higgsfield generate cost` 再確認）

| 項目 | 單價（5 秒） | 數量 | 小計 |
|---|---|---|---|
| `seedance_2_5 --draft true` | 15 | 3 段（第 2 段 7 秒，約 21） | 約 51 |
| `seedance_2_5` `1080p` | 80 | 3 段（第 2 段 7 秒，約 112） | 約 272 |
