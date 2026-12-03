[Day 1]
## 1. Lệnh `chmod +x` (Cấp phép cho file được chạy)
Trên Linux, một file mới tạo ra mặc định chỉ giống như một **tờ giấy nháp** (chỉ dùng để đọc hoặc viết chữ lên), hệ điều hành không coi nó là một phần mềm. Lệnh `chmod +x` (change mode + execute) giống như việc bạn đóng dấu **"Cho phép khởi chạy"** lên file đó, biến một file văn bản bình thường thành một chương trình có thể thực thi được.

## 2. File `/proc/loadavg` (Bảng đồng hồ đo sức khỏe CPU)
Thư mục `/proc` không chứa các file thật nằm trên ổ cứng, mà là các **file ảo nằm trên RAM** do nhân Linux (Kernel) tạo ra để báo cáo trạng thái phần cứng theo thời gian thực. Mở `/proc/loadavg` giống như nhìn vào bảng đồng hồ đo mức độ quá tải của CPU: 3 con số đầu tiên cho biết trung bình trong 1 phút, 5 phút và 15 phút vừa qua, có bao nhiêu công việc đang phải xếp hàng chờ CPU xử lý.

## 3. File `.gitignore` và quy tắc `*.log` (Lọc rác trước khi lưu code)
GitHub dùng để lưu trữ "bản thiết kế" (mã nguồn), không dùng để lưu "mùn cưa" sinh ra trong lúc chạy thử. File `system.log` cứ 5 giây lại tự động ghi thêm dữ liệu mới trên máy của bạn; nếu đẩy lên GitHub sẽ làm lịch sử code bị nhiễu loạn. Ghi `*.log` vào `.gitignore` là cách dặn Git tự động bỏ qua toàn bộ các file có đuôi `.log` mỗi khi đóng gói code.
EOF
---
## date

## Customizing the `date` Command

```bash
date "+Date: %d/%m/%Y - Time: %H:%M:%S"
```

`date` is the command to check what date and time it is. Here, I use string formatting to personalize the output of the `date` command:

* **`+` sign:** Tells the computer right at the start that we want to customize the output with our own style.
* **Format specifiers (`%`):** We put letters like `d`, `m`, `Y`, etc. right behind `%` to automatically get the current date and time:
  * `%d`: Day
  * `%m`: Month
  * `%Y`: Year
  * `%H`: Hour
  * `%M`: Minute
  * `%S`: Second
* **Static text:** The regular text inside `" "` (like `Date:` and `- Time:`) stays static and does not change whenever we run the `date` command.
