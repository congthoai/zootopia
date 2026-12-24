# Zootopia Sub Trainer — Quy chuẩn Format & Quy trình Tạo Bài Học (Mức A2)

Tài liệu này lưu lại toàn bộ quy chuẩn đã thống nhất để áp dụng đồng nhất cho các phần tiếp theo (`part_02` → `part_28`) hoặc bất kỳ bộ phim nào sau này.

---

## 1. Chuẩn bị dữ liệu từng phần
- Nguồn: file sub sạch trong `parts/part_XX.txt` (mỗi phần ~3–4 phút phim).
- **Gộp câu hoàn chỉnh:** Ghép các dòng sub bị ngắt giữa chừng thành câu nói hoàn chỉnh tự nhiên, giữ nguyên:
  - Tên nhân vật (`speaker`) + giới tính (`F` / `M`) để chọn đúng giọng đọc.
  - Mốc thời gian bắt đầu (`time`, định dạng `HH:MM:SS`).
- **Dịch tiếng Việt (`vi`):** Tự nhiên, sát ngữ cảnh phim, không dịch word-by-word cứng nhắc.
- **Phong cách giọng điệu & lời giảng (Gần gũi bạn bè):**
  - Kết hợp kiểu nói chuyện đời thường, vui vẻ, cười nói tự nhiên như hai đứa bạn thân xưng **"mày – tao"** (hoặc ngữ điệu thân mật đúng tình huống) để nghe cho gần gũi, có tinh thần học tập, không bị khô khan kiểu sách giáo khoa.
  - Ví dụ lời giải thích/ghi chú: *"Cụm này tụi bản xứ hay đọc lướt lắm nè..."*, *"Chỗ này Judy đang cà khịa lại thằng Gideon nè..."*.
- **Ghi chú (`note`):** Ngắn gọn (1 câu) về ngữ cảnh, cách nói tự nhiên, hoặc chơi chữ nếu có.

---

## 2. Quy chuẩn Giọng đọc & Tốc độ (`edge-tts`)
> **Quy tắc vàng:** KHÔNG trộn tiếng Anh và tiếng Việt trong cùng 1 lần gọi TTS. Tách riêng từng clip để đảm bảo phát âm chuẩn IPA Anh-Mỹ 100%.

- **Giọng tiếng Anh nữ:** `en-US-AvaNeural` (`pitch="+5Hz"` — tươi tắn, biểu cảm tự nhiên)
- **Giọng tiếng Anh nam:** `en-US-AndrewNeural` (`pitch="+5Hz"` — thân thiện, có lực, tự nhiên)
- **Giọng tiếng Việt (ấm, nhẹ nhàng, vui tươi):** `en-US-EmmaMultilingualNeural` (`rate="+2%"`, `pitch="+4Hz"`)
- **Phong cách đọc tiếng Anh:** Đọc theo ngữ điệu giao tiếp đời thường, gần gũi, hào hứng và vui tươi (ưu tiên nối âm, rút gọn tự nhiên như người bản xứ nói chuyện hàng ngày với bạn bè) để nghe vừa chuẩn vừa có tinh thần học.

**Các mức tốc độ cho mỗi câu tiếng Anh:**
- `slow30`: `rate="-30%"` (siêu chậm, nghe rõ từng âm tiết)
- `slow` (`slow15`): `rate="-15%"` (chậm vừa, bắt nhịp câu)
- `norm`: `rate="+0%"` (tốc độ tự nhiên)
- Từ vựng lẻ & cụm ngắt câu (`vocab`, `chunks`): `rate="-5%"` (chậm nhẹ cho rõ âm cuối)

---

## 3. Quy chuẩn Từ vựng (`vocab`) & Ngắt cụm (`chunks`)
1. **Từ vựng (`vocab`) — ưu tiên học trước:**
   - Chọn từ/cụm ngắn ở mức **A2** đáng nhớ trong câu (tránh từ quá cơ bản đã biết).
   - Kèm **IPA Anh-Mỹ chuẩn** (ví dụ: `/ˈtretʃ.ər.i/`), nghĩa ngắn gọn (`viShort`), và câu giải thích nói (`vi`, ví dụ: `"là sự phản bội"`).
2. **Ngắt cụm & Nối âm (`chunks`) — ghép sau khi biết từ lẻ:**
   - Áp dụng cho câu dài hoặc câu có cụm hay đi cùng nhau.
   - **Quy tắc ngắt:** Ưu tiên giữ nguyên các cụm phổ biến hay đi liền nhau (*Thousands of years ago*, *were scared of*, *divided in two*, *biological urge*...).
   - Kèm **ghi chú nối âm / đọc lướt kiểu bản xứ** (ví dụ: `ruled‿our (/ruːl.daʊr/)`, `scared‿of (/skerd.əv/)`, `Cut‿it‿out (/kʌ.tɪ.taʊt/)`, `gonna = going to`).

---

## 4. Nhịp học chuẩn (Chế độ "Học chi tiết")
Áp dụng đồng nhất trong cả `player.html` lẫn file MP3 gộp `part_XX_full.mp3`:

1. **Bước 1 — Nghe chậm làm quen:** `slow30` (-30%) → `slow15` (-15%)
2. **Bước 2 — Nghĩa cả câu:** Giọng Việt (`Emma -5%`)
3. **Bước 3 — Từ vựng đơn/lẻ (trước khi ngắt cụm):**
   - Với mỗi từ: `[Anh chuẩn IPA (-5%) → Nghĩa Việt → Nhắc lại Anh chuẩn (-5%)]`
4. **Bước 4 — Ngắt cụm tự nhiên & nối âm:**
   - Với mỗi cụm: `[Cụm Anh (-5%) → Nghĩa cụm Việt → Nhắc lại cụm Anh (-5%)]`
5. **Bước 5 — Đọc lại tăng tốc dần để thuộc:**
   - `slow30` (-30%) → `slow15` (-15%) → `norm` (+0%) **×3 lần**

**Các chế độ phụ trên `player.html`:**
- **Ôn nhanh:** `-30% → -15% → Việt → norm ×2`
- **Luyện tai thuần:** `norm ×3` (ẩn nghĩa Việt nếu muốn)

---

## 5. Đầu ra bắt buộc cho mỗi phần (`part_XX`)
Mỗi khi hoàn thành một phần, xuất đủ **4 thành phần**:
1. **Audio tách clip:** `audio/clips/pXX/*.mp3` (`_slow30`, `_slow`, `_norm`, `_vi`, `_v*_en/vi`, `_c*_en/vi`)
2. **Dữ liệu trình phát:** `lessons/part_XX.js` (nạp vào `player.html` qua thẻ `<script>`)
3. **Script đầy đủ:** `lessons/part_XX_script.md` (song ngữ + ghi chú + từ vựng IPA + ngắt cụm & nối âm)
4. **Audio gộp cho điện thoại:** `audio/part_XX_full.mp3` (ghép đúng trình tự 5 bước ở mục 4 để nghe khi đi đường)
5. **Audio ôn nhanh cho điện thoại:** `audio/part_XX_review.mp3` (ghép gọn: `-30% → -15% → Việt → norm ×2`, dung lượng nhẹ ~3–8 MB để ôn lại nhanh)

---

## 6. Giao diện Trình phát (`player.html`) & Mini PiP
- Chạy qua `start_player.bat` (`http://127.0.0.1:8765/player.html`) để bật **Document Picture-in-Picture (`P`)** luôn nổi trên cùng mọi ứng dụng.
- **Mini PiP (`340×105`):**
  - Chỉ hiển thị câu tiếng Anh + **IPA siêu nhỏ (`9px`)** nằm trên từng từ khóa (`<ruby>`).
  - Highlight vàng khi đang giải thích từ lẻ, highlight xanh dương khi đang đọc cụm ngắt câu.
  - **Mặc định ẩn thanh nút** — click vào khung PiP để hiện/ẩn thanh điều khiển mini (`⏮ ▶/⏸ 🔁 ⏭` + số câu).
- Phím tắt trên trình phát chính: `Space` (Phát/Dừng), `←`/`→` (Chuyển câu), `R` (Nghe lại câu), `V` (Ẩn/Hiện nghĩa Việt), `P` (Mở/Đóng Mini PiP).

---

## 7. Quy tắc Git
- **KHÔNG BAO GIỜ tự ý `git push`** lên remote. Chỉ tạo/sửa file và `git commit` ở local để người dùng tự kiểm tra rồi tự push.
