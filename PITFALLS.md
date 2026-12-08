# 避坑紀錄

> 生圖、做影片時踩過的坑和修法。一個坑一節：**症狀 → 原因 → 修法 → 預防**。
> 生成後檢查時對照這份；同一個坑再出現，就把修法改得更準，不重複加節。

## 1. 動態近景裡，角色的手腳跑掉（2026-12-08，W06 第 2 格）
- **症狀**：女主角嚇一跳的近景裡，腿變成裙下兩截粗黑短柱（設定稿是細麻花繩腿＋綁帶短靴）；手變成五指僵硬張開、偏真人的手。
- **原因**：換成動態大、裁切緊的鏡位時，模型顧著動作和構圖，沒照設定稿畫手腳；腳被裁到邊緣時也最容易亂畫。
- **修法**：用出錯的那張當底改圖，**再帶一次該角色的設定稿**，prompt 只寫要改的部位，其他寫明不變：
  - 腳：明寫「thin twisted brown cord legs + small brown leather lace-up ankle boots, exactly like the sheet」，並把鏡頭稍微拉遠，讓整雙腳入鏡。
  - 手：明寫「simple smooth matte clay puppet hands with five soft rounded fingers (one thumb + four fingers), not realistic human hands」，再寫每隻手在做什麼（握住紙筒底部、舉起的手放鬆、手指自然微彎）。
  - 一次改圖就修好（`works/W06-海鷗/panels/p2-draft-v3.jpg`）。
- **預防**：換鏡位或動作大的格子，第一次生成就帶入角色設定稿，並在 prompt 寫出腿、鞋、手的樣子；生成後檢查手腳是否和設定稿一致。
- **腿一律是麻花繩腿（2026-12-09 使用者確認）**：不只動態鏡位，**每一格**男女主角的腿都要和設定稿一致——細細的棕色**麻花繩腿**（看得到扭轉的繩紋），接棕色皮革綁帶短靴；不是粗黑柱、不是光滑圓棍、不是銅線、也不是真人的腿。風格檔寫的「copper wire legs」是給陶土動物的，人偶要另外寫清楚：「legs are thin twisted brown rope/cord with visible twist, exactly like the sheet, NOT copper wire, NOT smooth sticks, NOT human legs」。生成後放大看腿：有沒有繩紋、粗細、鞋子是否和設定稿相同。
- **人偶手指是 5 支（2026-12-09 使用者確認）**：男女主角都是拇指＋4 根手指。prompt 寫「five soft rounded fingers (one thumb + four fingers)」；生成後放大數手指，多或少都算錯。（先前一度誤記成 4 指，已更正。）
- **補充（W06 第 2 格 v7→v8→GPT v4）**：拿東西的手容易多長手指（紙筒正面又冒出四根手指），握法方向也常錯。最穩的做法是**讓手藏起來**：她的**右手**（觀眾左邊）正手從紙筒**後面**握住，只露出指尖扣在紙筒邊緣，看不到拇指、手掌和手背。寫法：「grips the cone with a normal forehand grip from BEHIND it, only the rounded fingertips peek over the near edge of the cone, no thumb/palm/back of hand visible, no fingers on the cone's front」。露出越少，手指數量和方向越不會出錯。
- **撐地的手拇指錯邊（2026-12-09，W06 第 4 格 p4-new-v9→v10）**：背影坐姿、往後撐地的手，模型常把拇指畫在內側（靠身體那側）。手心朝下、手指朝後（朝鏡頭）時，拇指應該在**外側**（離身體那側）。寫法：「palm-down, fingers pointing back toward the camera, each THUMB on the OUTER side away from the body: left hand's thumb on the viewer's LEFT, right hand's thumb on the viewer's RIGHT」。Seedream 原地改一次就修好。生成後放大看每隻手的拇指在哪一側。

## 2. 逆光場景的陰影方向錯（2026-12-08，W06 第 1 格）
- **症狀**：夕陽在畫面右後方，角色和木樁的影子卻往左橫著倒，像光從正右邊打來；角色面向觀眾的那一面也太亮。
- **原因**：prompt 只寫「夕陽在右」，模型把光當成側光，沒推出「光在後方 → 影子朝觀眾」。
- **修法**：用出錯的那張當底改圖，明寫光的物理關係：「the low sun is at the back-right, everything is backlit, all shadows stretch long toward the FRONT-LEFT toward the viewer, not sideways; warm rim light on the right edges of hair and shoulders; sides facing the viewer in soft warm shade」。一次改圖就修好（`works/W06-海鷗/panels/p1-draft-v2.jpg`）。
- **預防**：有明顯光源（夕陽、窗、燈）的格子，第一次生成就寫出光源的前後左右位置、影子朝哪裡、輪廓光在哪一側；生成後看影子方向對不對。
- **補充（2026-12-09，W06 第 1 格 p1-new-v3→v4）**：只寫「影子朝左前方」，模型會把影子畫成往左**橫倒**的斜線。夕陽在人物正後方時，影子要沿「夕陽→物體」的連線**幾乎垂直往畫面下緣**延伸，只微微偏左。寫法：「each shadow follows the straight line from the sun through the object toward the camera: almost VERTICALLY DOWN the image, tilted only ~20° left, NOT diagonally sideways」。**太陽在遠方，光線是平行的，所以畫面裡所有影子的方向幾乎一致、彼此平行**（不是從太陽放射出去）。寫法加上「all shadows are parallel and point in the same direction」。檢查方法：比對畫面中每個物體的影子，角度要一樣。正面偏亮的問題改圖不一定修得乾淨，定稿時再壓暗。

## 3. 風格參考圖會被照搬造型（2026-12-08，e02／W06 銀鷗）
- **症狀**：帶風格參考圖 `ref/style-clay.jpg` 生陶鳥，結果幾乎照搬參考圖裡的鳥（星星刻紋、銅腳、黑白釉），太像原作者的作品。
- **原因**：參考圖裡有和要生的主體同類的東西（鳥），模型會把它當成造型參考，不只拿材質和畫風。
- **修法**：生新角色設定稿時**不帶風格參考圖**，只用風格文字檔（`HF_STYLE_FILE=scripts/style-clay-lifestyle.txt`）描述材質；需要對比例或手作質感時，改帶已定案的角色設定稿，並在 prompt 寫「use the reference only for scale and craft quality, do not copy her」。銀鷗設定稿用這個做法一次成功（`ref/characters/gull-sheet.jpg`）。
- **預防**：要帶風格參考圖之前，先看圖裡有沒有和要生的主體同類的東西；有的話就不帶，或在 prompt 寫明只取材質、不取造型。
- **補充（2026-12-09，W06 第 4 格）**：群像稿（`gull-flock-sheet.jpg`）也一樣會被照搬：排列、大小、連道具（皺紙袋）都抄進畫面，寫「只取造型、不取排列」也擋不住。生分鏡時**不帶群像稿**，只帶單隻設定稿，用文字逐隻描述動作和位置；拿掉後比例和紙袋問題就消失了。

## 4. 斜背包、髮色在改圖中跑掉（2026-12-08，W06 第 3 格）
- **症狀**：女主角的斜背包左右相反（設定稿是背帶掛她的右肩、包包在她的左腰）；連續改圖幾次後，髮色從深巧克力棕漂成偏紅的淺棕。
- **原因**：改圖時 prompt 沒提包包，模型重畫身體時隨意擺；每次改圖都以上一張為底，顏色會一點一點漂移，沒有再對回設定稿。
- **修法**：改圖時帶設定稿，左右用兩種說法一起寫，避免模型搞混視角：「strap over HER RIGHT shoulder (the viewer's left), bag at HER LEFT hip (the viewer's right)」；髮色明寫「same dark chocolate brown as the sheet」。一次就修好（`works/W06-海鷗/panels/p3-draft-v4.jpg`）。
- **補充（2026-12-09，W06 第 4 格 p4-new-v8）**：**背影鏡頭的左右會反過來**。正面時「她的右肩＝觀眾左邊」，背影時「她的右肩＝觀眾右邊」。p4 寫成正面的對照，結果包包掛反。背影的格子要寫「seen from behind: strap over HER RIGHT shoulder (also the viewer's RIGHT), bag at HER LEFT hip (the viewer's LEFT)」；相機、包包這類掛在身前的東西，背影時寫「only the strap is visible across her back, the bag/camera itself is on the front」。
- **預防**：每格生成後，對照設定稿檢查不對稱的配件（斜背包、帽子刺繡的位置）和髮色、服裝顏色；連續改圖超過兩次，下一次一定要帶設定稿。

## 5. GPT 連續改圖越改越「燒」（2026-12-08，W06 第 3 格對照實驗）
- **症狀**：用 `gpt_image_2_6` 以上一張為底連續改圖，畫面一輪比一輪亮、對比越來越高、橘色越來越重，毛髮和陶土質感越來越銳利；還常常不照指令改。
- **實驗**：`p3-draft-v4.jpg` 用同一句指令（只把嘴改成「喔」）連改 3 次。GPT：對比 41.3 → 42.8 → 43.6 → 45.1、亮度 130 → 139，嘴型完全沒改。`seedream_5_5`：第一次改後飽和度約降一成、畫面變淡，之後 3 輪對比都是 40.7，嘴型有照改。
- **修法**：細節微調一律用 `scripts/gen-image.sh <輸出> edit "<要改什麼，其他不變>" <底圖> [設定稿 ...]`（預設 `seedream_5_5`）。2026-12-09 用它修男女主角設定稿的手指，一次到位、顏色幾乎不變。
- **預防**：第一次用 Seedream 改完，對照原圖看顏色；淡掉太多就在 prompt 寫「keep the original saturation and warm colors」，或定稿後在 Final Cut 補色。比例用 `edit` 模式自動的 `auto`，強制換比例會讓模型重畫背景。
- **停損（2026-12-09，W06 第 2 格）**：同一格改圖超過 3 次還在修細節，就停止改圖，用 `gpt_image_2_6` **從頭生成**：不帶任何草稿當底，只帶設定稿和場景稿，把這幾輪修對的細節全部寫進 prompt。第 2 格改了 8 版越改越怪，從頭生成一次就全對（`works/W06-海鷗/panels/p2-new.jpg`）。

## 6. Seedream 改圖搬不動東西（2026-12-08，W06 第 4 格）
- **症狀**：用 `edit`（`seedream_5_5`）要把一隻銀鷗從中景搬到遠方浪邊、縮小，連改兩次都只在原地轉了方向，位置和大小幾乎不動；要「把人移到畫面中央、重新構圖」也沒做到。
- **原因**：Seedream 改圖偏向保留原圖的版面，擅長原地改（顏色、表情、朝向、換道具），不擅長移動、縮放物件或重新構圖。
- **修法**：要搬位置或換構圖時，不用 Seedream 硬改：改用 `gpt_image_2_6` 從頭生成（帶鏡位參考圖＋設定稿），或接受原位置。原地的小修再交給 Seedream。
- **預防**：改圖前先分類——「原地改」用 `edit`；「搬位置、改大小、換構圖」直接重新生成，第一次就把站位寫清楚。

## 7. 改圖後眼睛變成黑珠子（2026-12-09，W06 第 2 格）
- **症狀**：要「補回掉色的眼睛」，結果眼睛變成又大又亮的黑珠子；再寫「小一點、柔一點」，仍然太黑。
- **原因**：「black dot eyes」這種字眼會被畫成純黑高光的珠子；設定稿的眼睛其實是小小的、邊緣柔和、嵌在陶土上的深色點。
- **修法**：不要寫 black，寫「tiny soft warm dark-brown (cocoa) dots, noticeably lighter than black, soft blended edges, like little painted dots on clay」。一次就對（`works/W06-海鷗/panels/p2-draft-v8.jpg`）。
- **預防**：描述人偶眼睛一律用「暖深棕的小點」，不用 black；改圖後放大看臉，對照設定稿的眼睛大小和深淺。

## 8. 紅框標示要改的地方（2026-12-09，W06 第 4 格 p4-new-v11→v12）
- **做法**：Higgsfield CLI 沒有遮罩／局部重繪。改用 ffmpeg 在**副本**上畫紅框（`drawbox=x=..:y=..:w=..:h=..:color=red:t=6`），乾淨原圖當底圖、紅框副本當第二張參考圖，prompt 寫「第二張用紅框標出唯一要改的地方，只改框內，成品不要畫紅框」。
- **結果**：成品沒有殘留紅框、框外完全沒動（這點有用）；但框內的手幾乎沒變，手指數還是錯。紅框只解決「改哪裡」，不解決「模型畫不好手」。
- **成功例（p4-new-v12→v13）**：框住右下幼鳥、改材質（擬真絨毛→陶土），一次就對，其他地方不動。材質、顏色這類「原地改」配紅框很有效。
- **結論**：紅框適合「指認位置」的修改（改錯了別的地方、同類物件很多時）；手指數這類模型本身的弱點，改用藏手的姿勢（第 1 節）比反覆改圖有效。

