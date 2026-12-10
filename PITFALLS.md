# 避坑紀錄

> 生圖、做影片時踩過的坑和修法。一個坑一節：**症狀 → 原因 → 修法 → 預防**。
> 每個坑盡量附**對照圖**（JPG；影片的坑用截圖，影片本身不上傳）。
> 這是累積的經驗：**每次動手前先查有沒有對應的一節**（例如要改手、影子、眼睛、數量、換比例），直接用驗證過的做法；生成後再對照檢查。同一個坑再出現，就把修法改得更準，不重複加節。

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
- **最後解法（2026-12-09，W06 四格）**：AI 改影子一直改不乾淨——不加遮罩幾乎不改；加遮罩要它「重畫成平行淡影」，它照周圍補回原本的深斜影。改成**兩步**：①`nano_banana_3`＋遮罩只框沙地，指令只寫「擦掉所有影子，補成平整沙地」（擦比畫容易）；②本機用 `scripts/add-shadows.py` 畫影子：給每個物體的著地位置和長度，腳本用同一個角度畫柔邊、壓暗約 22% 的長條，**保證平行、保證淡**，傍晚就把長度拉長到出框。不花點數，角度和深淺可以隨時重調。
- **再補充（同日，使用者給逆光參考圖後）**：①逆光時影子**不是**畫面上同一個角度：在地面上平行，但透視下會從「太陽正下方的地平線點」經過各物體的腳往鏡頭放射，`add-shadows.py` 用 `--sun X,Y` 算每條的方向。②形狀像本體（腳細、身寬、頭窄），腳邊最深、往遠漸淡。③**不能有重影**（使用者兩次指出「每張都是」）：AI 遮罩擦影子永遠會留淡淡殘影，肉眼縮圖看不出、疊上新影子就變雙重。改用 `add-shadows.py --flatten`：在框內把沙地提亮到附近沒被遮的沙的亮度（只提亮、保留沙粒），人物／鷗／木樁用「-x,y,w,h」保護框扣掉，再畫新影子。原寫法：畫新影子前，舊影子要擦乾淨（框要包含鷗、木樁腳下），不然 AI 殘影＋新影子＝雙重影子。④整張改質感（不加遮罩）時，模型會自己加回影子、還可能改掉麻花繩腿——質感先改、腿用遮罩修回、最後才擦影子＋畫影子。
- **深淺與樣式（定案）**：使用者喜歡「簡單的淡淡長影子」：`add-shadows.py --shape simple --alpha 0.2 --blur 16`，四格同一組參數，每個個體只畫一條。
- **影子交給 AI 的做法**：AI 直接畫影子方向一定亂。先本機畫底稿（位置、方向、長度對），再用 nano_banana_3＋遮罩只框沙地、要它「照現有影子重畫得自然、不要加新影子、不要加深」；最後把人物、鷗、木樁的框從底稿貼回，避免被 AI 改到。條紋也是同一招（手畫排列 → AI 重畫）。
- **nano_banana_3 照底稿重畫影子，使用者還是覺得不好看；換 Seedream＋紅框（同一份底稿）影子自然多了。** 但 Seedream 會整張微重畫、物件偏移十幾 px，框內貼回會有接縫 → 檢查手指、條紋、帽子沒變後整張採用。
- **場景物件跨格一致**（彩虹小屋）：裁第 1 格當參考圖（`marks/p1-huts-ref.jpg`），prompt 寫明由近到遠每一間的顏色和花紋，用 nano_banana_3＋遮罩只框小屋、避開人物和鷗。
  - 只給整排小屋參考圖，條紋粗細不會對齊（第 3 格跑成細條）。條紋要寫明「寬、等高、從屋簷到地板共約 9～10 條」，並附只裁那兩間的參考圖（`marks/p1-stripes-ref.jpg`）。
  - **數量（幾條紋）nano_banana_3 會一直數錯**：寫「EXACTLY THREE」、說明現在是幾條都沒用（試 3 次）。本機手畫條數對但太醜。Seedream＋紅框一次對 → 規則：nano_banana_3 改錯就自動換 Seedream 同一框再試，結果只把框內貼回（羽化 6px）。
  - **開頭／結尾關鍵幀照抄格子的動作（2026-12-09，W06 k5-end-v1）**：用格子當底圖生「後幾秒」的結尾時，模型會把配角（海鷗）的姿勢原封不動抄過來，只改鏡位和天色，看起來像同一刻。寫「EVERY gull must be in a NEW pose, do NOT copy any pose」還不夠，要**逐隻寫新動作**（吃飽坐著、把頭埋進翅膀睡、走向女主角、飛走），並寫明「不再搶食、不再叫」；道具狀態也要跟著時間變（薯條筒變空）。生成後和底圖並排，逐隻比對姿勢。
  - **場景道具也會走樣（同上 k5-end-v2）**：拉遠重生時，兩根舊木樁被畫成一整排防波堤（4 根＋橫木）。修法：nano_banana_3＋遮罩框住、附上一張只裁木樁的參考圖（`marks/k4-posts-ref.jpg`），寫明「EXACTLY TWO separate posts、No horizontal beams」。換掉後框外還留著舊木樁的**倒影**，要再框一次清掉。預防：開頭／結尾生完，木樁、小屋這類場景道具也要和格子並排比對數量和樣式。
  - 換 9:16 時 prompt 要求「拉近 1.6 倍」，角色比例會變怪（W06 k4-v2 被退）；直接用一般擴圖版本。
  - 遮罩重畫會把原本失焦的背景畫清楚（第 2 格）。景深用本機補：ffmpeg gblur＋遮罩，避開前景（鷗腳、薯條）。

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

## 8. 框選改圖（2026-12-09，W06 第 4 格、第 2 格）
- **工作流**：先用 Read 看底圖、估出要改區域的像素框（底圖多大就用多大的座標，框留一點邊），再跑：
  `HF_BOX="x,y,w,h" scripts/gen-image.sh <輸出> edit "<只描述框內要改成什麼>" <底圖> [設定稿 ...]`
  多個框用 `;` 隔開。改完用 Read 對照原圖，看框內改對沒、框外有沒有動。
- **`nano_banana_3`（`HF_BOX` 預設）**：腳本把框轉成白框黑底遮罩、上傳後當 `mask` 傳入，是真正的局部重繪。實測（`p2-new.jpg` 包包改深綠）：框外平均像素差 0.41（只剩 JPEG 雜訊），框內照改，一次到位。注意框內的東西可能被重畫得稍微變形或變小，所以框要剛好包住目標，不要框太大。
- **`seedream_5_5`（`HF_IMAGE_MODEL=seedream_5_5`）**：Seedream 不吃遮罩，腳本改成在副本上畫紅框、當第二張參考圖，prompt 註明只改框內、不要畫紅框。p4-new-v12→v13 框住幼鳥改材質（擬真絨毛→陶土）一次就對。但它其實會整張重畫：同一個框把貝雷帽改綠，框外平均差 6.26（臉、海鷗、頭髮都微微變了），`nano_banana_3` 只有 0.45。要框外完全不動就用預設的 `nano_banana_3`。
- **手指數（p4-v15→v17）**：`nano_banana_3` 遮罩修手比 Seedream 有效：四框一起改修好 3 隻；剩下那隻**單獨框、明寫「現在只有 4 支，要 5 支」**就修好。一次框一隻、說出現在錯在哪，比籠統寫「五指」準。
- **6 指（p4-v17）**：只寫「現在只有 4 支，加到 5 支」，模型多加了兩支變 6 指。要寫「EXACTLY FIVE digits in total, no more and no fewer: ONE thumb plus FOUR fingers」，並說出現在是幾支。p4-v20～v22 這樣寫，三隻手一次各修好。
- **影子（p1～p4，2026-12-09）**：影子分散在整片沙地，框不住。`nano_banana_3` **不加遮罩**、prompt 只寫影子，多數格子其他地方幾乎不動（整張平均差 1～3）；但要寫「Do not remove shadows」，否則影子可能整個消失（p4-v18）；偶爾會整張重新取景（p2-v5），一定要和原圖並排比對。重新取景時改用遮罩只框影子所在的沙地。
- **適合／不適合**：適合原地改（顏色、材質、表情、換道具），也適合同類物件很多、要指定改哪一個的情況。框選解決的是「改哪裡」，不解決「模型畫不好」：手指數這類弱點改用藏手的姿勢（第 1 節）；搬位置、改構圖照第 6 節重新生成。

## 9. 影片物品憑空出現、節奏和轉場怪（2026-12-09，W06 Story 草稿 v1、v2）
- **症狀**：
  - v1 用 `--start-image`／`--end-image` 鎖起訖幀：使用者覺得節奏和轉場都怪。模型為了準時湊到結尾幀，中段突然甩鏡、帽子憑空出現在沙上、鏡頭急拉。
  - v2 改成兩張 `--image` 參考圖（開頭＋結尾）：兩張構圖差很多時（k4 近景 → k5 遠景），模型在中段**硬切**到第二張，不是拉遠（clip3-v2 在 3.54 秒切）。
- **原因**：每多一張關鍵幀，模型就多一個「要湊到」的畫面；兩張之間物品狀態或構圖不同（帽子在頭上／在沙上、近景／遠景），它就用跳的、變的補過去。
- **修法（使用者定）**：
  - **每支影片只放一張參考圖**，選該出現的東西都在場的那一張；之後的動作、運鏡、結尾全用 prompt 逐秒寫（0–1.5s 做什麼…），加「One continuous shot, no cuts, ease-in/ease-out」。
  - **相連的格子不合併成一支影片**，每格各自生成，剪輯時再接（W06 第 2、3 格拆開）。
- **檢查**：生成後找硬切：`ffmpeg -i x.mp4 -vf "select='gt(scene,0.2)',metadata=print" -an -f null -`，有 scene 分數的格子就去看；再逐格看有沒有東西突然出現或消失。
- **對照圖**：`works/W06-海鷗/story/shots/contact/clip3-draft-v2.jpg`（每秒一格：第 7→8 格硬切到遠景，不是拉遠）、`works/W06-海鷗/story/shots/contact/clip2-v5-4.jpg`（✅ 帽子掉到沙上後一直留在原地；逐格看物品有沒有突然出現或消失）。

## 10. 影片裡女主角的眼睛變卡通大眼（2026-12-09，W06 Story clip3-draft-v4）
- **症狀**：只放一張場景關鍵幀時，女主角的眼睛在動起來後變成有眼白、高光的卡通大眼，還多了粗眉毛（設計稿是小小的暖深棕點、沒有眼白）。使用者指出「女生人物眼睛都不對」。
- **原因**：關鍵幀裡她在笑、眼睛瞇成線，模型要「張開眼睛」時沒有依據，就照一般卡通畫。
- **修法**：每支影片都加上出場角色的設計稿（`ref/characters/girl-sheet.jpg` 等）當參考圖，prompt 寫「其他參考圖是設計稿，只取角色長相、不取姿勢和灰底」，眼睛照第 7 節寫成「tiny soft warm dark-brown (cocoa) dots, no whites, no shine, no big cartoon eyes」。要嚇到才有眼白時，寫明「只有那一刻出現細細一圈白」。
- **檢查**：生成後裁臉放大，看前、中、後三格的眼睛。
- **補充：設計稿上的配件會跑進畫面（clip3-draft-v5）**：加了 `girl-sheet.jpg` 後眼睛對了，但這一鏡帽子應該在沙上，她頭上卻憑空戴回貝雷帽（設計稿每個角度都戴帽）。修法：做一張拿掉配件的設計稿（`ref/characters/girl-sheet-nobaret.jpg`，nano_banana_3 改圖），這一鏡不戴帽就用它，prompt 再寫「she is NOT wearing her beret, her head stays bare」。預防：附設計稿前，先對照這一鏡的道具狀態（帽子、包包、相機在不在身上），不在身上的就換不含那件的設計稿。
- **對照圖**：`works/W06-海鷗/story/shots/contact/eye-compare.jpg`（左起：設計稿的小點眼 ✅、關鍵幀的瞇眼笑、影片裡多了眼白和高光 ❌）、`works/W06-海鷗/story/shots/contact/clip3-v4-eyes.jpg`（clip3-draft-v4 動起來後變卡通大眼 ❌）、`works/W06-海鷗/story/shots/contact/clip3-v5-4.jpg`（加了設計稿眼睛對了，但帽子憑空戴回頭上 ❌）。

## 11. 影片裡的表演不自然（2026-12-09，W06 Story clip2-draft-v4～v6）
使用者逐版指出的問題，下次寫影片 prompt 時一次寫進去：
- **表情起點錯**（v5）：參考圖是受驚那一刻，模型從頭到尾都是苦瓜臉。修法：prompt 寫出「事情發生前」的表情（先微笑、眼睛放鬆），寫明「Only when … does her face change」。
- **眉毛倒彎、變粗**（v6、v7、edit1～2）：笑的時候眉毛是**兩端向下彎的細弧（∩）**，寫「faint thin brows are gentle arches with BOTH ENDS curving DOWN」。受驚時**不要**要求眉毛變成 U（使用者：「眉毛照之前影片的即可，不要真的 U」）；寫了 U 或強調形狀，模型會把眉毛畫成**又粗又大的黑弧**，使用者說「很粗、形狀很不自然」。寫「brows stay the same very thin, short, faint lines as at the start, only lift slightly; must NOT grow thicker, darker, longer or bigger」，眉毛大小粗細從頭到尾一致。
- **眼白的時機**（v7、edit1～3）：女主角平常是實心可可色小點、沒有眼白；**被嚇到之後才有眼白**（使用者 2026-12-09 定）。prompt 只寫「受驚時有眼白」，模型會整段都畫眼白；寫「全程沒有眼白」又把受驚的眼白也拿掉。要**按秒數分開寫**：「0–1.1s 實心小點、沒有眼白；1.2s 起受驚、睜大有眼白」。
- **動作好、只有臉不對時**：不要整段重跑（動作會變），用 `seedance_2_5 --mode video_edit --video <草稿.mp4> --image <設計稿>`（草稿 18 點），prompt 寫「只改眼睛和眉毛，其他動作、時間、鏡頭都不變」。
- **掉下去的東西消失**（v6）：薯條從筒裡掉出來、落地後就不見了。修法：寫明「fall and land on the sand and STAY there, clearly visible until the end」，並列出所有落地的東西（薯條、帽子）都要留在沙上。
- **後半定格**（v4～v6）：動作在 2 秒左右做完，剩下的秒數幾乎靜止，像定格畫面。修法：把每一秒都排上動作（站穩、回頭看、摸頭、低頭看帽子），寫「never frozen, something is always moving until the last frame」，鏡頭也寫「keeps gently drifting, never locked still」。或縮短生成長度。
- **動作不自然／撞臉**（v6）：海鷗搶食時腳擦過她的臉。寫「without touching her face」；動作用「natural and lively puppet acting」，並寫出身體的反應順序（往後仰 → 晃一下 → 站穩）。
- **表情卡住**（v7）：嚇到後嘴巴一直嘟成「o」到最後，很不自然。驚嚇的表情只維持一下（約 0.5～1 秒），之後要寫出表情怎麼收：嘴巴閉上 → 轉成下一個情緒（例如低頭看帽子時忍不住笑）。
- **一次修好幾處臉部細節，不要用 video_edit**（edit1～4）：每次改眼睛都會連帶把眼睛放大、眉毛變粗或倒彎。臉的問題多的話，把整條表情時間軸寫進 prompt 重新生成。
- **檢查**：生成後看頭、中、尾 6 格：表情、眉毛方向、嘴型有沒有卡住、掉落物有沒有留著、最後 2 秒有沒有在動。
- **對照圖**：`works/W06-海鷗/story/shots/contact/clip2-edit4-faces.jpg`（video_edit 改臉：眼睛變成大棕點、眉毛倒彎、嘴巴一直嘟著 ❌）、`works/W06-海鷗/story/shots/contact/clip2-v9-faces.jpg`（定稿：先微笑 → 嚇到一瞬間才有眼白 → 收成笑 ✅）。

## 12. 平行送單撞到上限、聲音被安全過濾（2026-12-09，W06 Story 角色聲音）
- **症狀**：7 個聲音各 `--batch_size 2` 同時送出，3 個回 `rate_limit_reached`（沒生成、沒扣點）；`girl-gasp` 回 `status: nsfw`、沒有檔案。腳本只看下載結果，一開始沒發現。
- **原因**：plus 方案同時最多 6 個工作，batch 2 算 2 個；「7 歲小女孩倒抽一口氣」被安全過濾誤判。
- **修法**：分批送（每批不超過 6 個工作）；提示改成「puppet character, light high child-like voice」，不寫年齡。送完逐一檢查 JSON 的 `status`，`completed` 才算數。規則見 `HIGGSFIELD.md` 第 3 節第 6、7 點。
- **另外**：`seed_audio_1_5 --batch_size 2` 實際只回 1 個檔，不要以為有 2 版可挑。

## 13. 定稿後才發現腳不是麻花繩（2026-12-09，W06 Story 片段 1、4）
- **症狀**：片段 1 男生蹲著露出肉色小腿；片段 4 兩人的腳是深色光腳或像長褲。使用者和我都在全部做完後才發現。
- **原因**：這兩段在「一定要附設計稿」規則之前生成，只附場景圖；而且片段 1 的場景圖 `k0-open-v1` **本身就畫成肉色小腿**，影片照著演。
- **救不回來的做法**：`video_edit` 只附設計稿、prompt 寫「只改腳」→ 動作完全保留，但腳一點都沒變（36 點白花）。**場景圖本身錯的，video_edit 改不掉。**
- **修法**：先用 `nano_banana_3`＋`HF_BOX` 把場景圖的腳改成麻花繩，再「場景圖＋設計稿」重新生成；prompt 寫「Both children's legs, between the shorts or dress hem and the boots, are thin twisted braided brown cord ... never bare skin and never trousers or tights」。
- **預防**：送影片前，關鍵幀要放大檢查**腳、手指、眼睛**三樣；看草稿 6 格時也要放大看腳（角色小、蹲著、坐著時最容易漏）。
- **對照圖**：`works/W06-海鷗/keyframes/k0-legs-compare.jpg`（左：肉色小腿 ❌；右：麻花繩 ✅）。

## 14. sonilo_music 不照 prompt 指定結尾秒數（2026-12-09，W06 Story 背景音樂）
- **症狀**：三次生成（15、16、16 秒，prompt 都寫「和弦在約 15 秒」）都在 11～13 秒就收尾，後面是餘音，片尾幾秒沒音樂。
- **修法**：不必一直重生。量每 0.5 秒的音量找出收尾點，混音時把音樂**延後進場**（W06 晚 2 秒，在她伸手托太陽時進來），讓餘音剛好收在片尾；不加淡出。

