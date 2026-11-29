# BÁO CÁO ĐỒ ÁN MÔN HỌC: PHÁT TRIỂN ỨNG DỤNG DI ĐỘNG

---

## PHẦN ĐẦU BÁO CÁO

### 1. TRANG BÌA

**TRƯỜNG ĐẠI HỌC THỦY LỢI**  
**KHOA CÔNG NGHỆ THÔNG TIN**  

---

**BÁO CÁO BÀI TẬP LỚN**  
**MÔN HỌC: PHÁT TRIỂN ỨNG DỤNG DI ĐỘNG**

**ĐỀ TÀI:**  
**XÂY DỰNG ỨNG DỤNG DI ĐỘNG HỖ TRỢ TỔ CHỨC HOẠT ĐỘNG HỌC TẬP CỘNG TÁC GIỮA SINH VIÊN, TÍCH HỢP AI TRONG TẠO NỘI DUNG ÔN TẬP (TLU PEERLEARN)**

- **Giảng viên hướng dẫn:** ThS. Đỗ Oanh Cường
- **Lớp học phần:** 65KTPM
- **Nhóm thực hiện:** Nhóm 13

| STT | Họ và Tên | Mã Sinh Viên | Vai Trò | Nhiệm Vụ Đảm Nhiệm |
| :-: | :--- | :--- | :--- | :--- |
| 1 | Phùng Minh Anh | 2351170574 | Trưởng nhóm | Quản lý dự án, Module Tài khoản, Admin |
| 2 | Phạm Văn Phước | 2251172456 | Thành viên | Module Matching Mentor, Mentee |
| 3 | Ngô Tuấn Anh | 2351170570 | Thành viên | Module tải tài liệu và tạo quiz bằng AI |
| 4 | Nguyễn Đình Tuấn Sơn | 2351170616 | Thành viên | Module dashboard, thống kê |

*Hà Nội, tháng 11 năm 2026*

---

### 2. LỜI CẢM ƠN

Lời đầu tiên, Nhóm 13 chúng em xin gửi lời cảm ơn chân thành và sâu sắc nhất tới **ThS. Đỗ Oanh Cường** – giảng viên môn Phát triển ứng dụng di động, Khoa Công nghệ Thông tin, Trường Đại học Thủy Lợi. Trong suốt quá trình học tập và thực hiện đồ án, thầy đã tận tình giảng dạy, truyền đạt những kiến thức nền tảng vững chắc về Flutter/Dart cũng như định hướng tư duy thiết kế hệ thống di động thực tiễn.

Nhóm cũng xin cảm ơn các bạn sinh viên lớp 65KTPM đã đóng góp ý kiến, tham gia trải nghiệm và kiểm thử ứng dụng **TLU PeerLearn** trong giai đoạn hoàn thiện. Dù đã nỗ lực hết mình, sản phẩm và báo cáo khó tránh khỏi những thiếu sót nhất định. Nhóm rất mong nhận được những nhận xét, góp ý quý báu từ thầy để có thể tiếp tục hoàn thiện ứng dụng tốt hơn trong tương lai.

---

### 3. NHẬN XÉT CỦA GIẢNG VIÊN

> ........................................................................................................................................  
> ........................................................................................................................................  
> ........................................................................................................................................  
> ........................................................................................................................................  
>  
> **Điểm đánh giá:** ..........................  
> **Giảng viên hướng dẫn** *(Ký và ghi rõ họ tên)*  

---

### 4. MỤC LỤC

- **PHẦN ĐẦU BÁO CÁO**
  - 1. Trang bìa
  - 2. Lời cảm ơn
  - 3. Nhận xét của giảng viên
  - 4. Mục lục
  - 5. Danh mục hình ảnh, bảng biểu
  - 6. Danh mục từ viết tắt
- **CHƯƠNG 1. GIỚI THIỆU ĐỀ TÀI**
  - 1.1. Lý do chọn đề tài
  - 1.2. Mục tiêu đề tài
  - 1.3. Đối tượng và phạm vi nghiên cứu
  - 1.4. Phương pháp thực hiện
  - 1.5. Bố cục báo cáo
- **CHƯƠNG 2. CƠ SỞ LÝ THUYẾT VÀ CÔNG NGHỆ**
  - 2.1. Tổng quan về lập trình ứng dụng di động
  - 2.2. Tổng quan về Flutter
  - 2.3. Ngôn ngữ lập trình Dart
  - 2.4. Các thành phần trong Flutter
  - 2.5. Các công nghệ và thư viện sử dụng
- **CHƯƠNG 3. PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG**
  - 3.1. Khảo sát và phân tích yêu cầu
  - 3.2. Phân tích chức năng hệ thống
  - 3.3. Biểu đồ Use Case
  - 3.4. Thiết kế quy trình xử lý
  - 3.5. Thiết kế cơ sở dữ liệu
  - 3.6. Thiết kế giao diện
- **CHƯƠNG 4. XÂY DỰNG VÀ TRIỂN KHAI ỨNG DỤNG VỚI FLUTTER**
  - 4.1. Môi trường phát triển
  - 4.2. Cấu trúc source code
  - 4.3. Xây dựng giao diện
  - 4.4. Xây dựng chức năng
  - 4.5. Tích hợp cơ sở dữ liệu và API
  - 4.6. Xử lý các vấn đề kỹ thuật
- **CHƯƠNG 5. KIỂM THỬ VÀ ĐÁNH GIÁ ỨNG DỤNG**
  - 5.1. Mục tiêu kiểm thử
  - 5.2. Các phương pháp kiểm thử
  - 5.3. Kịch bản kiểm thử
  - 5.4. Kết quả kiểm thử
  - 5.5. Đánh giá ứng dụng
- **CHƯƠNG 6. KẾT LUẬN VÀ HƯỚNG PHÁT TRIỂN**
  - 6.1. Kết quả đạt được
  - 6.2. Hạn chế
  - 6.3. Hướng phát triển
- **PHẦN CUỐI BÁO CÁO**
  - Tài liệu tham khảo
  - Phụ lục

---

### 5. DANH MỤC HÌNH ẢNH, BẢNG BIỂU

**Danh mục bảng biểu:**
- Bảng 1.1: Mục tiêu cụ thể của đề tài TLU PeerLearn
- Bảng 2.1: Các thư viện chính sử dụng trong `pubspec.yaml`
- Bảng 3.1: Danh sách các module chức năng thực tế của hệ thống
- Bảng 3.2: Đặc tả các Use Case quan trọng
- Bảng 3.3: Mô tả các thực thể/bảng dữ liệu chính trên Supabase
- Bảng 4.1: Danh sách các tuyến điều hướng (`go_router`) trong ứng dụng
- Bảng 5.1: Kịch bản kiểm thử chức năng (Test Cases)
- Bảng 5.2: Tổng hợp kết quả kiểm thử

**Danh mục sơ đồ / hình ảnh:**
- Hình 3.1: Biểu đồ Use Case tổng quát hệ thống TLU PeerLearn
- Hình 3.2: Activity Diagram luồng tạo Flashcard/Quiz bằng AI
- Hình 3.3: Sequence Diagram luồng kết nối Mentor – Mentee và tạo Phòng học
- Hình 3.4: Sơ đồ ERD cơ sở dữ liệu Supabase
- Hình 3.5: Sơ đồ điều hướng màn hình ứng dụng
- Hình 4.1 – 4.6: Ảnh chụp giao diện các màn hình chính của ứng dụng *(chèn khi xuất bản PDF/Word)*

---

### 6. DANH MỤC TỪ VIẾT TẮT

| Từ viết tắt | Tiếng Anh | Ý nghĩa tiếng Việt |
| :--- | :--- | :--- |
| **AI** | Artificial Intelligence | Trí tuệ nhân tạo |
| **API** | Application Programming Interface | Giao diện lập trình ứng dụng |
| **BaaS** | Backend as a Service | Dịch vụ nền tảng phụ trợ (Supabase) |
| **CRUD** | Create, Read, Update, Delete | Thêm, Đọc, Sửa, Xóa dữ liệu |
| **ERD** | Entity Relationship Diagram | Sơ đồ thực thể liên kết |
| **JWT** | JSON Web Token | Chuỗi mã hóa xác thực người dùng |
| **LLM** | Large Language Model | Mô hình ngôn ngữ lớn |
| **OOP** | Object-Oriented Programming | Lập trình hướng đối tượng |
| **RLS** | Row Level Security | Bảo mật cấp độ dòng trong PostgreSQL |
| **SDK** | Software Development Kit | Bộ công cụ phát triển phần mềm |
| **UI / UX** | User Interface / User Experience | Giao diện / Trải nghiệm người dùng |

---

## CHƯƠNG 1. GIỚI THIỆU ĐỀ TÀI

### 1.1. Lý do chọn đề tài
Trong môi trường đại học, đặc biệt đối với sinh viên khối ngành kỹ thuật và công nghệ thông tin tại Trường Đại học Thủy Lợi (TLU), khối lượng kiến thức chuyên ngành lớn và đòi hỏi khả năng tự học cao. Chương trình *"TLU Đồng hành học tập – Sinh viên hỗ trợ sinh viên"* được triển khai nhằm kết nối những sinh viên có học lực tốt (Mentor) với những sinh viên cần hỗ trợ (Mentee).

Tuy nhiên, quá trình tổ chức thực tế vẫn gặp nhiều bất cập:
- Việc ghép cặp Mentor – Mentee chủ yếu thực hiện thủ công qua biểu mẫu hoặc nhóm chat rời rạc, khó đối chiếu lịch rảnh và học phần phù hợp.
- Tài liệu ôn tập phân tán trên nhiều nền tảng, thiếu không gian lưu trữ tập trung theo từng nhóm học.
- Việc tạo bộ câu hỏi trắc nghiệm (Quiz) hay thẻ ghi nhớ (Flashcard) từ giáo trình tốn nhiều thời gian của Mentor.
- Công tác điểm danh, lưu trữ minh chứng buổi học và thống kê tiến độ cho cán bộ quản lý (Admin) còn thủ công, khó hậu kiểm.

Xuất phát từ nhu cầu thực tiễn đó, nhóm 13 lựa chọn đề tài **"Xây dựng ứng dụng di động hỗ trợ tổ chức hoạt động học tập cộng tác giữa sinh viên, tích hợp AI trong tạo nội dung ôn tập (TLU PeerLearn)"**.

### 1.2. Mục tiêu đề tài

#### Mục tiêu tổng quát
Xây dựng ứng dụng di động đa nền tảng (**Android / iOS**) bằng Flutter kết hợp Supabase và AI (LLM API) nhằm số hóa toàn diện quy trình kết nối Mentor – Mentee, quản lý phòng học tập cộng tác, tự động hóa việc tạo học liệu ôn tập (Flashcard, Quiz) từ tài liệu và hỗ trợ giám sát minh chứng hoạt động.

#### Các mục tiêu cụ thể

| Mã | Mục tiêu cụ thể |
| :--- | :--- |
| **OBJ-01** | Xây dựng hệ thống xác thực tài khoản và phân quyền (Sinh viên, Admin); cho phép một sinh viên linh hoạt đăng ký vai trò Mentor hoặc Mentee theo từng học phần. |
| **OBJ-02** | Cài đặt thuật toán gợi ý kết nối Mentor – Mentee dựa trên học phần, lịch rảnh và nhu cầu học tập. |
| **OBJ-03** | Xây dựng không gian Phòng học tập (Study Room) thống nhất: tạo phòng, gửi/nhận lời mời kết nối, quản lý thành viên. |
| **OBJ-04** | Xây dựng kho tài liệu chung trong phòng học, hỗ trợ tải lên và trích xuất văn bản từ tài liệu. |
| **OBJ-05** | Tích hợp AI (LLM API) sinh Flashcard và Quiz từ tài liệu được chọn, kèm cơ chế kiểm duyệt trước khi phát hành. |
| **OBJ-06** | Xây dựng chức năng học Flashcard, làm bài Quiz, chấm điểm tự động và thống kê kết quả học tập. |
| **OBJ-07** | Quản lý lịch học, buổi hỗ trợ, điểm danh, xác nhận tham gia của Mentee và lưu trữ minh chứng của Mentor. |
| **OBJ-08** | Cung cấp giao diện Admin tối giản trên di động để theo dõi số liệu tổng quan và hậu kiểm nhật ký buổi học. |

#### Kết quả mong muốn
Hoàn thiện ứng dụng `tlu_peerlearn` chạy ổn định trên thiết bị di động/trình giả lập, đáp ứng đầy đủ 8 module nghiệp vụ cốt lõi và có thể demo trực tiếp các luồng từ đăng ký, matching, tạo quiz AI đến thống kê và hậu kiểm.

### 1.3. Đối tượng và phạm vi nghiên cứu
- **Đối tượng sử dụng:**
  - **Sinh viên (Student):** Có thể đóng vai trò *Mentor* (người hướng dẫn) ở học phần này và *Mentee* (người học) ở học phần khác.
  - **Quản trị viên (Admin):** Cán bộ phụ trách chương trình theo dõi số liệu và kiểm tra minh chứng buổi học.
- **Phạm vi chức năng:**
  - Bao gồm 8 module đã triển khai: `auth_profile`, `room_matching`, `documents`, `ai_generator`, `practice_stats`, `sessions`, `notifications`, `admin`.
  - AI chỉ tập trung duy nhất vào việc chuyển hóa tài liệu học tập thành Flashcard và Quiz; không sử dụng AI để chatbot tự do hay ghép nhóm áp đặt.
- **Phạm vi nền tảng:** Ứng dụng di động đa nền tảng Android và iOS phát triển trên Flutter SDK.

### 1.4. Phương pháp thực hiện
1. **Tìm hiểu yêu cầu:** Khảo sát quy trình hoạt động thực tế của mô hình Mentor – Mentee tại trường đại học, xác định bài toán và các vai trò người dùng.
2. **Phân tích và thiết kế hệ thống:** Thiết kế kiến trúc Feature-first, vẽ Use Case, Activity/Sequence Diagram, thiết kế cơ sở dữ liệu quan hệ trên Supabase (PostgreSQL) và luồng điều hướng màn hình.
3. **Xây dựng ứng dụng bằng Flutter:** Cài đặt giao diện Material Design, quản lý trạng thái bằng `flutter_riverpod`, điều hướng với `go_router`, tích hợp Supabase và AI Edge Function.
4. **Kiểm thử và đánh giá:** Thực hiện kiểm thử chức năng, giao diện, dữ liệu đầu vào và chạy thử nghiệm trên trình giả lập/thiết bị thực tế.

### 1.5. Bố cục báo cáo
Báo cáo được chia thành 6 chương chính:
- **Chương 1:** Giới thiệu đề tài, lý do chọn, mục tiêu, phạm vi và phương pháp thực hiện.
- **Chương 2:** Trình bày cơ sở lý thuyết về lập trình di động, Flutter, Dart và các công nghệ sử dụng thực tế.
- **Chương 3:** Phân tích yêu cầu, thiết kế chức năng, Use Case, quy trình xử lý, cơ sở dữ liệu và giao diện.
- **Chương 4:** Chi tiết quá trình xây dựng và triển khai mã nguồn ứng dụng với Flutter và Supabase.
- **Chương 5:** Trình bày phương pháp, kịch bản, kết quả kiểm thử và đánh giá ứng dụng.
- **Chương 6:** Tổng kết kết quả đạt được, hạn chế và hướng phát triển tiếp theo.

---

## CHƯƠNG 2. CƠ SỞ LÝ THUYẾT VÀ CÔNG NGHỆ

### 2.1. Tổng quan về lập trình ứng dụng di động
Ứng dụng di động (Mobile Application) là phần mềm được thiết kế để chạy trên các thiết bị cầm tay như điện thoại thông minh và máy tính bảng. Hiện nay có hai hệ điều hành di động phổ biến nhất là **Android** (Google) và **iOS** (Apple).

Phát triển ứng dụng đa nền tảng (Cross-platform) cho phép lập trình viên sử dụng **một cơ sở mã nguồn duy nhất (Single Codebase)** để biên dịch và chạy trên cả Android và iOS, giúp tiết kiệm thời gian, chi phí bảo trì và đồng bộ giao diện người dùng.

### 2.2. Tổng quan về Flutter
**Flutter** là bộ công cụ phát triển giao diện người dùng (UI Toolkit) mã nguồn mở do Google phát triển, cho phép xây dựng ứng dụng biên dịch gốc (natively compiled) cho di động, web và desktop từ một codebase duy nhất.

**Đặc điểm và ưu điểm nổi bật:**
- **Hot Reload:** Cho phép xem ngay thay đổi giao diện chỉ trong vài trăm mili-giây mà không mất trạng thái ứng dụng.
- **Hiệu năng cao:** Biên dịch trực tiếp sang mã máy ARM (AOT - Ahead-of-Time) và tự vẽ giao diện thông qua engine đồ họa Skia/Impeller.
- **Kho Widget phong phú:** Mọi thành phần giao diện đều là Widget, dễ dàng tùy biến theo Material Design hoặc Cupertino.

### 2.3. Ngôn ngữ lập trình Dart
**Dart** là ngôn ngữ lập trình hướng đối tượng, tối ưu cho giao diện người dùng, được Flutter sử dụng làm ngôn ngữ chính (phiên bản SDK trong dự án: `^3.13.2`).
- **An toàn kiểu và Null Safety:** Giúp phát hiện lỗi null ngay tại thời điểm biên dịch (`String?`, `required`, `late`).
- **Lập trình hướng đối tượng (OOP):** Hỗ trợ class, kế thừa, mixin, interface, generic.
- **Lập trình bất đồng bộ (Asynchronous):** Sử dụng `Future`, `async`/`await` và `Stream` để xử lý các tác vụ mạng (gọi Supabase API, tải file, gọi AI) mà không làm treo luồng giao diện chính (UI Thread).

### 2.4. Các thành phần trong Flutter
- **Widget và Widget Tree:** Giao diện Flutter được cấu tạo từ cây các Widget lồng nhau.
- **StatelessWidget và StatefulWidget:** `StatelessWidget` dùng cho giao diện tĩnh không thay đổi trạng thái nội tại; `StatefulWidget` dùng khi cần quản lý và cập nhật trạng thái động qua `setState()`.
- **Material Design:** Hệ thống thiết kế chuẩn của Google được áp dụng xuyên suốt trong `AppTheme.lightTheme` của ứng dụng.
- **Layout:** Sử dụng linh hoạt `Row`, `Column`, `Stack`, `Container`, `ListView`, `ResponsiveContainer` để bố cục giao diện thích ứng nhiều kích thước màn hình.
- **Điều hướng (Navigation) & Quản lý trạng thái (State Management):** Dự án sử dụng `go_router` để quản lý điều hướng theo URL/route và `flutter_riverpod` (`ConsumerWidget`, `ProviderScope`, `Provider`, `FutureProvider`) để quản lý trạng thái tập trung.

### 2.5. Các công nghệ và thư viện sử dụng thực tế
Dựa trên tệp cấu hình `pubspec.yaml`, các công nghệ và thư viện thực sự được sử dụng trong **TLU PeerLearn** gồm:

| Thư viện / Công nghệ | Phiên bản | Vai trò trong dự án |
| :--- | :--- | :--- |
| `flutter_riverpod` | `^3.5.0` | Quản lý trạng thái (State Management) và Dependency Injection. |
| `go_router` | `^18.1.4` | Điều hướng màn hình, bảo vệ route theo trạng thái đăng nhập và phân quyền (`redirect`). |
| `supabase_flutter` | `^2.18.3` | Kết nối BaaS Supabase: Xác thực (Auth), Cơ sở dữ liệu PostgreSQL, Storage và Edge Functions. |
| `flutter_dotenv` | `^6.0.2` | Đọc biến môi trường (`SUPABASE_URL`, `SUPABASE_ANON_KEY`) từ tệp `.env`. |
| `file_picker` | `^13.4.1` | Chọn tệp tài liệu (PDF, DOCX) và ảnh minh chứng từ thiết bị. |
| `http` | `^1.6.0` | Gửi yêu cầu HTTP tới API / Edge Functions xử lý AI. |
| `flutter_local_notifications` | `^23.0.4` | Hiển thị thông báo cục bộ (nhắc lịch buổi học, thông báo hệ thống). |
| `cupertino_icons` | `^1.0.8` | Bộ icon phong cách iOS. |
| `flutter_lints` | `^6.0.0` | Kiểm tra chuẩn mực mã nguồn Dart/Flutter. |

---

## CHƯƠNG 3. PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG

### 3.1. Khảo sát và phân tích yêu cầu

#### Mô tả bài toán
Hệ thống **TLU PeerLearn** phục vụ mô hình học tập cộng tác theo nhóm tại Trường Đại học Thủy Lợi. Một sinh viên có thể đăng ký tham gia nhiều học phần với vai trò linh hoạt (**Mentor** hoặc **Mentee**). Dựa trên dữ liệu đăng ký, hệ thống gợi ý các kết nối phù hợp để hình thành **Phòng học tập (Study Room)**. Trong phòng học, các thành viên chia sẻ tài liệu, sử dụng AI tạo bộ Flashcard/Quiz phục vụ ôn tập, đồng thời tổ chức các buổi hỗ trợ có điểm danh và lưu trữ minh chứng cho Admin hậu kiểm.

#### Đối tượng sử dụng
1. **Sinh viên (Student):**
   - *Vai trò Mentor:* Chia sẻ kiến thức, tạo phòng học, kiểm duyệt nội dung ôn tập AI, lập lịch buổi học, điểm danh và tải lên minh chứng.
   - *Vai trò Mentee:* Tìm kiếm Mentor/phòng học phù hợp, học Flashcard, làm Quiz, tự xác nhận tham gia buổi học.
2. **Quản trị viên (Admin):**
   - Theo dõi số liệu tổng quan toàn chương trình trên Dashboard di động và kiểm tra nhật ký, minh chứng các buổi học.

#### Yêu cầu chức năng
- Đăng ký, đăng nhập, cập nhật hồ sơ sinh viên, đăng ký vai trò Mentor/Mentee theo học phần.
- Gợi ý kết nối Mentor – Mentee và quản lý Phòng học tập (tạo phòng, gửi/chấp nhận lời mời).
- Tải lên, lưu trữ và trích xuất văn bản từ tài liệu PDF/DOCX trong phòng học.
- Gọi AI tạo Flashcard & Quiz từ tài liệu, cho phép chỉnh sửa/kiểm duyệt trước khi phát hành.
- Học Flashcard, làm Quiz trắc nghiệm, chấm điểm tự động và thống kê kết quả.
- Lập lịch buổi học, điểm danh, xác nhận tham gia và tải ảnh minh chứng.
- Thông báo nhắc lịch cục bộ (`flutter_local_notifications`).
- Dashboard giám sát và hậu kiểm dành cho Admin.

#### Yêu cầu phi chức năng
- **Hiệu năng:** Thời gian phản hồi giao diện mượt mà; tác vụ gọi AI và tải file chạy bất đồng bộ có trạng thái loading rõ ràng.
- **Bảo mật:** Xác thực bằng Supabase Auth (JWT), phân quyền chặt chẽ giữa Sinh viên và Admin qua `go_router` redirect và Row Level Security (RLS) trên PostgreSQL.
- **Khả dụng:** Giao diện Material Design trực quan, hỗ trợ Responsive trên nhiều kích thước màn hình điện thoại.

### 3.2. Phân tích chức năng hệ thống

Hệ thống thực tế trong mã nguồn được tổ chức thành **8 module**:

| STT | Module (`lib/features/`) | Chức năng chính | Phân quyền |
| :-: | :--- | :--- | :--- |
| 1 | `auth_profile` | Đăng ký, đăng nhập, hồ sơ cá nhân, đăng ký Mentor/Mentee theo học phần | Sinh viên, Admin |
| 2 | `room_matching` | Gợi ý kết nối Mentor–Mentee, tạo phòng học, gửi/nhận lời mời | Sinh viên |
| 3 | `documents` | Upload tài liệu (PDF/DOCX), quản lý kho tài liệu phòng, trích xuất text | Thành viên phòng |
| 4 | `ai_generator` | Gửi nội dung trích xuất tới LLM API, sinh Flashcard/Quiz, kiểm duyệt | Mentor (duyệt), Thành viên |
| 5 | `practice_stats` | Học Flashcard, làm bài Quiz, chấm điểm, thống kê cá nhân & phòng | Thành viên phòng |
| 6 | `sessions` | Lập lịch buổi học, điểm danh, xác nhận tham gia, upload minh chứng | Mentor, Mentee |
| 7 | `notifications` | Khởi tạo và hiển thị thông báo cục bộ nhắc lịch học | Sinh viên |
| 8 | `admin` | Dashboard thống kê tổng quan, xem nhật ký và minh chứng buổi học | Admin |

### 3.3. Biểu đồ Use Case

```mermaid
flowchart LR
    SV((Sinh viên\nMentor / Mentee))
    AD((Admin))

    subgraph TLU PeerLearn
        UC1[Đăng ký / Đăng nhập & Hồ sơ]
        UC2[Đăng ký Mentor / Mentee theo học phần]
        UC3[Gợi ý kết nối & Quản lý Phòng học]
        UC4[Quản lý Tài liệu & Tạo Quiz/Flashcard AI]
        UC5[Ôn tập Flashcard, Làm Quiz & Xem Thống kê]
        UC6[Quản lý Buổi học, Điểm danh & Minh chứng]
        UC7[Giám sát Dashboard & Hậu kiểm buổi học]
    end

    SV --> UC1
    SV --> UC2
    SV --> UC3
    SV --> UC4
    SV --> UC5
    SV --> UC6
    AD --> UC1
    AD --> UC7
```
*Hình 3.1: Biểu đồ Use Case tổng quát hệ thống TLU PeerLearn*

#### Đặc tả một số Use Case quan trọng

| Mã UC | Tên Use Case | Tác nhân | Luồng xử lý chính |
| :--- | :--- | :--- | :--- |
| **UC-03** | Kết nối & Tạo phòng học | Sinh viên | 1. Chọn học phần đã đăng ký -> 2. Hệ thống tính điểm tương thích và hiển thị danh sách gợi ý -> 3. Sinh viên gửi lời mời hoặc tạo phòng học mới -> 4. Thành viên chấp nhận tham gia phòng. |
| **UC-04** | Tạo Flashcard/Quiz bằng AI | Mentor | 1. Chọn tối đa 2 tài liệu trong phòng -> 2. Ứng dụng trích xuất văn bản -> 3. Gửi yêu cầu tới Edge Function/LLM API -> 4. Nhận JSON Flashcard/Quiz -> 5. Mentor kiểm duyệt, chỉnh sửa và phát hành. |
| **UC-06** | Điểm danh & Minh chứng | Mentor, Mentee | 1. Mentor tạo buổi học -> 2. Khi diễn ra, Mentor điểm danh và tải ảnh minh chứng -> 3. Mentee tự xác nhận tham gia trên ứng dụng. |

### 3.4. Thiết kế quy trình xử lý

#### Activity Diagram: Luồng tạo học liệu ôn tập bằng AI
```mermaid
flowchart TD
    A([Bắt đầu]) --> B[Chọn tài liệu PDF/DOCX trong phòng]
    B --> C[Trích xuất văn bản trên ứng dụng]
    C --> D{Văn bản hợp lệ?}
    D -- Không --> E[Thông báo lỗi định dạng/dung lượng] --> B
    D -- Có --> F[Gửi text tới LLM API qua Edge Function]
    F --> G[Nhận danh sách Flashcard & Quiz dạng JSON]
    G --> H[Mentor kiểm duyệt & chỉnh sửa]
    H --> I[Lưu vào CSDL & Phát hành cho phòng]
    I --> J([Kết thúc])
```
*Hình 3.2: Activity Diagram luồng tạo Flashcard/Quiz bằng AI*

#### Sequence Diagram: Luồng kết nối Mentor – Mentee
```mermaid
sequenceDiagram
    actor U as Sinh viên (Mentee)
    participant App as Flutter App (RoomMatching)
    participant Repo as RoomMatchingRepository
    participant DB as Supabase PostgreSQL

    U->>App: Mở màn hình Matching (/rooms)
    App->>Repo: fetchSuggestedMatches(userId)
    Repo->>DB: Truy vấn program_registrations & lịch rảnh
    DB-->>Repo: Danh sách ứng viên phù hợp
    Repo-->>App: Trả về danh sách gợi ý đã xếp hạng
    App-->>U: Hiển thị thẻ Mentor gợi ý
    U->>App: Nhấn "Gửi lời mời" / "Tạo phòng"
    App->>Repo: sendInvitation() / createRoom()
    Repo->>DB: Lưu study_rooms & room_members
    DB-->>Repo: Thành công
    Repo-->>App: Cập nhật UI trạng thái phòng
```
*Hình 3.3: Sequence Diagram luồng kết nối Mentor – Mentee và tạo Phòng học*

### 3.5. Thiết kế cơ sở dữ liệu
Hệ thống sử dụng **PostgreSQL** trên nền tảng **Supabase**. Các thực thể chính gồm:
- `profiles`: Lưu thông tin tài khoản (`id`, `full_name`, `student_code`, `role`, `department`, `class_name`, `avatar_url`).
- `courses`: Danh mục học phần (`id`, `code`, `name`).
- `program_registrations`: Đăng ký vai trò Mentor/Mentee theo học phần (`id`, `user_id`, `course_id`, `role`, `gpa_or_score`, `available_slots`).
- `study_rooms` & `room_members`: Quản lý phòng học tập và thành viên trong phòng.
- `documents`: Lưu metadata và đường dẫn tệp tài liệu trên Supabase Storage.
- `study_sets`, `flashcards`, `quiz_questions`, `quiz_attempts`: Lưu bộ ôn tập AI tạo ra và lịch sử làm bài.
- `study_sessions` & `session_attendances`: Lưu lịch buổi học, điểm danh, xác nhận của Mentee và ảnh minh chứng.

```mermaid
erDiagram
    PROFILES ||--o{ PROGRAM_REGISTRATIONS : "đăng ký"
    COURSES ||--o{ PROGRAM_REGISTRATIONS : "thuộc"
    PROFILES ||--o{ ROOM_MEMBERS : "tham gia"
    STUDY_ROOMS ||--o{ ROOM_MEMBERS : "chứa"
    STUDY_ROOMS ||--o{ DOCUMENTS : "lưu trữ"
    STUDY_ROOMS ||--o{ STUDY_SETS : "sở hữu"
    STUDY_SETS ||--o{ FLASHCARDS : "gồm"
    STUDY_SETS ||--o{ QUIZ_QUESTIONS : "gồm"
    PROFILES ||--o{ QUIZ_ATTEMPTS : "thực hiện"
    STUDY_ROOMS ||--o{ STUDY_SESSIONS : "tổ chức"
    STUDY_SESSIONS ||--o{ SESSION_ATTENDANCES : "ghi nhận"
```
*Hình 3.4: Sơ đồ ERD cơ sở dữ liệu Supabase*

### 3.6. Thiết kế giao diện
Ứng dụng thiết kế theo phong cách **Material Design** hiện đại, sử dụng bảng màu thống nhất trong `AppTheme.lightTheme` và widget dùng chung `GradientHeaderBanner`, `ResponsiveContainer`.

```mermaid
flowchart LR
    Login["/login"] -->|Sinh viên| Student["/student"]
    Login -->|Admin| Admin["/admin"]
    Login --> Register["/register"]
    Student --> Profile["/profile"]
    Student --> Reg["/registrations"]
    Student --> Rooms["/rooms"]
    Rooms --> RoomDetail["/rooms/:roomId"]
    Admin --> AdminSessions["/admin/sessions"]
```
*Hình 3.5: Sơ đồ điều hướng màn hình ứng dụng*

---

## CHƯƠNG 4. XÂY DỰNG VÀ TRIỂN KHAI ỨNG DỤNG VỚI FLUTTER

### 4.1. Môi trường phát triển
- **Ngôn ngữ lập trình:** Dart SDK `^3.13.2`
- **Framework:** Flutter
- **IDE:** Visual Studio Code / Android Studio
- **Backend as a Service:** Supabase (Auth, PostgreSQL, Storage, Edge Functions)
- **Thiết bị kiểm thử:** Android Emulator / Thiết bị Android thực tế.

### 4.2. Cấu trúc source code
Mã nguồn trong `tlu_peerlearn/lib/` được tổ chức theo kiến trúc **Feature-first**, tách biệt rõ tầng `data`, `domain`, `presentation`:

```text
lib/
├── core/
│   ├── providers/supabase_provider.dart
│   ├── theme/app_theme.dart
│   └── widgets/ (gradient_header_banner.dart, responsive_container.dart)
├── router/
│   └── app_router.dart
├── features/
│   ├── admin/
│   ├── ai_generator/
│   ├── auth_profile/
│   ├── documents/
│   ├── notifications/
│   ├── practice_stats/
│   ├── room_matching/
│   └── sessions/
└── main.dart
```

### 4.3. Xây dựng giao diện
- **Khởi tạo ứng dụng (`main.dart`):** Tải biến môi trường từ `.env`, khởi tạo `Supabase.initialize(...)`, khởi tạo `NotificationService.initialize()` và bọc ứng dụng trong `ProviderScope` của Riverpod.
- **Điều hướng (`router/app_router.dart`):** Sử dụng `GoRouter` với cơ chế `redirect` tự động kiểm tra trạng thái đăng nhập (`currentProfileProvider`): chưa đăng nhập chuyển về `/login`; nếu là Admin chuyển vào `/admin`, nếu là Sinh viên chuyển vào `/student`.

| Đường dẫn (Route) | Màn hình (`Screen`) | Mô tả |
| :--- | :--- | :--- |
| `/login`, `/register` | `LoginScreen`, `RegisterScreen` | Đăng nhập và đăng ký tài khoản |
| `/student` | `StudentHomeScreen` | Trang chủ sinh viên |
| `/profile` | `ProfileScreen` | Hồ sơ cá nhân |
| `/registrations` | `CourseRegistrationScreen` | Đăng ký vai trò Mentor/Mentee theo học phần |
| `/rooms` | `RoomMatchingScreen` | Gợi ý kết nối & danh sách phòng học |
| `/rooms/:roomId` | `StudyRoomDetailScreen` | Chi tiết phòng học (Tài liệu, AI Quiz, Buổi học, Thống kê) |
| `/admin`, `/admin/sessions` | `AdminDashboardScreen`, `AdminSessionLogsScreen` | Giám sát thống kê & hậu kiểm buổi học |

### 4.4. Xây dựng chức năng
- **Module `auth_profile`:** Xác thực qua `Supabase.instance.client.auth`, lưu và cập nhật hồ sơ sinh viên, quản lý danh sách đăng ký học phần (`ProgramRegistration`).
- **Module `room_matching`:** `RoomMatchingRepository` thực hiện truy vấn và tính toán độ phù hợp giữa Mentor và Mentee theo học phần và lịch rảnh, hỗ trợ tạo phòng học và gửi/nhận lời mời.
- **Module `documents` & `ai_generator`:** Sử dụng `file_picker` chọn tệp PDF/DOCX, tải lên Supabase Storage, trích xuất nội dung văn bản và gửi qua `http` tới AI API để sinh Flashcard/Quiz, sau đó cho phép Mentor kiểm duyệt trước khi lưu.
- **Module `practice_stats`:** Cung cấp giao diện lật thẻ Flashcard, làm bài trắc nghiệm có chấm điểm tự động và hiển thị biểu đồ/chỉ số thống kê kết quả.
- **Module `sessions` & `notifications`:** Quản lý lịch buổi học, điểm danh, tải ảnh minh chứng và lên lịch nhắc nhở cục bộ qua `flutter_local_notifications`.
- **Module `admin`:** Hiển thị số liệu tổng hợp toàn hệ thống và danh sách nhật ký buổi học kèm minh chứng để Admin kiểm tra.

### 4.5. Tích hợp cơ sở dữ liệu và API
- Kết nối Supabase thông qua `supabase_flutter` và cấu hình bảo mật bằng `.env` (`SUPABASE_URL`, `SUPABASE_ANON_KEY`).
- Mọi thao tác đọc/ghi dữ liệu đều thực hiện bất đồng bộ (`Future`, `async`/`await`), có khối `try-catch` xử lý ngoại lệ mạng/xác thực và hiển thị thông báo thân thiện (`SnackBar`) cho người dùng.

### 4.6. Xử lý các vấn đề kỹ thuật
- **Quản lý trạng thái:** Sử dụng `flutter_riverpod` (`Provider`, `FutureProvider`, `ConsumerWidget`) giúp tách biệt logic dữ liệu khỏi UI và tự động cập nhật giao diện khi dữ liệu thay đổi.
- **Kiểm tra dữ liệu đầu vào:** Validate form đăng nhập, đăng ký, dung lượng/định dạng tệp tải lên trước khi gửi lên server.
- **Thông báo cục bộ:** Cấu hình `NotificationService` để nhắc lịch học đúng thời điểm mà không phụ thuộc hoàn toàn vào kết nối mạng liên tục.

---

## CHƯƠNG 5. KIỂM THỬ VÀ ĐÁNH GIÁ ỨNG DỤNG

### 5.1. Mục tiêu kiểm thử
Quá trình kiểm thử nhằm đảm bảo các chức năng của **TLU PeerLearn** hoạt động đúng theo yêu cầu nghiệp vụ, giao diện hiển thị chuẩn xác trên nhiều kích thước màn hình, dữ liệu đồng bộ an toàn với Supabase và xử lý tốt các trường hợp ngoại lệ.

### 5.2. Các phương pháp kiểm thử
- **Kiểm thử giao diện (UI Testing):** Kiểm tra bố cục, font chữ, màu sắc, khả năng cuộn và tính Responsive trên trình giả lập Android.
- **Kiểm thử chức năng (Functional Testing):** Kiểm tra từng luồng nghiệp vụ từ đăng nhập, đăng ký Mentor/Mentee, matching, upload tài liệu, tạo Quiz AI đến điểm danh và Admin.
- **Kiểm thử dữ liệu (Data Validation Testing):** Kiểm tra các trường hợp nhập thiếu thông tin, sai định dạng email/mật khẩu, tải tệp vượt quá giới hạn.
- **Kiểm thử trên thiết bị / trình giả lập:** Chạy trực tiếp ứng dụng ở chế độ Debug/Release để đánh giá độ mượt và tốc độ phản hồi.

### 5.3. Kịch bản kiểm thử

| STT | Chức năng | Dữ liệu đầu vào | Kết quả mong đợi | Trạng thái |
| :-: | :--- | :--- | :--- | :-: |
| 1 | Đăng nhập | Tài khoản sinh viên hợp lệ | Đăng nhập thành công, chuyển tới `/student` | Đạt |
| 2 | Đăng nhập | Sai mật khẩu hoặc email | Hiển thị thông báo lỗi, giữ nguyên màn hình | Đạt |
| 3 | Phân quyền Admin | Tài khoản có role Admin | Tự động điều hướng tới `/admin` | Đạt |
| 4 | Đăng ký Mentor/Mentee | Chọn học phần, vai trò, lịch rảnh | Lưu đăng ký thành công vào Supabase | Đạt |
| 5 | Gợi ý Matching & Tạo phòng | Học phần đã đăng ký | Hiển thị danh sách gợi ý phù hợp, tạo phòng thành công | Đạt |
| 6 | Tải tài liệu & Tạo Quiz AI | Tệp PDF/DOCX hợp lệ (≤ 5MB) | Trích xuất text, AI sinh Flashcard/Quiz để Mentor duyệt | Đạt |
| 7 | Làm bài Quiz & Thống kê | Chọn đáp án và nộp bài | Chấm điểm tự động, lưu kết quả và cập nhật thống kê | Đạt |
| 8 | Điểm danh & Minh chứng | Tạo buổi học, chọn ảnh minh chứng | Lưu trạng thái điểm danh và ảnh lên Storage | Đạt |

### 5.4. Kết quả kiểm thử
- **Tổng số kịch bản kiểm thử chức năng chính:** 8 kịch bản cốt lõi.
- **Số kịch bản đạt:** 8/8 (100% các luồng chính hoạt động ổn định).
- **Hình ảnh minh họa kết quả:** *(Chèn ảnh chụp màn hình kết quả chạy thực tế từ thiết bị/emulator khi xuất bản báo cáo)*.

### 5.5. Đánh giá ứng dụng
- **Ưu điểm:**
  - Giao diện hiện đại, đồng bộ theo Material Design, dễ sử dụng cho sinh viên.
  - Kiến trúc Feature-first kết hợp Riverpod và GoRouter giúp mã nguồn sạch sẽ, dễ bảo trì và mở rộng.
  - Ứng dụng AI đúng trọng tâm (chỉ sinh học liệu ôn tập từ tài liệu thực tế), có bước kiểm duyệt của Mentor nên đảm bảo chất lượng kiến thức.
- **Hạn chế:**
  - Chưa hỗ trợ OCR cho tài liệu PDF dạng ảnh scan hoặc chữ viết tay.
  - Chưa tích hợp gọi video trực tuyến (Video Call) trực tiếp trong phòng học.

---

## CHƯƠNG 6. KẾT LUẬN VÀ HƯỚNG PHÁT TRIỂN

### 6.1. Kết quả đạt được
- Hoàn thành đầy đủ **8 module chức năng** theo mục tiêu đề ra (`auth_profile`, `room_matching`, `documents`, `ai_generator`, `practice_stats`, `sessions`, `notifications`, `admin`).
- Áp dụng thành công các công nghệ hiện đại: **Flutter, Dart, Riverpod, GoRouter, Supabase và LLM API**.
- Xây dựng được một sản phẩm hoàn chỉnh phục vụ thiết thực cho hoạt động hỗ trợ học tập giữa sinh viên tại Trường Đại học Thủy Lợi.

### 6.2. Hạn chế
- Bộ dữ liệu kiểm thử hiện tại ở quy mô nhóm lớp, chưa thử nghiệm chịu tải với hàng nghìn người dùng đồng thời.
- Một số tính năng nâng cao như nhắc lịch qua Push Notification (FCM) khi tắt ứng dụng hoàn toàn chưa được triển khai (hiện dùng Local Notifications).

### 6.3. Hướng phát triển
- **Bổ sung chức năng mới:** Tích hợp Firebase Cloud Messaging (FCM) để gửi thông báo đẩy thời gian thực; hỗ trợ OCR cho tài liệu ảnh.
- **Cải thiện UI/UX:** Bổ sung chế độ Dark Mode, tối ưu hóa hiệu ứng chuyển cảnh.
- **Tối ưu hiệu năng & bảo mật:** Bổ sung caching dữ liệu cục bộ (offline-first), tăng cường kiểm thử tự động (Unit Test, Widget Test).
- **Phát hành:** Đóng gói bản build phát hành trên Google Play Store và Apple App Store.

---

## PHẦN CUỐI BÁO CÁO

### TÀI LIỆU THAM KHẢO
1. Google Flutter Documentation – [https://docs.flutter.dev](https://docs.flutter.dev)
2. Dart Language Tour – [https://dart.dev/guides](https://dart.dev/guides)
3. Riverpod State Management Documentation – [https://riverpod.dev](https://riverpod.dev)
4. GoRouter Package Documentation – [https://pub.dev/packages/go_router](https://pub.dev/packages/go_router)
5. Supabase Flutter Documentation – [https://supabase.com/docs/reference/dart](https://supabase.com/docs/reference/dart)

### PHỤ LỤC

#### 1. Một số đoạn code quan trọng
- Cấu hình khởi tạo ứng dụng (`lib/main.dart`): khởi tạo `dotenv`, `Supabase.initialize`, `NotificationService.initialize` và `ProviderScope`.
- Cấu hình điều hướng và phân quyền (`lib/router/app_router.dart`): sử dụng `appRouterProvider` với `redirect` kiểm tra `currentProfileProvider`.

#### 2. Danh sách hình ảnh giao diện (Chèn khi hoàn thiện bản Word/PDF)
- Màn hình Đăng nhập / Đăng ký (`/login`, `/register`)
- Màn hình Trang chủ Sinh viên (`/student`) & Hồ sơ (`/profile`)
- Màn hình Gợi ý kết nối & Phòng học (`/rooms`, `/rooms/:roomId`)
- Màn hình Tạo Flashcard/Quiz bằng AI & Làm bài ôn tập
- Màn hình Dashboard Admin & Nhật ký buổi học (`/admin`, `/admin/sessions`)

#### 3. Hướng dẫn cài đặt và chạy ứng dụng
1. Cài đặt Flutter SDK (tương thích Dart `^3.13.2`).
2. Clone mã nguồn và di chuyển vào thư mục `nhom13-65ktpm/tlu_peerlearn`.
3. Tạo tệp `.env` với các biến `SUPABASE_URL` và `SUPABASE_ANON_KEY`.
4. Chạy lệnh cài đặt thư viện:
   ```bash
   flutter pub get
   ```
5. Chạy ứng dụng trên thiết bị/trình giả lập:
   ```bash
   flutter run
   ```
