# Đưa trang Noel lên mạng và gửi quà (GitHub Pages, miễn phí)

Cách làm: **chỉnh sửa trên máy → bấm Gửi để tạo link + mã QR → đẩy cả thư mục lên GitHub**.
Không cần token, không cần đăng nhập GitHub trong trang.

## 1. Lần đầu: tạo kho và bật trang

1. Vào <https://github.com> → đăng ký / đăng nhập.
2. **+** → **New repository** → tên `noel` → chọn **Public** → **Create repository**.
   (GitHub Pages miễn phí chỉ chạy với kho công khai. Nội dung quà được mã hoá nên người lạ xem kho cũng không đọc được.)
3. Đẩy thư mục `E:\Noel` lên kho (kéo thả trên web: **Add file → Upload files**, hoặc dùng `git push`). Cần có:
   `index.html`, `.nojekyll`, thư mục `fonts`, thư mục `lib` (thư mục `assets` không cần).
4. **Settings → Pages** → Source: **Deploy from a branch** → Branch **main**, thư mục **/(root)** → **Save**.
5. Sau 1–2 phút bạn có địa chỉ trang, dạng `https://<tên-tài-khoản>.github.io/noel/`.

## 2. Mỗi lần muốn gửi quà

1. Mở `E:\Noel\index.html` bằng **Chrome hoặc Edge**, chỉnh sửa (ảnh, thư, chữ…) như bình thường.
2. Bấm 🎁:
   - Lần đầu: dán **địa chỉ trang** (`https://datlavanit06.github.io/noel/`) → **Lưu**.
   - Bấm **Tạo link & mã QR** → chọn thư mục **Noel** (thư mục có `index.html`) → bấm **Edit files** khi Chrome hỏi. Trang ghi quà (đã mã hoá) vào `gifts/…`.
   - Trình duyệt không cho ghi thư mục (Firefox, Safari) sẽ tải về file **ZIP** — giải nén vào thư mục Noel, cạnh `index.html`.
3. Hiện **link + mã QR**: bấm **Sao chép** (hộp tự đóng) hoặc **⬇ Tải mã QR**.
4. **Bấm đúp file `day-len-github.bat`** trong thư mục Noel. Cửa sổ đen hiện vài giây, đưa quà lên GitHub rồi báo **XONG**.
5. **Đợi khoảng 1 phút** rồi gửi link / QR cho người nhận. Ai mở sớm hơn sẽ thấy "Món quà đang được gói" và trang tự mở khi xong.

> `day-len-github.bat` đưa lên **mọi thay đổi** trong thư mục Noel (quà mới, và cả `index.html` nếu bạn có sửa). Nó dùng đăng nhập GitHub đã có sẵn trên máy, không cần token.

## Lưu ý

- **Người xem không cần tài khoản gì.** Họ bấm link hoặc quét QR, chỉ xem được, không có nút chỉnh sửa.
- Mỗi link là một **bản chụp** tại lúc bấm gửi. Sửa tiếp không làm thay đổi quà đã gửi; muốn cập nhật thì tạo link mới.
- Ảnh, thư, cài đặt bạn thêm nằm trong **trình duyệt của máy bạn**. Chỉnh sửa ở máy hay trình duyệt khác sẽ thấy bản trống riêng.
- Link phải còn **nguyên phần sau dấu `#`** (chứa chìa khoá giải mã). Mã QR không bị lỗi này.
- Thu hồi một quà: xoá thư mục `gifts/<mã>` (mã là phần sau `?g=` trong link) khỏi kho rồi đẩy lại.
- Mỗi quà 50 ảnh nặng khoảng 10 MB; kho GitHub nên giữ dưới khoảng 1 GB.
