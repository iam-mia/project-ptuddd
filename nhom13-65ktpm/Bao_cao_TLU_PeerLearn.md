TRƯỜNG ĐẠI HỌC THỦY LỢI

KHOA CÔNG NGHỆ THÔNG TIN

BÁO CÁO BÀI TẬP LỚN

MÔN HỌC: PHÁT TRIỂN ỨNG DỤNG DI ĐỘNG

ĐỀ TÀI

XÂY DỰNG ỨNG DỤNG DI ĐỘNG TLU PEERLEARN - HỖ TRỢ TỔ CHỨC HOẠT ĐỘNG HỌC TẬP CỘNG TÁC CHO SINH VIÊN

Giảng viên hướng dẫn: ThS. Đỗ Oanh Cường

Lớp học phần: 65KTPM

Nhóm thực hiện: Nhóm 13

Hà Nội, tháng 11 năm 2026

# DANH SÁCH THÀNH VIÊN

| STT | Họ và tên | Mã sinh viên | Vai trò | Nhiệm vụ |
| --- | --- | --- | --- | --- |
| 1 | Phùng Minh Anh | 2351170574 | Trưởng nhóm | Quản lý dự án; module tài khoản và Admin |
| 2 | Phạm Văn Phước | 2251172456 | Thành viên | Module Matching Mentor – Mentee |
| 3 | Ngô Tuấn Anh | 2351170570 | Thành viên | Module tài liệu và tạo Quiz bằng AI |
| 4 | Nguyễn Đình Tuấn Sơn | 2351170616 | Thành viên | Module Dashboard và thống kê |

# MỤC LỤC

# DANH MỤC HÌNH ẢNH, BẢNG BIỂU

**Danh mục bảng biểu:**
- Bảng 1.1: Mục tiêu cụ thể của đề tài TLU PeerLearn
- Bảng 2.1: Các thư viện chính sử dụng trong `pubspec.yaml`
- Bảng 3.1: Danh sách các module chức năng thực tế của hệ thống
- Bảng 3.2: Tổng hợp 21 bảng dữ liệu trên Supabase theo 5 nhóm nghiệp vụ và thông báo
- Bảng 3.3 – 3.8: Đặc tả chi tiết cấu trúc các bảng dữ liệu chính
- Bảng 3.9: Phân bố lưu trữ dữ liệu (Online/Offline, PostgreSQL, Storage và xử lý mất mạng)
- Bảng 4.1: Danh sách các tuyến điều hướng (`go_router`) trong ứng dụng
- Bảng 4.2: Các loại thông báo và cấu hình kênh thông báo trong ứng dụng

**Danh mục sơ đồ / hình ảnh:**
- Hình 3.1: Biểu đồ Use Case tổng quát hệ thống TLU PeerLearn
- Hình 3.2: Kiến trúc tổng thể hệ thống TLU PeerLearn (Client – BaaS – Edge Function – LLM API)
- Hình 3.3: Kiến trúc phân tầng mã nguồn Flutter (Feature-First)
- Hình 3.4: Sequence Diagram luồng xác thực và kiểm tra phiên đăng nhập khi mở ứng dụng
- Hình 3.5: Sequence Diagram luồng kết nối Mentor – Mentee và tạo Phòng học
- Hình 3.6: Sequence Diagram luồng tạo học liệu ôn tập bằng AI (Flashcard/Quiz)
- Hình 3.7: Sequence Diagram luồng gửi và nhận thông báo thời gian thực
- Hình 3.8: Sơ đồ ERD cơ sở dữ liệu PostgreSQL trên Supabase
- Hình 3.9: Sơ đồ điều hướng màn hình ứng dụng (GoRouter + Tab + Navigator.push)
- Hình 4.1 – 4.8: Ảnh chụp giao diện các màn hình thực tế của ứng dụng TLU PeerLearn (chèn khi xuất bản PDF/Word)

# DANH MỤC TỪ VIẾT TẮT

| Từ viết tắt | Tiếng Anh | Ý nghĩa tiếng Việt |
| --- | --- | --- |
| AI | Artificial Intelligence | Trí tuệ nhân tạo |
| API | Application Programming Interface | Giao diện lập trình ứng dụng |
| BaaS | Backend as a Service | Hạ tầng Backend như một dịch vụ |
| CRUD | Create, Read, Update, Delete | Thêm, Đọc, Sửa, Xóa dữ liệu |
| ERD | Entity Relationship Diagram | Sơ đồ thực thể liên kết |
| JWT | JSON Web Token | Chuỗi mã hóa xác thực người dùng |
| LLM | Large Language Model | Mô hình ngôn ngữ lớn |
| OOP | Object-Oriented Programming | Lập trình hướng đối tượng |
| RLS | Row Level Security | Bảo mật cấp độ dòng trong PostgreSQL |
| SDK | Software Development Kit | Bộ công cụ phát triển phần mềm |
| UI / UX | User Interface / User Experience | Giao diện / Trải nghiệm người dùng |

# CHƯƠNG 1. GIỚI THIỆU ĐỀ TÀI

## 1.1. Lý do chọn đề tài

Trong bối cảnh chuyển đổi số đang diễn ra mạnh mẽ trong lĩnh vực giáo dục, việc ứng dụng công nghệ thông tin vào hoạt động giảng dạy, học tập và quản lý đào tạo ngày càng trở nên cần thiết. Đặc biệt, ở môi trường đại học, sinh viên không chỉ cần tiếp thu kiến thức từ giảng viên mà còn phải chủ động nghiên cứu, trao đổi và hỗ trợ lẫn nhau nhằm nâng cao hiệu quả học tập. Điều này đặt ra yêu cầu về những giải pháp công nghệ có khả năng kết nối người học, tổ chức hoạt động học tập cộng tác và hỗ trợ quá trình tự học một cách hiệu quả.

Đối với sinh viên Trường Đại học Thủy Lợi (TLU), đặc biệt là sinh viên thuộc các khối ngành kỹ thuật và công nghệ thông tin, khối lượng kiến thức chuyên ngành tương đối lớn, đòi hỏi khả năng tự nghiên cứu và thực hành thường xuyên. Nhằm nâng cao chất lượng học tập và phát huy tinh thần hỗ trợ lẫn nhau trong cộng đồng sinh viên, chương trình "TLU Đồng hành học tập – Sinh viên hỗ trợ sinh viên" được triển khai với mục tiêu kết nối những sinh viên có kết quả học tập tốt, có khả năng hướng dẫn (Mentor) với những sinh viên có nhu cầu được hỗ trợ trong quá trình học tập (Mentee).

Tuy nhiên, quá trình tổ chức và triển khai hoạt động hỗ trợ học tập vẫn còn tồn tại một số hạn chế nhất định:

Khó khăn trong việc kết nối Mentor và Mentee: Quá trình đăng ký, tổng hợp thông tin và ghép cặp chủ yếu được thực hiện thông qua biểu mẫu hoặc các nhóm trao đổi trực tuyến. Việc đối chiếu học phần, nhu cầu hỗ trợ và lịch học của các sinh viên còn mất nhiều thời gian, chưa có cơ chế gợi ý kết nối tự động và thống nhất.

Thiếu không gian lưu trữ và chia sẻ tài liệu tập trung: Tài liệu học tập thường được trao đổi thông qua nhiều nền tảng khác nhau, khiến việc tìm kiếm, quản lý và sử dụng lại tài liệu gặp khó khăn. Các thành viên trong cùng một nhóm học tập chưa có một không gian chung để xây dựng và khai thác kho học liệu.

Tốn thời gian xây dựng nội dung ôn tập: Việc biên soạn câu hỏi trắc nghiệm (Quiz) và thẻ ghi nhớ (Flashcard) từ giáo trình, bài giảng hoặc tài liệu tham khảo đòi hỏi Mentor phải đầu tư nhiều thời gian và công sức. Điều này phần nào hạn chế khả năng đa dạng hóa hình thức ôn tập cho Mentee.

Khó khăn trong quản lý và giám sát hoạt động hỗ trợ: Công tác lập lịch, điểm danh, ghi nhận nội dung hướng dẫn, xác nhận tham gia và lưu trữ minh chứng các buổi học còn mang tính thủ công. Việc tổng hợp số liệu và kiểm tra kết quả triển khai chương trình đối với cán bộ quản lý (Admin) vì vậy chưa thực sự thuận tiện.

Từ những vấn đề trên, việc xây dựng một ứng dụng di động chuyên biệt nhằm số hóa quy trình tổ chức hoạt động học tập cộng tác giữa sinh viên là một nhu cầu có tính thực tiễn. Bên cạnh việc giải quyết các vấn đề về kết nối và quản lý, ứng dụng trí tuệ nhân tạo (AI) cũng mở ra khả năng tự động hóa một số công việc học thuật, đặc biệt là chuyển đổi tài liệu học tập thành các nội dung ôn luyện có cấu trúc.

Xuất phát từ những cơ sở đó, nhóm 13 lựa chọn thực hiện đề tài: "Xây dựng ứng dụng di động hỗ trợ tổ chức hoạt động học tập cộng tác giữa sinh viên, tích hợp AI trong tạo nội dung ôn tập (TLU PeerLearn)".

Ứng dụng TLU PeerLearn được định hướng trở thành một nền tảng hỗ trợ xuyên suốt hoạt động học tập cộng tác, tập trung vào ba chức năng cốt lõi: kết nối Mentor – Mentee, xây dựng không gian Phòng học tập và ứng dụng AI để tạo học liệu ôn tập từ tài liệu được chia sẻ.

Thông qua đề tài, nhóm mong muốn vận dụng kiến thức về phát triển ứng dụng di động, thiết kế hệ thống, quản lý dữ liệu và tích hợp dịch vụ AI để xây dựng một sản phẩm có khả năng ứng dụng thực tế, góp phần nâng cao hiệu quả hoạt động hỗ trợ học tập trong môi trường đại học.

## 1.2. Mục tiêu đề tài

### 1.2.1. Mục tiêu tổng quát

Xây dựng ứng dụng di động đa nền tảng TLU PeerLearn trên hệ điều hành Android và iOS bằng công nghệ Flutter, kết hợp với Supabase trong quản lý dữ liệu, xác thực người dùng và lưu trữ tài liệu, đồng thời tích hợp dịch vụ trí tuệ nhân tạo thông qua LLM API.

Ứng dụng hướng đến việc số hóa và hỗ trợ toàn diện quy trình tổ chức hoạt động học tập cộng tác giữa sinh viên, bao gồm kết nối Mentor – Mentee, quản lý Phòng học tập, chia sẻ tài liệu, tạo nội dung ôn tập bằng AI, tổ chức các buổi hỗ trợ học tập và giám sát kết quả triển khai chương trình.

Đặc biệt, hệ thống tập trung khai thác AI trong phạm vi tạo học liệu ôn tập từ tài liệu do thành viên chia sẻ trong Phòng học tập. Các nội dung được AI sinh ra phải trải qua bước kiểm duyệt trước khi chính thức được phát hành và sử dụng, nhằm đảm bảo tính phù hợp với mục tiêu học tập và hạn chế những sai lệch trong nội dung do AI tạo ra.

### 1.2.2. Các mục tiêu cụ thể

| Mã | Mục tiêu cụ thể |
| --- | --- |
| OBJ-01 | Xây dựng hệ thống xác thực tài khoản và phân quyền người dùng, bao gồm Sinh viên và Admin. Cho phép sinh viên đăng ký vai trò Mentor hoặc Mentee linh hoạt theo từng học phần. |
| OBJ-02 | Xây dựng thuật toán gợi ý kết nối Mentor – Mentee dựa trên các tiêu chí như học phần đăng ký, lịch rảnh và nhu cầu hỗ trợ học tập của sinh viên. |
| OBJ-03 | Phát triển không gian Phòng học tập (Study Room), hỗ trợ tạo phòng, gửi và nhận lời mời kết nối, gửi yêu cầu tham gia phòng và quản lý danh sách thành viên. |
| OBJ-04 | Xây dựng kho tài liệu dùng chung trong từng Phòng học tập, hỗ trợ tải lên, quản lý và trích xuất nội dung văn bản từ các định dạng tài liệu như PDF và DOCX. |
| OBJ-05 | Tích hợp dịch vụ AI thông qua LLM API để tự động tạo bộ thẻ ghi nhớ (Flashcard) và câu hỏi trắc nghiệm (Quiz) từ tài liệu được lựa chọn trong Phòng học tập, đồng thời cung cấp cơ chế kiểm duyệt nội dung trước khi phát hành. |
| OBJ-06 | Phát triển chức năng học tập tương tác, cho phép sinh viên sử dụng Flashcard, tham gia làm bài Quiz, chấm điểm tự động và theo dõi kết quả ôn tập. |
| OBJ-07 | Xây dựng chức năng quản lý lịch học và các buổi hỗ trợ, bao gồm lập kế hoạch, điểm danh, xác nhận tham gia của Mentee, ghi nhận nội dung hướng dẫn và lưu trữ minh chứng hoạt động của Mentor. |
| OBJ-08 | Xây dựng giao diện quản trị dành cho Admin trên thiết bị di động, hỗ trợ theo dõi số liệu tổng quan, kiểm tra nhật ký hoạt động và hậu kiểm minh chứng các buổi hỗ trợ học tập. |

### 1.2.3. Kết quả dự kiến

Sau khi hoàn thành đề tài, nhóm hướng đến các kết quả sau:

Hoàn thiện ứng dụng di động TLU PeerLearn có khả năng hoạt động trên cả Android và iOS.

Xây dựng được hệ thống quản lý tài khoản, vai trò và cơ chế kết nối Mentor – Mentee theo từng học phần.

Hình thành không gian Phòng học tập cho phép các thành viên tương tác, chia sẻ tài liệu và cùng tham gia hoạt động ôn tập.

Tích hợp thành công chức năng sử dụng AI để tạo Flashcard và Quiz từ tài liệu học tập, có bước kiểm duyệt trước khi đưa vào sử dụng.

Hỗ trợ quản lý các buổi học, ghi nhận kết quả tham gia và lưu trữ minh chứng phục vụ công tác quản lý.

Cung cấp giao diện quản trị giúp Admin theo dõi và đánh giá tình hình triển khai hoạt động hỗ trợ học tập.

## 1.3. Đối tượng và phạm vi nghiên cứu

### 1.3.1. Đối tượng sử dụng

Hệ thống TLU PeerLearn được xây dựng nhằm phục vụ các đối tượng tham gia và quản lý chương trình "TLU Đồng hành học tập – Sinh viên hỗ trợ sinh viên". Cụ thể, hệ thống hướng đến hai nhóm người dùng chính:

Sinh viên (Student): Là đối tượng sử dụng chính của ứng dụng. Mỗi sinh viên có thể đăng ký tham gia chương trình theo từng học phần với vai trò Mentor hoặc Mentee tùy thuộc vào năng lực và nhu cầu học tập. Một sinh viên có thể đồng thời đảm nhận vai trò Mentor ở học phần này và Mentee ở học phần khác. Người dùng có thể tìm kiếm cơ hội kết nối, tham gia Phòng học tập, chia sẻ tài liệu, sử dụng học liệu ôn tập và tham gia các buổi hỗ trợ học tập.

Quản trị viên (Admin): Là cán bộ phụ trách chương trình, có nhiệm vụ theo dõi tình hình triển khai hoạt động hỗ trợ học tập. Admin được cung cấp các chức năng quản lý và giám sát tổng quan, tra cứu thông tin các buổi hỗ trợ, kiểm tra nhật ký hoạt động và xác minh minh chứng do Mentor cung cấp.

### 1.3.2. Phạm vi chức năng

Trong khuôn khổ đề tài, nhóm tập trung nghiên cứu, phân tích và xây dựng ứng dụng với các nhóm chức năng chính được tổ chức thành 8 module nghiệp vụ:

| STT | Module | Phạm vi chức năng |
| --- | --- | --- |
| 1 | auth_profile | Xác thực tài khoản, quản lý thông tin cá nhân và phân quyền người dùng. |
| 2 | room_matching | Đăng ký vai trò theo học phần, gợi ý kết nối Mentor – Mentee, tạo và quản lý Phòng học tập. |
| 3 | documents | Quản lý kho tài liệu chung, hỗ trợ tải lên và trích xuất nội dung từ tài liệu học tập. |
| 4 | ai_generator | Tích hợp AI để tạo Flashcard và Quiz từ tài liệu được lựa chọn, hỗ trợ kiểm duyệt nội dung trước khi phát hành. |
| 5 | practice_stats | Hỗ trợ học Flashcard, làm bài Quiz, chấm điểm và thống kê kết quả ôn tập. |
| 6 | sessions | Quản lý lịch học, tổ chức buổi hỗ trợ, điểm danh, xác nhận tham gia và lưu trữ minh chứng. |
| 7 | notifications | Quản lý và gửi thông báo về lời mời kết nối, hoạt động Phòng học tập và các buổi hỗ trợ. |
| 8 | admin | Cung cấp chức năng quản trị, theo dõi số liệu tổng quan và kiểm tra nhật ký, minh chứng hoạt động. |

## 1.4. Phương pháp thực hiện

Để triển khai đề tài một cách có hệ thống, nhóm áp dụng phương pháp nghiên cứu, phân tích, thiết kế, xây dựng và kiểm thử phần mềm. Quá trình thực hiện được chia thành các giai đoạn chính như sau:

1. Tìm hiểu và xác định yêu cầu

Nhóm tiến hành tìm hiểu mô hình hoạt động của chương trình Mentor – Mentee trong môi trường đại học, xác định những khó khăn trong quá trình tổ chức và quản lý hoạt động hỗ trợ học tập. Từ đó, nhóm xác định bài toán cần giải quyết, các đối tượng sử dụng, vai trò và nhu cầu của từng nhóm người dùng. Các yêu cầu chức năng và phi chức năng được tổng hợp làm cơ sở cho quá trình phân tích và thiết kế hệ thống.

2. Phân tích và thiết kế hệ thống

Dựa trên các yêu cầu đã xác định, nhóm tiến hành phân tích nghiệp vụ và thiết kế kiến trúc tổng thể của ứng dụng theo định hướng Feature-first, trong đó mã nguồn được tổ chức thành các module tương ứng với từng nhóm chức năng. Các biểu đồ UML như Use Case Diagram, Activity Diagram và Sequence Diagram được sử dụng để mô tả hành vi người dùng, quy trình xử lý nghiệp vụ và sự tương tác giữa các thành phần hệ thống.

Song song với đó, nhóm thiết kế cơ sở dữ liệu quan hệ sử dụng PostgreSQL thông qua nền tảng Supabase, xác định các bảng dữ liệu, mối quan hệ và cơ chế phân quyền truy cập. Luồng điều hướng và cấu trúc giao diện các màn hình cũng được xây dựng nhằm đảm bảo tính nhất quán trong quá trình sử dụng ứng dụng.

3. Xây dựng và tích hợp ứng dụng

Nhóm sử dụng Flutter SDK và ngôn ngữ lập trình Dart để phát triển ứng dụng di động đa nền tảng. Giao diện được xây dựng theo định hướng Material Design nhằm đảm bảo tính trực quan và khả năng tương thích trên các kích thước màn hình khác nhau.

Trong quá trình phát triển, các công nghệ và thư viện chính được sử dụng bao gồm:

Flutter và Dart: Xây dựng giao diện và xử lý logic ứng dụng di động.

flutter_riverpod: Quản lý trạng thái ứng dụng và tổ chức luồng dữ liệu giữa các thành phần giao diện.

go_router: Quản lý điều hướng giữa các màn hình và kiểm soát luồng truy cập theo trạng thái người dùng.

Supabase: Cung cấp các dịch vụ xác thực, cơ sở dữ liệu PostgreSQL, lưu trữ tài liệu và các chức năng hỗ trợ phía máy chủ.

Supabase Edge Functions và LLM API: Xử lý nghiệp vụ phía máy chủ và tích hợp mô hình ngôn ngữ lớn để tạo Flashcard, Quiz từ tài liệu học tập.

Các module được triển khai theo từng nhóm chức năng, sau đó tích hợp thành một ứng dụng thống nhất.

## 1.5. Bố cục báo cáo

Ngoài phần mở đầu, kết luận và các tài liệu tham khảo, nội dung chính của báo cáo được tổ chức thành 5 chương với các nội dung cụ thể như sau:

Chương 1: Giới thiệu đề tài. Trình bày lý do lựa chọn đề tài, mục tiêu thực hiện, đối tượng và phạm vi nghiên cứu, phương pháp thực hiện cũng như bố cục tổng thể của báo cáo.

Chương 2: Cơ sở lý thuyết và công nghệ sử dụng. Trình bày các kiến thức nền tảng liên quan đến phát triển ứng dụng di động, ngôn ngữ Dart, framework Flutter và các công nghệ được sử dụng trong quá trình xây dựng hệ thống như Riverpod, GoRouter, Supabase, PostgreSQL và mô hình ngôn ngữ lớn (LLM).

Chương 3: Phân tích và thiết kế hệ thống. Phân tích yêu cầu chức năng, yêu cầu phi chức năng và nghiệp vụ của các đối tượng sử dụng. Đồng thời, trình bày các biểu đồ UML, thiết kế kiến trúc phần mềm, mô hình cơ sở dữ liệu, quy trình xử lý nghiệp vụ và thiết kế giao diện ứng dụng.

Chương 4: Xây dựng, triển khai và kết quả thực hiện ứng dụng. Trình bày quá trình hiện thực hóa hệ thống bằng Flutter và Supabase, cấu trúc mã nguồn Feature-first, chi tiết 8 module chức năng, tích hợp cơ sở dữ liệu/API, ảnh chụp giao diện thực tế, một số đoạn mã nguồn quan trọng và đánh giá chung kết quả đạt được.

Chương 5: Kết luận và hướng phát triển. Tổng kết những kết quả đạt được, đánh giá các hạn chế còn tồn tại và đề xuất những định hướng cải tiến, mở rộng hệ thống trong tương lai.

# CHƯƠNG 2. CƠ SỞ LÝ THUYẾT VÀ CÔNG NGHỆ

## 2.1. Tổng quan về lập trình ứng dụng di động

### 2.1.1. Khái niệm ứng dụng di động

Ứng dụng di động (Mobile Application) là một loại phần mềm được thiết kế và phát triển nhằm phục vụ nhu cầu sử dụng trên các thiết bị di động như điện thoại thông minh và máy tính bảng. Khác với các ứng dụng máy tính truyền thống, ứng dụng di động thường được tối ưu về giao diện, khả năng tương tác cảm ứng, hiệu suất hoạt động và khả năng thích ứng với tài nguyên phần cứng có giới hạn.

Hiện nay, thị trường ứng dụng di động chủ yếu được phân chia theo hai hệ điều hành phổ biến:

Android: Là hệ điều hành di động do Google phát triển, được sử dụng trên nhiều dòng thiết bị của các nhà sản xuất khác nhau. Android có hệ sinh thái phát triển ứng dụng rộng lớn, hỗ trợ nhiều loại thiết bị và cấu hình phần cứng.

iOS: Là hệ điều hành do Apple phát triển, được sử dụng trên các thiết bị như iPhone và iPad. iOS có hệ sinh thái phần cứng và phần mềm tương đối đồng nhất, cung cấp môi trường phát triển ứng dụng với các tiêu chuẩn riêng về giao diện và bảo mật.

Việc phát triển ứng dụng phục vụ đồng thời hai nền tảng Android và iOS đặt ra yêu cầu về khả năng tương thích, tính nhất quán trong giao diện và tối ưu chi phí phát triển.

### 2.1.2. Phương pháp phát triển ứng dụng đa nền tảng

Trong phát triển ứng dụng di động, có hai phương pháp phổ biến là phát triển ứng dụng gốc (Native Development) và phát triển ứng dụng đa nền tảng (Cross-platform Development).

Phát triển ứng dụng gốc (Native Development) là phương pháp xây dựng ứng dụng riêng biệt cho từng hệ điều hành bằng các ngôn ngữ và bộ công cụ tương ứng. Ví dụ, Android thường sử dụng Kotlin hoặc Java kết hợp Android SDK, trong khi iOS sử dụng Swift hoặc Objective-C kết hợp với bộ công cụ phát triển của Apple.

Phương pháp này cho phép khai thác trực tiếp các tính năng của hệ điều hành và phần cứng thiết bị. Tuy nhiên, việc duy trì hai cơ sở mã nguồn riêng biệt có thể làm tăng thời gian phát triển, chi phí bảo trì và khối lượng công việc khi cập nhật chức năng.

Phát triển ứng dụng đa nền tảng (Cross-platform Development) là phương pháp cho phép xây dựng ứng dụng phục vụ nhiều hệ điều hành từ một cơ sở mã nguồn chung. Thay vì phải phát triển riêng biệt từng phiên bản, lập trình viên có thể tái sử dụng phần lớn mã nguồn, logic nghiệp vụ và thành phần giao diện.

Một số ưu điểm nổi bật của phương pháp phát triển đa nền tảng:

Tái sử dụng mã nguồn: Phần lớn logic nghiệp vụ và giao diện được xây dựng một lần, sau đó sử dụng trên nhiều nền tảng.

Tiết kiệm thời gian phát triển: Giảm khối lượng công việc so với việc phải xây dựng các ứng dụng riêng biệt.

Dễ dàng bảo trì: Các thay đổi về chức năng có thể được thực hiện tập trung trong cùng một dự án.

Đồng bộ trải nghiệm người dùng: Giao diện và cách thức hoạt động giữa các nền tảng có tính nhất quán cao hơn.

Trong phạm vi đề tài TLU PeerLearn, nhóm lựa chọn phương pháp phát triển đa nền tảng nhằm xây dựng một ứng dụng có thể hoạt động trên cả Android và iOS, đồng thời tối ưu nguồn lực phát triển và bảo trì trong khuôn khổ bài tập lớn.

## 2.2. Tổng quan về Flutter

Flutter là bộ công cụ phát triển giao diện người dùng (UI Toolkit) mã nguồn mở do Google phát triển. Flutter cho phép xây dựng các ứng dụng có khả năng biên dịch thành mã thực thi gốc trên nhiều nền tảng như Android, iOS, Web và Desktop từ một cơ sở mã nguồn duy nhất.

Ngôn ngữ lập trình chính được sử dụng trong Flutter là Dart.

Flutter cung cấp hệ thống thành phần giao diện phong phú, cơ chế quản lý kết xuất đồ họa và các công cụ hỗ trợ phát triển. Thay vì phụ thuộc hoàn toàn vào các thành phần giao diện gốc của từng hệ điều hành, Flutter sử dụng hệ thống Widget và bộ máy kết xuất riêng để kiểm soát cách giao diện được hiển thị.

Nhờ đó, lập trình viên có thể chủ động xây dựng giao diện đồng nhất trên nhiều nền tảng, đồng thời tùy biến linh hoạt theo yêu cầu của sản phẩm.

2.2.2. Đặc điểm và ưu điểm của Flutter

Flutter sở hữu một số đặc điểm nổi bật giúp framework này phù hợp với việc phát triển ứng dụng di động:

a. Hot Reload

Hot Reload là tính năng cho phép lập trình viên nhanh chóng cập nhật các thay đổi trong mã nguồn lên ứng dụng đang chạy mà không cần khởi động lại toàn bộ ứng dụng.

Tính năng này giúp rút ngắn thời gian phát triển, đặc biệt trong quá trình xây dựng và tinh chỉnh giao diện. Ngoài ra, Hot Reload thường giữ lại trạng thái hiện tại của ứng dụng, giúp lập trình viên tiếp tục kiểm tra chức năng tại vị trí đang thực hiện.

b. Hiệu năng thực thi

Flutter sử dụng ngôn ngữ Dart với khả năng biên dịch Ahead-of-Time (AOT) sang mã máy trên các nền tảng được hỗ trợ. Cơ chế này giúp ứng dụng đạt hiệu năng thực thi tốt khi phát hành.

Bên cạnh đó, Flutter sử dụng bộ máy đồ họa để trực tiếp kết xuất các thành phần giao diện. Các phiên bản Flutter hiện đại sử dụng Impeller làm rendering engine trên những nền tảng được hỗ trợ, trong khi Skia là bộ máy đồ họa được sử dụng trong các phiên bản và cấu hình trước đó.

c. Hệ thống Widget phong phú

Widget là thành phần nền tảng trong Flutter. Hầu hết các yếu tố giao diện, từ văn bản, nút bấm, hình ảnh đến bố cục màn hình, đều được biểu diễn thông qua Widget.

Flutter cung cấp hai hệ thống giao diện chính:

Material Design: Hệ thống thiết kế giao diện theo tiêu chuẩn của Google.

Cupertino: Bộ Widget mô phỏng phong cách giao diện đặc trưng của hệ điều hành iOS.

Việc sử dụng các Widget có sẵn kết hợp với khả năng tự xây dựng Widget tùy chỉnh giúp lập trình viên dễ dàng đáp ứng các yêu cầu giao diện khác nhau.

d. Khả năng phát triển đa nền tảng

Flutter cho phép sử dụng chung phần lớn mã nguồn cho nhiều nền tảng. Các chức năng nghiệp vụ, quản lý trạng thái và xử lý dữ liệu có thể được triển khai tập trung, từ đó giảm sự trùng lặp trong quá trình phát triển.

## 2.3. Ngôn ngữ lập trình Dart

2.3.1. Giới thiệu Dart

Dart là ngôn ngữ lập trình hướng đối tượng được phát triển bởi Google, được thiết kế nhằm phục vụ xây dựng các ứng dụng có hiệu năng tốt và giao diện người dùng hiện đại.

Dart là ngôn ngữ lập trình chính được sử dụng trong hệ sinh thái Flutter.

Dart hỗ trợ nhiều mô hình lập trình như lập trình hướng đối tượng, lập trình bất đồng bộ và lập trình hàm. Ngôn ngữ này cung cấp hệ thống kiểu dữ liệu rõ ràng, cơ chế quản lý bộ nhớ và khả năng biên dịch linh hoạt tùy theo môi trường thực thi.

Trong dự án TLU PeerLearn, nhóm sử dụng Dart với phiên bản SDK theo ràng buộc cấu hình dự án là ^3.13.2 (cần đối chiếu lại với phiên bản thực tế trong tệp pubspec.yaml trước khi chốt báo cáo).

2.3.2. Các đặc điểm nổi bật của Dart

a. An toàn kiểu dữ liệu và Null Safety

Dart là ngôn ngữ có hệ thống kiểu dữ liệu tĩnh, giúp kiểm tra tính hợp lệ của kiểu dữ liệu trong quá trình biên dịch.

Một trong những đặc điểm quan trọng của Dart là cơ chế Null Safety, cho phép xác định rõ một biến có thể chứa giá trị null hay không.

Ví dụ:

dart

String name = 'TLU PeerLearn';

String? description;

Trong ví dụ trên, biến name không được phép nhận giá trị null, trong khi biến description có thể chứa giá trị null do được khai báo với dấu ?.

Một số từ khóa thường được sử dụng:

required: Yêu cầu tham số bắt buộc khi khởi tạo hoặc gọi hàm.

late: Khai báo biến sẽ được khởi tạo sau nhưng trước khi sử dụng.

?: Cho phép biến hoặc kiểu dữ liệu nhận giá trị null.

!: Khẳng định rằng giá trị tại thời điểm sử dụng không phải null.

Cơ chế này giúp giảm thiểu các lỗi phát sinh do truy cập dữ liệu rỗng trong quá trình phát triển ứng dụng.

b. Lập trình hướng đối tượng (Object-Oriented Programming)

Dart hỗ trợ đầy đủ các đặc trưng cơ bản của lập trình hướng đối tượng, bao gồm:

Class và Object: Cho phép định nghĩa cấu trúc và khởi tạo các đối tượng.

Inheritance: Hỗ trợ kế thừa nhằm tái sử dụng thuộc tính và phương thức.

Encapsulation: Hỗ trợ đóng gói dữ liệu và kiểm soát quyền truy cập.

Polymorphism: Cho phép các đối tượng có thể được sử dụng thông qua cùng một giao diện nhưng có cách triển khai khác nhau.

Mixin và Generic: Hỗ trợ tái sử dụng hành vi và xây dựng các cấu trúc dữ liệu có tính tổng quát.

Trong TLU PeerLearn, lập trình hướng đối tượng được sử dụng để xây dựng các lớp mô hình dữ liệu, đối tượng nghiệp vụ và các thành phần xử lý chức năng.

c. Lập trình bất đồng bộ (Asynchronous Programming)

Trong ứng dụng di động, nhiều thao tác như truy xuất dữ liệu từ máy chủ, tải tệp, gửi thông báo hoặc gọi API AI có thể mất một khoảng thời gian để hoàn thành.

Nếu các tác vụ này được xử lý theo cách đồng bộ trên luồng giao diện, ứng dụng có thể bị chậm hoặc không phản hồi trong thời gian chờ kết quả.

Dart cung cấp cơ chế lập trình bất đồng bộ thông qua các thành phần chính:

Future: Đại diện cho kết quả của một tác vụ sẽ hoàn thành trong tương lai.

async/await: Hỗ trợ viết mã bất đồng bộ theo cú pháp tuần tự, dễ đọc và dễ bảo trì.

Stream: Cho phép tiếp nhận và xử lý một chuỗi dữ liệu được phát ra theo thời gian.

Ví dụ minh họa:

dart

Future loadUserProfile() async {

try {

final profile = await fetchProfile();

print(profile);

} catch (e) {

print('Lỗi khi tải thông tin: $e');

}

}

Trong ví dụ trên, từ khóa await cho phép chờ kết quả của tác vụ bất đồng bộ mà không chặn luồng xử lý giao diện chính.

Đặc điểm này đặc biệt quan trọng đối với TLU PeerLearn, bởi ứng dụng thường xuyên thực hiện các thao tác giao tiếp với Supabase, tải tài liệu và gửi yêu cầu đến dịch vụ AI.

## 2.4. Nền tảng Backend as a Service (Supabase)

**Supabase** là nền tảng Backend as a Service (BaaS) mã nguồn mở được xây dựng trên nền hệ quản trị cơ sở dữ liệu quan hệ **PostgreSQL**. Trong đề tài TLU PeerLearn, Supabase đóng vai trò toàn bộ hạ tầng phía máy chủ, giúp nhóm triển khai nhanh chóng, bảo mật và không cần duy trì một máy chủ backend riêng biệt (như Node.js, Spring Boot hay Django).

Các thành phần Supabase được sử dụng trong dự án bao gồm:

- **Supabase Auth (Xác thực & Quản lý phiên):** Cung cấp cơ chế đăng ký, đăng nhập bằng email/mật khẩu, tự động phát hành và làm mới **JSON Web Token (JWT)** để duy trì phiên đăng nhập an toàn trên thiết bị người dùng.
- **Supabase PostgreSQL (Cơ sở dữ liệu quan hệ):** Lưu trữ toàn bộ dữ liệu nghiệp vụ có cấu trúc (20 bảng với tiền tố `ck_` và bảng `notifications`). Dữ liệu được truy xuất trực tiếp qua **PostgREST API** bằng SDK `supabase_flutter` và được bảo vệ bằng cơ chế **Row Level Security (RLS)** ở mức từng dòng.
- **Supabase Storage (Lưu trữ tệp đối tượng):** Lưu trữ các tệp nhị phân gồm tài liệu học tập (PDF, DOCX trong bucket `room-documents`) và hình ảnh minh chứng buổi học (JPG, JPEG, PNG trong bucket `session-evidences`).
- **Supabase Realtime (Đồng bộ thời gian thực):** Cung cấp kênh WebSocket lắng nghe trực tiếp sự kiện thay đổi trên bảng PostgreSQL (`onPostgresChanges`). Khi có bản ghi mới được thêm vào bảng `public.notifications`, thiết bị người nhận đang kết nối sẽ nhận sự kiện ngay lập tức và hiển thị thông báo cục bộ.
- **Supabase Edge Functions (Xử lý không máy chủ – Serverless):** Là các hàm TypeScript chạy trên **Deno runtime** tại hạ tầng đám mây của Supabase. Trong dự án, nhóm triển khai hàm `generate-learning-content` để làm cầu nối (proxy) bảo mật giữa ứng dụng Flutter và **Google Gemini LLM API**, giúp giấu khóa API (`GEMINI_API_KEY`) trong **Supabase Secrets** thay vì đặt trực tiếp trong mã nguồn phía Client.

## 2.5. Mô hình ngôn ngữ lớn (LLM) và Google Gemini API

**Mô hình ngôn ngữ lớn (Large Language Model – LLM)** là các mô hình trí tuệ nhân tạo được huấn luyện trên khối lượng dữ liệu văn bản rất lớn, có khả năng hiểu ngữ cảnh, tóm tắt kiến thức và sinh nội dung tự nhiên có cấu trúc.

Trong TLU PeerLearn, nhóm tích hợp **Google Gemini API** (gọi thông qua REST endpoint `https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent`) bên trong Supabase Edge Function. Một số đặc điểm kỹ thuật chính khi ứng dụng LLM API:

- **Structured Outputs (Đầu ra có cấu trúc JSON):** Thay vì để mô hình trả về văn bản tự do dễ sai định dạng, hệ thống cấu hình `responseMimeType: "application/json"` kèm `responseSchema` tường minh. Nhờ đó, Gemini luôn trả về đúng cấu trúc JSON chứa danh sách `flashcards` hoặc `questions` có thể phân tích (`JSON.parse` / `fromJson`) trực tiếp vào mô hình dữ liệu Dart.
- **Kiểm soát độ sáng tạo (`temperature: 0.4`):** Giúp câu hỏi và đáp án bám sát nội dung tài liệu nguồn, giảm hiện tượng suy diễn sai lệch (hallucination) trong bối cảnh học thuật.
- **Bảo mật khóa API:** Khóa `GEMINI_API_KEY` được lưu trữ tại **Supabase Secrets** phía máy chủ Edge Function, ứng dụng di động tuyệt đối không lưu hay gửi trực tiếp khóa này.
- **Cơ chế dự phòng (`LocalAiFallbackGenerator`):** Khi không gọi được Edge Function (mất mạng, hết hạn mức API hoặc môi trường chưa cấu hình Secret), ứng dụng tự động chuyển sang bộ sinh nội dung cục bộ dựa trên trích xuất từ khóa (`TopicKeywordExtractor`) để đảm bảo luồng trải nghiệm tạo bản nháp không bị gián đoạn.

## 2.6. Các công nghệ và thư viện sử dụng thực tế

| Thư viện / Công nghệ | Phiên bản | Vai trò trong dự án |
| --- | --- | --- |
| `flutter_riverpod` | `^3.5.0` | Quản lý trạng thái (State Management) và Dependency Injection. |
| `go_router` | `^18.1.4` | Điều hướng màn hình, bảo vệ route theo trạng thái đăng nhập và phân quyền (`redirect`). |
| `supabase_flutter` | `^2.18.3` | Kết nối BaaS Supabase: Auth, PostgreSQL, Storage, Realtime và Edge Functions. |
| `flutter_dotenv` | `^6.0.2` | Đọc biến môi trường (`SUPABASE_URL`, `SUPABASE_ANON_KEY`) từ tệp `.env`. |
| `file_picker` | `^13.4.1` | Chọn tệp tài liệu (PDF, DOCX) và ảnh minh chứng từ thiết bị. |
| `http` | `^1.6.0` | Gửi yêu cầu HTTP hỗ trợ tải tệp / giao tiếp API. |
| `flutter_local_notifications` | `^18.0.1` | Hiển thị thông báo cục bộ trên Android (phối hợp với Supabase Realtime và nhắc lịch buổi học). |
| `cupertino_icons` | `^1.0.8` | Bộ icon phong cách iOS. |
| `flutter_lints` | `^6.0.0` | Kiểm tra chuẩn mực mã nguồn Dart/Flutter. |
| Supabase Edge Function (Deno) | - | Hàm `generate-learning-content` gọi Google Gemini LLM API và ép kiểu JSON đầu ra. |

# CHƯƠNG 3. PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG

## 3.1. Khảo sát và phân tích yêu cầu

### 3.1.1. Mô tả bài toán

Trong môi trường giáo dục đại học, phương pháp học tập cộng tác đóng vai trò quan trọng trong việc nâng cao khả năng tiếp thu kiến thức, phát triển kỹ năng làm việc nhóm và thúc đẩy tinh thần chủ động học tập của sinh viên. Tuy nhiên, trên thực tế, việc tìm kiếm người hỗ trợ học tập, tổ chức các nhóm học tập và quản lý quá trình ôn luyện vẫn còn tồn tại nhiều hạn chế. Sinh viên thường gặp khó khăn trong việc tìm kiếm người có kiến thức phù hợp để hướng dẫn, chia sẻ tài liệu học tập cũng như theo dõi tiến độ học tập của các thành viên trong nhóm.

Bên cạnh đó, sự phát triển của trí tuệ nhân tạo (Artificial Intelligence – AI) đã mở ra nhiều cơ hội ứng dụng công nghệ vào hoạt động giáo dục. Các mô hình ngôn ngữ lớn (Large Language Model – LLM) có khả năng phân tích nội dung tài liệu, tự động tạo câu hỏi và xây dựng học liệu phục vụ quá trình ôn tập. Việc tích hợp các công nghệ này vào một nền tảng học tập cộng tác có thể giúp sinh viên tiết kiệm thời gian chuẩn bị tài liệu, đồng thời nâng cao hiệu quả tự học.

Xuất phát từ những nhu cầu trên, hệ thống TLU PeerLearn được xây dựng nhằm hỗ trợ mô hình học tập cộng tác giữa sinh viên Trường Đại học Thủy Lợi thông qua nền tảng ứng dụng di động.

Hệ thống cho phép mỗi sinh viên đăng ký tham gia nhiều học phần khác nhau với vai trò linh hoạt là Mentor (người hướng dẫn) hoặc Mentee (người học). Dựa trên thông tin học phần, vai trò và dữ liệu đăng ký của người dùng, hệ thống thực hiện gợi ý các kết nối phù hợp giữa Mentor và Mentee, từ đó hỗ trợ hình thành các Phòng học tập (Study Room).

Trong mỗi Phòng học tập, các thành viên có thể chia sẻ tài liệu, quản lý nguồn học liệu và sử dụng chức năng trí tuệ nhân tạo để tự động tạo Flashcard và Quiz từ nội dung tài liệu được tải lên. Các học liệu do AI tạo ra có thể được Mentor kiểm tra, chỉnh sửa và phê duyệt trước khi đưa vào sử dụng, nhằm hạn chế sai sót và đảm bảo tính phù hợp với nội dung học tập.

Ngoài chức năng hỗ trợ ôn tập, hệ thống còn cung cấp các công cụ quản lý hoạt động học tập theo nhóm như lập lịch buổi học, điểm danh, xác nhận tham gia và tải lên hình ảnh minh chứng. Các dữ liệu này được lưu trữ để phục vụ công tác theo dõi, thống kê và hậu kiểm của quản trị viên.

Như vậy, TLU PeerLearn hướng đến việc xây dựng một môi trường học tập cộng tác tập trung, kết hợp giữa khả năng kết nối sinh viên, quản lý học liệu, hỗ trợ ôn tập bằng AI và giám sát hoạt động học tập trên cùng một nền tảng di động.

### 3.1.2. Đối tượng sử dụng

Hệ thống TLU PeerLearn được thiết kế với hai nhóm đối tượng sử dụng chính, bao gồm Sinh viên (Student) và Quản trị viên (Admin). Mỗi nhóm được cung cấp các chức năng tương ứng với vai trò và nhiệm vụ trong hệ thống.

a) Sinh viên (Student)

Sinh viên là đối tượng sử dụng chính của hệ thống. Khi tham gia TLU PeerLearn, sinh viên có thể đăng ký nhiều học phần và lựa chọn vai trò Mentor hoặc Mentee tùy theo nhu cầu cũng như khả năng của bản thân.

Vai trò Mentor (Người hướng dẫn):

Mentor là sinh viên có kiến thức và khả năng hỗ trợ những sinh viên khác trong quá trình học tập. Các chức năng chính bao gồm:

Chia sẻ kiến thức và hỗ trợ giải đáp thắc mắc cho các thành viên trong phòng học.

Tạo và quản lý Phòng học tập theo học phần.

Tiếp nhận, quản lý lời mời kết nối với các Mentee.

Tải lên và quản lý tài liệu học tập trong phòng.

Sử dụng AI để tạo Flashcard và Quiz từ tài liệu.

Kiểm tra, chỉnh sửa và phê duyệt nội dung học liệu do AI tạo ra.

Lập lịch các buổi học, thực hiện điểm danh và tải lên hình ảnh minh chứng cho hoạt động học tập.

Vai trò Mentee (Người học):

Mentee là sinh viên có nhu cầu được hỗ trợ trong quá trình học tập và ôn luyện kiến thức. Các chức năng chính bao gồm:

Tìm kiếm Mentor và Phòng học tập phù hợp với học phần đã đăng ký.

Gửi yêu cầu tham gia hoặc chấp nhận lời mời vào Phòng học tập.

Truy cập và sử dụng tài liệu được chia sẻ trong phòng.

Học Flashcard và thực hiện các bài kiểm tra Quiz.

Theo dõi điểm số và kết quả ôn tập cá nhân.

Xem lịch học và xác nhận tham gia các buổi học.

Nhận thông báo nhắc lịch học từ hệ thống.

Một sinh viên có thể đảm nhận các vai trò khác nhau tùy theo từng học phần. Điều này giúp hệ thống linh hoạt trong việc tổ chức hoạt động học tập cộng tác.

b) Quản trị viên (Admin)

Quản trị viên chịu trách nhiệm theo dõi và giám sát hoạt động chung của hệ thống. Khác với sinh viên, Admin được cấp quyền truy cập vào các chức năng quản trị nhằm phục vụ công tác kiểm tra và đánh giá chương trình học tập.

Các chức năng chính bao gồm:

Truy cập Dashboard để theo dõi các số liệu tổng quan của hệ thống.

Theo dõi tình hình hoạt động của các Phòng học tập.

Kiểm tra nhật ký tổ chức các buổi học.

Xem hình ảnh và các tài liệu minh chứng do Mentor tải lên.

Theo dõi dữ liệu phục vụ công tác đánh giá và hậu kiểm hoạt động học tập.

Căn cứ vào bài toán thực tế và các nhóm đối tượng sử dụng, hệ thống TLU PeerLearn cần đáp ứng những yêu cầu chức năng sau:

a) Quản lý tài khoản và hồ sơ người dùng

Cho phép sinh viên đăng ký tài khoản và đăng nhập vào hệ thống.

Hỗ trợ xác thực thông tin người dùng thông qua Supabase Auth.

Cho phép cập nhật thông tin hồ sơ cá nhân.

Cho phép sinh viên đăng ký vai trò Mentor hoặc Mentee theo từng học phần.

Hỗ trợ quản lý thông tin người dùng theo quyền hạn được cấp.

b) Gợi ý kết nối và quản lý Phòng học tập

Hiển thị danh sách Mentor và Mentee phù hợp dựa trên học phần đã đăng ký.

Hỗ trợ gợi ý kết nối giữa các sinh viên có nhu cầu học tập tương ứng.

Cho phép sinh viên tạo Phòng học tập mới.

Cho phép gửi, tiếp nhận và xử lý lời mời tham gia phòng.

Quản lý danh sách thành viên và thông tin của từng Phòng học tập.

c) Quản lý tài liệu học tập

Cho phép thành viên tải lên tài liệu học tập định dạng PDF và DOCX.

Lưu trữ tài liệu và liên kết tài liệu với Phòng học tập tương ứng.

Hiển thị danh sách tài liệu đã được chia sẻ trong phòng.

Hỗ trợ trích xuất nội dung văn bản từ các tài liệu phục vụ chức năng tạo học liệu bằng AI.

d) Tạo học liệu ôn tập bằng trí tuệ nhân tạo

Cho phép người dùng lựa chọn tối đa hai tài liệu trong Phòng học tập để tạo học liệu.

Trích xuất nội dung văn bản từ tài liệu đã chọn.

Gửi nội dung đến dịch vụ AI thông qua Edge Function và LLM API.

Tự động tạo bộ Flashcard và Quiz dựa trên nội dung đầu vào.

Nhận kết quả trả về dưới định dạng JSON để xử lý và lưu trữ.

Cho phép Mentor kiểm tra, chỉnh sửa và phê duyệt nội dung trước khi phát hành.

e) Học tập và thống kê kết quả

Cho phép thành viên truy cập các bộ Flashcard đã được phát hành.

Hỗ trợ thao tác xem câu hỏi và đáp án trong quá trình học Flashcard.

Cho phép thực hiện các bài Quiz trắc nghiệm.

Tự động chấm điểm dựa trên đáp án của người dùng.

Lưu trữ kết quả làm bài và thống kê quá trình ôn tập.

Hỗ trợ theo dõi kết quả cá nhân và kết quả hoạt động học tập của phòng.

f) Quản lý buổi học và điểm danh

Cho phép Mentor tạo và lập lịch các buổi học.

Hiển thị thông tin thời gian và nội dung buổi học.

Hỗ trợ Mentor thực hiện điểm danh thành viên.

Cho phép Mentee tự xác nhận việc tham gia buổi học.

Cho phép tải lên hình ảnh minh chứng cho hoạt động học tập.

Lưu trữ thông tin điểm danh và minh chứng để phục vụ công tác kiểm tra.

g) Quản lý thông báo

Khởi tạo thông báo nhắc lịch học dựa trên thông tin buổi học.

Hiển thị thông báo cục bộ trên thiết bị di động.

Hỗ trợ nhắc nhở sinh viên trước thời điểm diễn ra buổi học thông qua thư viện flutter_local_notifications.

h) Quản trị và giám sát hệ thống

Cung cấp Dashboard tổng quan dành riêng cho Admin.

Hiển thị các số liệu thống kê phục vụ công tác giám sát.

Cho phép xem nhật ký hoạt động và thông tin các buổi học.

Hỗ trợ kiểm tra hình ảnh minh chứng do các Mentor tải lên.

Đảm bảo chỉ tài khoản có quyền Admin mới được truy cập các chức năng quản trị.

### 3.1.4. Yêu cầu phi chức năng

Bên cạnh các chức năng nghiệp vụ, hệ thống cần đáp ứng những yêu cầu phi chức năng nhằm đảm bảo khả năng vận hành ổn định, an toàn và thuận tiện cho người sử dụng.

a) Yêu cầu về hiệu năng

Ứng dụng cần đảm bảo tốc độ phản hồi tốt trong quá trình thao tác. Các chức năng như tải tài liệu, trích xuất văn bản và gọi dịch vụ AI cần được xử lý bất đồng bộ nhằm tránh làm gián đoạn hoạt động của giao diện. Trong quá trình thực hiện các tác vụ có thời gian xử lý dài, ứng dụng cần hiển thị trạng thái tải dữ liệu (Loading), thông báo thành công hoặc thông báo lỗi rõ ràng.

b) Yêu cầu về bảo mật

Hệ thống sử dụng Supabase Auth để xác thực người dùng và quản lý phiên đăng nhập thông qua JWT. Việc phân quyền được thực hiện nhằm đảm bảo sự tách biệt giữa tài khoản Sinh viên và Admin.

Ở phía ứng dụng, go_router được sử dụng để kiểm soát điều hướng và chuyển hướng người dùng dựa trên trạng thái xác thực, vai trò tài khoản. Ở phía cơ sở dữ liệu, Row Level Security (RLS) trên PostgreSQL được áp dụng để kiểm soát quyền truy cập dữ liệu theo từng người dùng và nhóm quyền.

Các cơ chế này góp phần hạn chế truy cập trái phép và bảo vệ dữ liệu của hệ thống.

c) Yêu cầu về khả dụng và giao diện

Ứng dụng cần có giao diện trực quan, dễ sử dụng và thống nhất theo nguyên tắc thiết kế Material Design. Các thành phần giao diện cần được bố trí hợp lý, giúp người dùng dễ dàng tìm kiếm và sử dụng chức năng.

Ngoài ra, giao diện cần có khả năng thích ứng với nhiều kích thước màn hình điện thoại khác nhau, đảm bảo nội dung không bị tràn hoặc hiển thị sai lệch.

d) Yêu cầu về khả năng mở rộng và bảo trì

Hệ thống cần được tổ chức theo hướng phân chia các chức năng thành từng module riêng biệt. Việc tổ chức mã nguồn theo các nhóm tính năng giúp thuận tiện cho quá trình phát triển, kiểm thử, sửa lỗi và bổ sung chức năng trong tương lai.

## 3.2. Phân tích chức năng hệ thống

Dựa trên các yêu cầu đã xác định, hệ thống TLU PeerLearn được phân chia thành tám module chức năng chính. Mỗi module đảm nhiệm một nhóm nghiệp vụ độc lập nhưng vẫn có sự liên kết với các module còn lại nhằm đảm bảo quy trình hoạt động xuyên suốt.

Các module được tổ chức tương ứng với cấu trúc thư mục lib/features/ trong mã nguồn ứng dụng Flutter.

Bảng 3.1. Danh sách các module chức năng của hệ thống

| STT | Module | Chức năng chính | Đối tượng sử dụng |
| --- | --- | --- | --- |
| 1 | auth_profile | Đăng ký, đăng nhập, quản lý hồ sơ cá nhân và đăng ký vai trò Mentor/Mentee theo học phần | Sinh viên, Admin |
| 2 | room_matching | Gợi ý kết nối Mentor – Mentee, tạo phòng học và quản lý lời mời tham gia | Sinh viên |
| 3 | documents | Tải lên, lưu trữ, quản lý tài liệu PDF/DOCX và trích xuất nội dung văn bản | Thành viên phòng |
| 4 | ai_generator | Gửi nội dung tài liệu đến LLM API, tạo Flashcard/Quiz và kiểm duyệt học liệu | Mentor, Thành viên |
| 5 | practice_stats | Học Flashcard, làm Quiz, chấm điểm và thống kê kết quả học tập | Thành viên phòng |
| 6 | sessions | Lập lịch buổi học, điểm danh, xác nhận tham gia và tải lên minh chứng | Mentor, Mentee |
| 7 | notifications | Lưu trữ, đồng bộ thông báo thời gian thực (Supabase Realtime), hiển thị thông báo cục bộ (`flutter_local_notifications`) và nhắc lịch buổi học | Sinh viên |
| 8 | admin | Cung cấp Dashboard thống kê, theo dõi nhật ký và kiểm tra minh chứng buổi học | Admin |

### 3.2.1. Module quản lý tài khoản và hồ sơ (`auth_profile`)

Đây là module chịu trách nhiệm quản lý định danh, phiên đăng nhập và hồ sơ người dùng thông qua **Supabase Auth**:

- **Đăng ký (`signUp`):** Người dùng nhập email, mật khẩu, họ tên và mã sinh viên (tùy chọn). Ứng dụng gọi `_client.auth.signUp(...)` để tạo tài khoản trong `auth.users`, sau đó thực hiện `upsert` hồ sơ tương ứng vào bảng `ck_profiles` với vai trò mặc định `role = 'student'`.
- **Đăng nhập (`signIn`):** Gọi `_client.auth.signInWithPassword(email, password)`. Supabase Auth trả về đối tượng `AuthResponse` chứa phiên JWT hợp lệ và tự động lưu phiên trên thiết bị.
- **Đăng xuất (`signOut`):** Gọi `_client.auth.signOut()` để xóa phiên JWT hiện tại; `authStateProvider` phát sự kiện thay đổi trạng thái khiến `GoRouter` tự động đưa người dùng về màn hình `/login`.
- **Kiểm tra phiên tự động khi mở ứng dụng:** Khi khởi chạy `main()`, `Supabase.initialize(...)` khôi phục phiên đăng nhập đã lưu cục bộ (nếu có). Trong ứng dụng, `authStateProvider` (lắng nghe `_client.auth.onAuthStateChange`) kết hợp với `currentProfileProvider` cung cấp thông tin người dùng hiện tại cho cơ chế `redirect` của `GoRouter`: chưa có phiên chuyển về `/login`, tài khoản `admin` chuyển vào `/admin`, tài khoản `student` chuyển vào `/student`.
- **Cập nhật hồ sơ & đăng ký vai trò học phần:** Cho phép sinh viên cập nhật họ tên, MSV, khoa, lớp, số điện thoại, ảnh đại diện và đăng ký vai trò Mentor/Mentee kèm lịch rảnh (`available_slots`) cho từng học phần.

### 3.2.2. Module kết nối và quản lý phòng học (`room_matching`)

Module này hỗ trợ hình thành các nhóm học tập thông qua việc kết nối Mentor và Mentee trong từng học phần:

- **Gợi ý kết nối theo độ tương thích (`CompatibilityScoring`):** Truy vấn các đăng ký học phần ngược vai trò trong cùng học phần từ bảng `ck_program_registrations`, đồng thời đếm số Mentee đang tham gia các phòng mở của từng Mentor. Hệ thống tính điểm tương thích trong khoảng `0.0 – 1.0` theo 3 trọng số: độ trùng khung giờ rảnh (`timeWeight = 0.50`, công thức Jaccard trên 21 khung giờ `0..20`), mức độ phù hợp học thuật/nhu cầu (`academicWeight = 0.30`, dựa trên điểm tổng kết môn hoặc độ trùng từ khóa thế mạnh – nhu cầu) và sức chứa còn trống (`capacityWeight = 0.20`).
- **Tạo và quản lý phòng học:** Mentor đã đăng ký học phần có thể tạo phòng học mới; hệ thống tự sinh mã phòng **6 ký tự** duy nhất (không dùng ký tự dễ nhầm `0/O`, `1/I`) và thêm Mentor làm thành viên đầu tiên (có hoàn tác xóa phòng nếu bước thêm thành viên thất bại). Sinh viên có thể tham gia phòng bằng mã 6 ký tự (`joinRoomByCode`), xem danh sách thành viên, rời phòng hoặc (với Mentor) xóa thành viên khỏi phòng.
- **Quản lý lời mời và yêu cầu tham gia (`ck_room_invitations`):** Hỗ trợ Mentor gửi lời mời kết nối và Mentee gửi yêu cầu xin vào phòng. Trước khi ghi, hệ thống kiểm tra phòng đang mở, đúng học phần/vai trò, chưa tham gia phòng khác cùng học phần, còn sức chứa và không trùng lời mời đang chờ. Mỗi thao tác mời/tham gia đều tự động tạo bản ghi thông báo tương ứng trong `public.notifications`.

### 3.2.3. Module quản lý tài liệu (`documents`)

Module `documents` đảm nhiệm việc lưu trữ, chia sẻ và tiền xử lý nguồn học liệu trong từng Phòng học tập:

- **Kiểm tra hợp lệ phía Client (`DocumentValidator`):** Chỉ chấp nhận tệp định dạng `.pdf` hoặc `.docx`, dung lượng lớn hơn 0 bytes và **tối đa 5MB** (`5 * 1024 * 1024` bytes – quy tắc BR-04).
- **Lưu trữ kết hợp Storage và PostgreSQL:** Tệp nhị phân được chọn qua `file_picker`, chuẩn hóa tên tệp và tải lên **Supabase Storage** bucket `room-documents` theo đường dẫn `<roomId>/<timestamp>_<sanitizedFileName>`. Metadata (`room_id`, `file_name`, `file_url`, `file_type`, `file_size`, `topic`, `uploaded_by`) được lưu trong bảng `ck_documents`.
- **Xem trước, tải xuống và xóa:** Hỗ trợ xem trước thông tin tài liệu, tải bytes trực tiếp từ Storage bucket (`downloadDocumentBytes`) và xóa đồng bộ cả bản ghi cơ sở dữ liệu lẫn tệp vật lý trên Storage.
- **Trích xuất văn bản cho AI (`TextExtractor`, `DocxByteExtractor`, `DocxXmlParser`):** Chuẩn hóa khoảng trắng/dòng trống, yêu cầu tối thiểu **50 ký tự** nội dung hợp lệ và giới hạn tối đa **15.000 ký tự** trước khi chuyển làm ngữ cảnh cho module `ai_generator`.

### 3.2.4. Module tạo học liệu bằng AI (`ai_generator`)

Đây là một trong những module trọng tâm của hệ thống, cho phép tự động tạo học liệu ôn tập (Flashcard/Quiz) từ 1–2 tài liệu đã chia sẻ trong Phòng học tập.

- **Không cần máy chủ backend riêng:** Ứng dụng Flutter không gọi trực tiếp đến Google Gemini API (nhằm tránh lộ khóa API trong tệp cài đặt) mà gọi thông qua **Supabase Edge Function** `generate-learning-content` (`_client.functions.invoke(...)`). Edge Function chạy trên môi trường Deno của Supabase và đọc `GEMINI_API_KEY` từ **Supabase Secrets**.
- **Ép kiểu đầu ra JSON:** Edge Function gửi nội dung văn bản đã trích xuất (giới hạn 15.000 ký tự đầu tiên) cùng System Prompt và `responseSchema` (cấu trúc JSON nghiêm ngặt) tới model `gemini-3.5-flash-lite` với `temperature: 0.4`.
- **Quy trình kiểm duyệt (BR-06):** Mọi bộ học liệu sinh ra đều được lưu vào cơ sở dữ liệu với trạng thái `status = 'draft'`. Mentor có thể xem trước, chỉnh sửa hoặc xóa từng thẻ/câu hỏi rồi mới nhấn **Xuất bản** (`status = 'published'`) để thành viên phòng sử dụng.
- **Dự phòng cục bộ:** Trường hợp Edge Function không khả dụng, `LocalAiFallbackGenerator` tự động trích xuất từ khóa từ văn bản tài liệu để sinh bộ bản nháp thay thế mà không làm gián đoạn trải nghiệm người dùng.

### 3.2.5. Module học tập và thống kê (`practice_stats`)

Module này cung cấp không gian ôn tập tương tác từ các học liệu đã được Mentor kiểm duyệt và xuất bản (`status = 'published'` – quy tắc BR-06):

- **Học Flashcard (PRA-01):** Hiển thị danh sách thẻ ghi nhớ kèm trạng thái đã nhớ/chưa nhớ của từng cá nhân (`ck_flashcard_progress`). Người học có thể lật thẻ xem câu hỏi – đáp án – giải thích và cập nhật tiến độ ghi nhớ trực tiếp lên Supabase PostgreSQL.
- **Làm bài Quiz & chấm điểm tự động (PRA-02, BR-08):** Khi sinh viên nộp bài, hệ thống đối chiếu từng câu trả lời với `correct_index`, tự động tính điểm theo **thang 10** (`(correctCount / totalCount) * 10`, làm tròn 2 chữ số thập phân), đồng thời lưu lượt làm bài vào `ck_quiz_attempts` và chi tiết đáp án từng câu vào `ck_attempt_answers`.
- **Thống kê kết quả (PRA-03):** Tổng hợp số lượt làm bài, điểm trung bình, điểm cao nhất và tỷ lệ trả lời đúng của từng câu hỏi (`QuizAnalyticsSummary`), giúp Mentor và Mentee đánh giá hiệu quả ôn tập và xác định các nội dung còn yếu.

### 3.2.6. Module quản lý buổi học (`sessions`)

Module `sessions` hỗ trợ Mentor tổ chức và giám sát các buổi học trực tiếp (`offline`) hoặc trực tuyến (`online`) theo kế hoạch của từng phòng:

- **Lập lịch buổi học (SES-01):** Cho phép Mentor tạo, chỉnh sửa và xóa buổi học với kiểm tra ràng buộc thời gian kết thúc phải sau thời gian bắt đầu (`validateSessionTimes`). Khi tạo buổi học mới trong `ck_tutoring_sessions` (`status = 'scheduled'`), hệ thống tự động sinh sẵn bản ghi điểm danh mặc định cho toàn bộ Mentee trong phòng ở bảng `ck_session_attendances`.
- **Điểm danh 2 chiều độc lập (SES-02, SES-03, BR-09, BR-10):**
  - *Mentor:* Ghi nhận thời lượng thực tế, nội dung đã hướng dẫn, kết quả, khó khăn, chuyển trạng thái buổi học sang `'completed'` và đánh dấu `'present'`/`'absent'` cho từng Mentee.
  - *Mentee:* Tự xác nhận tham gia độc lập (`mentee_confirmed = true`, lưu mốc thời gian `mentee_confirmed_at`).
- **Tải ảnh minh chứng:** Chỉ chấp nhận định dạng **JPG, JPEG hoặc PNG**, dung lượng **tối đa 500KB**, lưu **tối đa 1 ảnh/buổi** trên **Supabase Storage** bucket `session-evidences` (`<sessionId>/<timestamp>_<fileName>`) và ghi đường dẫn kèm chú thích vào bảng `ck_session_evidences`.

### 3.2.7. Module thông báo (`notifications`)

Module `notifications` chịu trách nhiệm quản lý, đồng bộ và hiển thị thông báo cho người dùng trong quá trình tham gia phòng học, nhận lời mời kết nối và theo dõi lịch học.

- **Công nghệ và thư viện sử dụng:**
  - `flutter_local_notifications` (`^18.0.1`): Hiển thị thông báo hệ thống trên thanh trạng thái Android thông qua kênh `tlu_peerlearn_channel` (`Importance.high`, `Priority.high`).
  - **Supabase Realtime** (`RealtimeChannel` – `onPostgresChanges`): Đăng ký lắng nghe trực tiếp sự kiện `INSERT` trên bảng `public.notifications` theo bộ lọc `user_id = eq.<userId>`. Khi có bất kỳ thiết bị nào tạo thông báo cho người dùng (ví dụ: gửi lời mời, chấp nhận vào phòng, thêm thành viên hoặc tạo lịch học), thiết bị của người nhận sẽ lập tức nhận dữ liệu thời gian thực và kích hoạt thông báo cục bộ.
- **Quyền hệ thống yêu cầu:** Trên Android, ứng dụng khai báo quyền `<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>` trong `AndroidManifest.xml` và chủ động gọi `androidImpl?.requestNotificationsPermission()` khi khởi tạo `NotificationService.initialize()` để xin quyền hiển thị thông báo trên Android 13 trở lên.
- **Các tính năng chính:**
  - Màn hình danh sách thông báo (`NotificationsScreen`) hiển thị huy hiệu (badge) số lượng chưa đọc trên thanh công cụ màn hình chính.
  - Hỗ trợ thao tác kéo để làm mới (pull-to-refresh), đánh dấu đã đọc từng thông báo và nút "Đọc tất cả" (`markAllAsRead`).
  - Phân loại và hiển thị biểu tượng tương ứng cho 5 nhóm thông báo: `invitation` (lời mời kết nối/vào phòng), `accepted` (được chấp nhận), `joined` (thành viên mới tham gia phòng), `session` (lịch buổi học) và `general` (thông báo chung).
  - Hàm `checkUpcomingSessions(userId)` tự động kiểm tra các buổi học diễn ra trong vòng 30 phút tới đối với Mentee để hiển thị thông báo nhắc lịch học.

### 3.2.8. Module quản trị hệ thống (`admin`)

Module `admin` cung cấp các chức năng giám sát và hậu kiểm dành riêng cho cán bộ quản trị chương trình:

- **Phân quyền truy cập:** Chỉ tài khoản có `role = 'admin'` mới được `GoRouter` điều hướng vào `/admin` và `/admin/sessions`; phía cơ sở dữ liệu áp dụng chính sách RLS cho phép Admin đọc tổng hợp dữ liệu phục vụ quản trị.
- **Dashboard thống kê tổng quan (`AdminDashboardScreen`):** Tổng hợp 6 chỉ số theo thời gian thực từ PostgreSQL gồm: tổng số Mentor, tổng số Mentee, tổng số phòng học, số phòng đang mở, tổng số buổi học và số buổi đã hoàn thành.
- **Giám sát danh sách phòng học:** Tra cứu toàn bộ phòng học cùng mã phòng, học phần tương ứng, Mentor phụ trách và trạng thái mở/đóng.
- **Hậu kiểm nhật ký buổi học & minh chứng (`AdminSessionLogsScreen`):** Truy vấn kết hợp buổi học, phòng học, Mentor, trạng thái điểm danh 2 chiều (Mentor đánh dấu vs Mentee xác nhận) và hình ảnh minh chứng từ `ck_session_evidences` để phục vụ công tác kiểm tra, đánh giá chương trình.

## 3.3. Biểu đồ Use Case

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
flowchart LR
    SV(("Sinh viên\nMentor / Mentee"))
    AD(("Admin"))

    subgraph SYS["TLU PeerLearn"]
        UC1["Đăng ký / Đăng nhập & Hồ sơ"]
        UC2["Đăng ký Mentor / Mentee theo học phần"]
        UC3["Gợi ý kết nối & Quản lý Phòng học"]
        UC4["Quản lý Tài liệu & Tạo Quiz/Flashcard AI"]
        UC5["Ôn tập Flashcard, Làm Quiz & Xem Thống kê"]
        UC6["Quản lý Buổi học, Điểm danh & Minh chứng"]
        UC7["Giám sát Dashboard & Hậu kiểm buổi học"]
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

Hình 3.1: Biểu đồ Use Case tổng quát hệ thống TLU PeerLearn

Đặc tả một số Use Case quan trọng

a) Đặc tả Use Case UC-03: Kết nối và tạo Phòng học tập

Mã Use Case: UC-03.

Tên Use Case: Kết nối và tạo Phòng học tập.

Tác nhân chính: Sinh viên.

Mục đích: Hỗ trợ sinh viên tìm kiếm đối tượng học tập phù hợp và hình thành Phòng học tập theo học phần.

Luồng xử lý chính:

Sinh viên đăng nhập vào ứng dụng và lựa chọn học phần muốn tham gia học tập.

Hệ thống truy xuất danh sách sinh viên đã đăng ký vai trò Mentor hoặc Mentee tương ứng.

Hệ thống thực hiện tính toán mức độ tương thích dựa trên thông tin học phần và vai trò đăng ký.

Danh sách kết quả phù hợp được hiển thị để sinh viên lựa chọn.

Sinh viên có thể gửi lời mời kết nối đến đối tượng mong muốn hoặc lựa chọn tạo Phòng học tập mới.

Người nhận lời mời xem thông tin và thực hiện chấp nhận tham gia.

Sau khi được chấp nhận, hệ thống cập nhật thông tin thành viên và trạng thái Phòng học tập.

Kết quả: Sinh viên được kết nối với các thành viên phù hợp và có thể bắt đầu các hoạt động học tập cộng tác.

b) Đặc tả Use Case UC-04: Tạo Flashcard/Quiz bằng AI

Mã Use Case: UC-04.

Tên Use Case: Tạo Flashcard/Quiz bằng AI.

Tác nhân chính: Mentor.

Mục đích: Tự động tạo học liệu ôn tập từ nội dung tài liệu được chia sẻ trong Phòng học tập.

Luồng xử lý chính:

Mentor truy cập chức năng tạo học liệu AI trong Phòng học tập.

Mentor lựa chọn tối đa hai tài liệu đã được tải lên trước đó.

Ứng dụng thực hiện trích xuất nội dung văn bản từ các tài liệu được lựa chọn.

Nội dung sau khi trích xuất được gửi đến Edge Function để xử lý và chuyển tiếp yêu cầu đến LLM API.

Dịch vụ AI phân tích nội dung đầu vào và tạo dữ liệu Flashcard hoặc Quiz theo cấu trúc yêu cầu.

Kết quả trả về được ứng dụng tiếp nhận, phân tích và hiển thị trên giao diện.

Mentor kiểm tra nội dung, thực hiện chỉnh sửa nếu cần thiết.

Sau khi hoàn tất kiểm duyệt, Mentor xác nhận phát hành học liệu để các thành viên trong phòng có thể sử dụng.

Luồng ngoại lệ:

Nếu không có tài liệu được lựa chọn, hệ thống yêu cầu Mentor chọn tài liệu trước khi tiếp tục.

Nếu quá trình trích xuất văn bản thất bại, hệ thống hiển thị thông báo lỗi.

Nếu dịch vụ AI không phản hồi hoặc trả về dữ liệu không hợp lệ, ứng dụng thông báo cho người dùng và không thực hiện phát hành học liệu.

Nếu nội dung chưa đạt yêu cầu, Mentor có thể chỉnh sửa hoặc thực hiện tạo lại học liệu.

Kết quả: Bộ Flashcard hoặc Quiz được tạo thành công, lưu trữ và phát hành để phục vụ hoạt động ôn tập.

c) Đặc tả Use Case UC-06: Điểm danh và tải minh chứng

Mã Use Case: UC-06.

Tên Use Case: Điểm danh và tải minh chứng.

Tác nhân chính: Mentor, Mentee.

Mục đích: Quản lý việc tham gia các buổi học và lưu trữ minh chứng phục vụ công tác giám sát.

Luồng xử lý chính:

Mentor truy cập chức năng quản lý buổi học và tạo lịch học mới.

Hệ thống lưu thông tin buổi học, bao gồm thời gian và các nội dung liên quan.

Đến thời điểm tổ chức, Mentor truy cập buổi học và thực hiện điểm danh các thành viên.

Mentor tải lên hình ảnh minh chứng cho hoạt động học tập.

Mentee truy cập thông tin buổi học và thực hiện xác nhận tham gia trên ứng dụng.

Hệ thống ghi nhận thông tin điểm danh, trạng thái xác nhận và đường dẫn hình ảnh minh chứng.

Dữ liệu được lưu trữ để phục vụ việc theo dõi và hậu kiểm của Admin.

Kết quả: Thông tin buổi học, dữ liệu điểm danh và hình ảnh minh chứng được lưu trữ trong hệ thống.

## 3.4. Thiết kế kiến trúc hệ thống

### 3.4.1. Kiến trúc tổng thể hệ thống (Client – BaaS – Edge Function – LLM API)

Hệ thống **TLU PeerLearn** được thiết kế theo mô hình **Client – BaaS (Backend as a Service)** kết hợp **Serverless Edge Function** và **LLM API bên thứ ba**. Cách thiết kế này giúp ứng dụng không cần duy trì một máy chủ backend riêng biệt, giảm chi phí triển khai nhưng vẫn đảm bảo bảo mật khóa API, phân quyền chặt chẽ và cập nhật dữ liệu thời gian thực.

Mô tả chi tiết từng thành phần trong kiến trúc hệ thống:

1. **Tầng Client (Flutter Mobile App):**
   - **Presentation Layer (`screens/`, `widgets/`, `router/`):** Xây dựng giao diện Material Design bằng Flutter/Dart, nhận tương tác người dùng và điều hướng tập trung qua `GoRouter` (kèm guard kiểm tra trạng thái đăng nhập và phân quyền `student` / `admin`).
   - **State & Domain Layer (`Riverpod Providers`, `models/`, `utils/`):** Quản lý trạng thái bất đồng bộ, dependency injection, các mô hình dữ liệu và logic nghiệp vụ phía thiết bị (tính điểm tương thích `CompatibilityScoring`, kiểm tra định dạng/dung lượng tệp `DocumentValidator`, trích xuất văn bản `TextExtractor` / `DocxXmlParser`, sinh học liệu dự phòng `LocalAiFallbackGenerator`).
   - **Data Layer (`repositories/`, `services/`):** Đóng gói toàn bộ lời gọi tới Supabase Auth, PostgREST, Storage, Realtime và Edge Functions.
   - **Notification Service (`flutter_local_notifications`):** Khởi tạo kênh thông báo cục bộ Android, xin quyền `POST_NOTIFICATIONS` (Android 13+), đăng ký lắng nghe sự kiện `INSERT` từ Supabase Realtime và hiển thị thông báo lên thiết bị.

2. **Tầng Backend as a Service (Supabase):**
   - **Supabase Auth:** Quản lý đăng ký, đăng nhập bằng email/mật khẩu, phát hành và tự động làm mới **JWT (JSON Web Token)** cho từng phiên người dùng.
   - **Supabase PostgreSQL (PostgREST API):** Lưu trữ toàn bộ dữ liệu quan hệ có cấu trúc gồm **20 bảng nghiệp vụ tiền tố `ck_`** và **1 bảng `public.notifications`** (tổng cộng 21 bảng). Mọi truy vấn từ Client đều được kiểm soát bởi chính sách **Row Level Security (RLS)** dựa trên `auth.uid()`.
   - **Supabase Storage:** Lưu trữ tệp nhị phân tách biệt trong 2 bucket: `room-documents` (tài liệu PDF/DOCX, tối đa 5MB/tệp) và `session-evidences` (ảnh minh chứng buổi học JPG/JPEG/PNG, tối đa 500KB/ảnh).
   - **Supabase Realtime:** Duy trì kênh WebSocket (`onPostgresChanges`) đẩy sự kiện bản ghi mới trên bảng `public.notifications` theo thời gian thực tới đúng thiết bị của `user_id` nhận thông báo.
   - **Supabase Edge Functions (Deno Serverless):** Thực thi hàm TypeScript `generate-learning-content` trên đám mây, đóng vai trò proxy bảo mật giữa ứng dụng Flutter và Google Gemini API. Hàm đọc khóa `GEMINI_API_KEY` từ **Supabase Secrets**, chuẩn hóa prompt và ép kiểu JSON schema trước khi trả kết quả về Client.

3. **Tầng Dịch vụ AI bên ngoài (Google Gemini LLM API):**
   - Tiếp nhận yêu cầu HTTP `POST` từ Edge Function tới endpoint `gemini-3.5-flash-lite:generateContent`.
   - Sinh tự động danh sách thẻ ghi nhớ (Flashcard) hoặc câu hỏi trắc nghiệm 4 lựa chọn (Quiz) theo đúng `responseSchema` định dạng JSON.

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
flowchart TB
    subgraph Client ["Tầng Client (Flutter Mobile App)"]
        UI["Presentation Layer\n(Screens, Widgets, GoRouter)"]
        State["State & Domain Layer\n(Riverpod Providers, Models, Utils)"]
        Data["Data Layer\n(Repositories, Services)"]
        LocalNotif["NotificationService\n(flutter_local_notifications)"]
        UI --> State --> Data
        State --> LocalNotif
    end

    subgraph BaaS ["Tầng Backend as a Service (Supabase)"]
        Auth["Supabase Auth\n(JWT Session)"]
        DB[("PostgreSQL Database\n(20 bảng ck_* + notifications + RLS)")]
        Storage["Supabase Storage\n(room-documents, session-evidences)"]
        RT["Supabase Realtime\n(WebSocket Postgres Changes)"]
        EF["Edge Function (Deno)\ngenerate-learning-content\n+ Secrets (GEMINI_API_KEY)"]
        DB --> RT
    end

    subgraph External ["Dịch vụ AI bên ngoài"]
        AI["Google Gemini LLM API\n(gemini-3.5-flash-lite\nStructured JSON Output)"]
    end

    Data <-->|"HTTPS / Auth"| Auth
    Data <-->|"PostgREST / HTTPS"| DB
    Data <-->|"Upload / Download"| Storage
    RT -->|"WSS Event (INSERT)"| LocalNotif
    Data <-->|"functions.invoke()"| EF
    EF <-->|"HTTPS POST (JSON Schema)"| AI
```

Hình 3.2: Kiến trúc tổng thể hệ thống TLU PeerLearn (Client – BaaS – Edge Function – LLM API)

### 3.4.2. Kiến trúc mã nguồn ứng dụng Flutter (Feature-First + Layered Architecture)

Cần phân biệt rõ hai khái niệm trong thiết kế dự án:

- **Kiến trúc hệ thống (System Architecture):** Là mô hình **Client – BaaS – Serverless Edge Function – LLM API** mô tả ở mục 3.4.1, quy định cách các thành phần vật lý (ứng dụng di động, cơ sở dữ liệu, kho tệp, kênh thời gian thực, hàm serverless và API AI) giao tiếp với nhau qua mạng.
- **Feature-First (Feature-Based):** **Không phải** kiến trúc triển khai toàn hệ thống mà là **phương pháp tổ chức cấu trúc thư mục mã nguồn (Modular / Folder Structure)** bên trong ứng dụng Flutter (`tlu_peerlearn/lib/`). Thay vì gom toàn bộ màn hình vào một thư mục `screens/` lớn và toàn bộ repository vào một thư mục `repositories/` chung, nhóm chia mã nguồn theo từng tính năng nghiệp vụ trong `features/`. Cách tổ chức này giúp 4 thành viên làm việc song song ít xung đột Git, dễ tìm kiếm và dễ mở rộng từng chức năng độc lập.

Bên trong mỗi thư mục feature, mã nguồn tiếp tục áp dụng **kiến trúc phân tầng (Layered Architecture)** gồm 3 tầng:
- **Presentation (`presentation/` hoặc `screens/`, `widgets/`):** Giao diện `ConsumerWidget` / `ConsumerStatefulWidget`, chỉ phụ trách hiển thị và bắt sự kiện người dùng.
- **Domain & State (`domain/` hoặc `models/`, Riverpod `Provider` / `FutureProvider` / `StreamProvider`, `utils/`):** Định nghĩa thực thể dữ liệu (`UserProfile`, `StudyRoom`, `DocumentItem`, `GeneratedSet`, `TutoringSession`...), logic tính toán thuần túy và quản lý trạng thái.
- **Data (`data/` hoặc `services/`):** Các lớp `Repository` và `Service` trực tiếp gọi tới `SupabaseClient`, `SupabaseStorage`, `RealtimeChannel` và `Edge Function`.

Ngoài 8 module nghiệp vụ trong `features/`, dự án có 2 thư mục nền tảng dùng chung:
- **`core/`:** Chứa `supabase/supabase_provider.dart`, cấu hình giao diện `theme/app_theme.dart` và các widget tái sử dụng (`widgets/`).
- **`router/`:** Chứa `app_router.dart` cấu hình toàn bộ tuyến điều hướng `GoRouter` và cơ chế `redirect` phân quyền.

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
flowchart LR
    P["Presentation Layer\n(Screens, Widgets, ConsumerWidget)"] --> D["Domain & State Layer\n(Models, Riverpod Providers, Utils)"]
    D --> R["Data Layer\n(Repositories, Services)"]
    R --> S["Supabase Auth / PostgreSQL /\nStorage / Realtime / Edge Function"]
```

Hình 3.3: Kiến trúc phân tầng mã nguồn Flutter (Feature-First)

## 3.5. Thiết kế quy trình xử lý (Sequence Diagrams)

Phần này trình bày **4 biểu đồ tuần tự (Sequence Diagram)** mô tả chi tiết sự tương tác theo thời gian giữa người dùng, ứng dụng Flutter, hạ tầng Supabase và Google Gemini API trong các luồng nghiệp vụ chính.

### 3.5.1. Luồng xác thực và kiểm tra phiên đăng nhập khi mở ứng dụng

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
sequenceDiagram
    actor U as Người dùng
    participant App as Flutter App (main / GoRouter)
    participant AuthRepo as AuthRepository
    participant SupaAuth as Supabase Auth (JWT)
    participant DB as PostgreSQL (ck_profiles)

    U->>App: Mở ứng dụng
    App->>SupaAuth: Supabase.initialize() (khôi phục phiên JWT cục bộ)
    App->>AuthRepo: watch(authStateProvider) & currentProfileProvider
    AuthRepo->>SupaAuth: Đọc currentUser / onAuthStateChange
    alt Chưa có phiên hợp lệ
        SupaAuth-->>AuthRepo: null
        App-->>U: GoRouter redirect về /login
        U->>App: Nhập email & mật khẩu, nhấn Đăng nhập
        App->>AuthRepo: signIn(email, password)
        AuthRepo->>SupaAuth: signInWithPassword()
        SupaAuth-->>AuthRepo: AuthResponse (JWT session)
    end
    AuthRepo->>DB: SELECT * FROM ck_profiles WHERE id = auth.uid()
    DB-->>AuthRepo: UserProfile (role: student / admin)
    AuthRepo-->>App: Trả về UserProfile
    alt role == admin
        App-->>U: Điều hướng vào /admin
    else role == student
        App-->>U: Điều hướng vào /student
    end
```

Hình 3.4: Sequence Diagram luồng xác thực và kiểm tra phiên đăng nhập khi mở ứng dụng

**Mô tả luồng xử lý:**
1. Khi ứng dụng khởi chạy (`main.dart`), `Supabase.initialize()` tự động đọc phiên JWT đã lưu cục bộ (nếu người dùng đã đăng nhập trước đó).
2. `appRouterProvider` lắng nghe `currentProfileProvider` (phụ thuộc vào `authStateProvider`). Nếu chưa có người dùng hợp lệ, `redirect` tự động đưa về màn hình `/login`.
3. Khi người dùng đăng nhập (hoặc đăng ký tài khoản mới), `AuthRepository` gọi Supabase Auth; ngay khi phiên JWT được tạo, `onAuthStateChange` phát sự kiện để tải hồ sơ từ bảng `ck_profiles` (nếu chưa có bản ghi sẽ tự tạo `fallbackProfile` mặc định `role = 'student'`).
4. Dựa vào trường `role`, `GoRouter` điều hướng chính xác vào `/admin` (Quản trị viên) hoặc `/student` (Sinh viên).

### 3.5.2. Luồng kết nối Mentor – Mentee và tạo Phòng học

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
sequenceDiagram
    actor U as Sinh viên (Mentor / Mentee)
    participant App as Flutter App (RoomMatching)
    participant Repo as RoomMatchingRepository
    participant Score as CompatibilityScoring
    participant DB as Supabase PostgreSQL
    participant Notif as NotificationService

    U->>App: Mở màn hình Matching (/rooms)
    App->>Repo: getMatches(currentRegistration)
    Repo->>DB: Truy vấn ck_program_registrations (cùng học phần, khác vai trò)
    DB-->>Repo: Danh sách ứng viên + thông tin hồ sơ
    Repo->>DB: Đếm số Mentee hiện tại trong ck_study_rooms / ck_room_members
    DB-->>Repo: menteeCounts
    Repo->>Score: calculate(timeFit 50%, academicFit 30%, capacityFit 20%)
    Score-->>Repo: Điểm tương thích (0.0 – 1.0)
    Repo-->>App: Danh sách gợi ý đã sắp xếp giảm dần
    App-->>U: Hiển thị thẻ gợi ý Mentor / Mentee
    U->>App: Nhấn "Tạo phòng" hoặc "Gửi lời mời"
    App->>Repo: createRoom() / sendInvitation()
    Repo->>DB: Ghi ck_study_rooms, ck_room_members (hoặc ck_room_invitations)
    Repo->>Notif: createNotification(userId, title, body, type: 'invitation')
    Notif->>DB: INSERT INTO public.notifications
    DB-->>Repo: Thành công
    Repo-->>App: Cập nhật giao diện danh sách phòng
```

Hình 3.5: Sequence Diagram luồng kết nối Mentor – Mentee và tạo Phòng học

**Mô tả luồng xử lý:**
1. Ứng dụng truy xuất các đăng ký học phần ngược vai trò trong cùng học phần từ bảng `ck_program_registrations` và số lượng Mentee đang tham gia phòng mở của từng Mentor.
2. Lớp `CompatibilityScoring` chấm điểm tương thích dựa trên 3 trọng số: độ trùng khung giờ rảnh (`timeWeight = 0.50`), năng lực học thuật/nhu cầu (`academicWeight = 0.30`) và sức chứa còn trống (`capacityWeight = 0.20`).
3. Danh sách được sắp xếp giảm dần theo điểm tương thích. Khi sinh viên tạo phòng học (tự sinh mã phòng 6 ký tự duy nhất) hoặc gửi lời mời kết nối, dữ liệu được lưu vào PostgreSQL đồng thời ghi một bản ghi vào bảng `public.notifications` để người nhận nhận thông báo ngay lập tức.

### 3.5.3. Luồng tạo học liệu ôn tập bằng AI (Flashcard/Quiz)

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
sequenceDiagram
    actor M as Mentor
    participant App as Flutter App (AiGenerator)
    participant Svc as AiGeneratorService
    participant EF as Supabase Edge Function
    participant AI as Google Gemini API
    participant Fallback as LocalAiFallbackGenerator
    participant DB as Supabase PostgreSQL

    M->>App: Chọn 1–2 tài liệu, loại học liệu, số lượng (5–20), độ khó
    App->>Svc: generateContent(documentIds, documentContext, ...)
    Svc->>Svc: GeminiSchemaHelper.validateSelectedDocuments() & validateItemCount()
    Svc->>EF: functions.invoke('generate-learning-content', body)
    alt Edge Function khả dụng
        EF->>EF: Kiểm tra dữ liệu & đọc GEMINI_API_KEY từ Secrets
        EF->>AI: POST /models/gemini-3.5-flash-lite:generateContent (Prompt + responseSchema)
        AI-->>EF: JSON có cấu trúc (flashcards / questions)
        EF-->>Svc: HTTP 200 + JSON đã parse
    else Mất kết nối / Edge Function lỗi
        Svc->>Fallback: generateFlashcards() / generateQuiz() (trích xuất từ khóa)
        Fallback-->>Svc: Danh sách bản nháp dự phòng
    end
    Svc->>DB: Lưu ck_generated_sets (status='draft') + ck_generated_set_documents
    Svc->>DB: Lưu ck_flashcards hoặc ck_quizzes & ck_questions
    DB-->>Svc: Thành công (GeneratedSet draft)
    Svc-->>App: Mở màn hình duyệt AiDraftReviewScreen
    M->>App: Kiểm tra, chỉnh sửa nội dung & nhấn "Xuất bản"
    App->>Svc: publishSet(setId)
    Svc->>DB: UPDATE ck_generated_sets SET status='published', published_at=now()
    DB-->>App: Học liệu sẵn sàng cho cả phòng ôn tập
```

Hình 3.6: Sequence Diagram luồng tạo học liệu ôn tập bằng AI (Flashcard/Quiz)

**Mô tả luồng xử lý:**
1. Mentor chọn tối đa 2 tài liệu PDF/DOCX trong phòng, số lượng câu hỏi/thẻ từ 5 đến 20, mức độ khó (`basic` / `medium` / `advanced`) và chủ đề (tùy chọn).
2. `AiGeneratorService` kiểm tra ràng buộc đầu vào bằng `GeminiSchemaHelper` rồi gọi Edge Function `generate-learning-content` kèm văn bản tài liệu đã trích xuất.
3. Edge Function lấy `GEMINI_API_KEY` từ Supabase Secrets, giới hạn văn bản nguồn tối đa 15.000 ký tự, ghép System Prompt và `responseSchema` để ép Gemini (`gemini-3.5-flash-lite`) trả về JSON chuẩn. Nếu không kết nối được Edge Function, ứng dụng tự động dùng `LocalAiFallbackGenerator` để tạo bản nháp từ từ khóa.
4. Toàn bộ học liệu sinh ra được lưu ở trạng thái `draft` (quy tắc BR-06). Sau khi Mentor kiểm duyệt, chỉnh sửa và nhấn Xuất bản, `status` chuyển thành `published` để tất cả thành viên phòng học ôn tập.

### 3.5.4. Luồng gửi và nhận thông báo thời gian thực

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
sequenceDiagram
    actor A as Người gửi (Mentor / Mentee)
    participant AppA as Flutter App (Thiết bị A)
    participant DB as PostgreSQL (public.notifications)
    participant RT as Supabase Realtime
    participant AppB as NotificationService (Thiết bị B)
    actor B as Người nhận

    Note over AppB,RT: Khi vào StudentHomeScreen, thiết bị B đăng ký kênh public:notifications:{userId}
    AppB->>RT: onPostgresChanges(INSERT, table='notifications', user_id=eq.B)
    A->>AppA: Thực hiện hành động (gửi lời mời / duyệt vào phòng / tạo buổi học)
    AppA->>DB: INSERT INTO public.notifications (user_id, title, body, type, room_id)
    DB-->>RT: Phát sự kiện INSERT bản ghi mới
    RT-->>AppB: Gửi payload.newRecord qua WebSocket
    AppB->>AppB: showLocalNotification(title, body) qua flutter_local_notifications
    AppB->>AppB: invalidate(userNotificationsProvider(B)) để cập nhật badge & danh sách
    AppB-->>B: Hiển thị thông báo trên thanh trạng thái Android & tăng số chưa đọc
```

Hình 3.7: Sequence Diagram luồng gửi và nhận thông báo thời gian thực

**Mô tả luồng xử lý:**
1. Ngay khi người dùng đăng nhập và vào `StudentHomeScreen`, `NotificationService.subscribeToUser(userId, ...)` thiết lập một kết nối WebSocket (`RealtimeChannel`) lắng nghe các bản ghi `INSERT` mới dành riêng cho `userId` trên bảng `public.notifications`.
2. Khi một người dùng khác (từ thiết bị khác) thực hiện thao tác nghiệp vụ có sinh thông báo (như gửi lời mời, chấp nhận vào phòng, thêm thành viên hoặc tạo lịch học), ứng dụng chèn một bản ghi vào bảng `public.notifications`.
3. Supabase Realtime lập tức đẩy sự kiện về thiết bị người nhận; `NotificationService` kích hoạt `flutter_local_notifications` hiển thị thông báo trên thanh trạng thái Android đồng thời làm mới danh sách thông báo và huy hiệu số lượng chưa đọc trong ứng dụng.

## 3.6. Thiết kế cơ sở dữ liệu

Hệ thống sử dụng hệ quản trị cơ sở dữ liệu quan hệ **PostgreSQL** trên nền tảng **Supabase**, gồm **21 bảng** (đặt tiền tố `ck_`) chia thành 5 nhóm nghiệp vụ chính. Toàn bộ khóa chính đều sử dụng kiểu `UUID` (tự sinh qua `uuid_generate_v4()`, riêng `ck_profiles.id` tham chiếu trực tiếp `auth.users(id)` của Supabase Auth).

### 3.6.1. Sơ đồ thực thể liên kết (ERD)

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
erDiagram
    CK_PROFILES ||--o{ CK_PROGRAM_REGISTRATIONS : "đăng ký"
    CK_PROGRAMS ||--o{ CK_COURSES : "gồm"
    CK_COURSES ||--o{ CK_PROGRAM_REGISTRATIONS : "thuộc"
    CK_COURSES ||--o{ CK_STUDY_ROOMS : "mở phòng"
    CK_PROFILES ||--o{ CK_STUDY_ROOMS : "làm mentor"
    CK_STUDY_ROOMS ||--o{ CK_ROOM_MEMBERS : "có"
    CK_PROFILES ||--o{ CK_ROOM_MEMBERS : "tham gia"
    CK_STUDY_ROOMS ||--o{ CK_ROOM_INVITATIONS : "lời mời/xin vào"
    CK_STUDY_ROOMS ||--o{ CK_DOCUMENTS : "lưu trữ"
    CK_STUDY_ROOMS ||--o{ CK_GENERATED_SETS : "sở hữu"
    CK_GENERATED_SETS }o--o{ CK_DOCUMENTS : "nguồn tạo (ck_generated_set_documents)"
    CK_GENERATED_SETS ||--o{ CK_FLASHCARDS : "chứa"
    CK_GENERATED_SETS ||--|| CK_QUIZZES : "tạo đề"
    CK_QUIZZES ||--o{ CK_QUESTIONS : "gồm"
    CK_QUIZZES ||--o{ CK_QUIZ_ATTEMPTS : "lượt làm"
    CK_QUIZ_ATTEMPTS ||--o{ CK_ATTEMPT_ANSWERS : "chi tiết trả lời"
    CK_FLASHCARDS ||--o{ CK_FLASHCARD_PROGRESS : "tiến độ học"
    CK_STUDY_ROOMS ||--o{ CK_LEARNING_PLANS : "kế hoạch"
    CK_STUDY_ROOMS ||--o{ CK_TUTORING_SESSIONS : "tổ chức"
    CK_TUTORING_SESSIONS ||--o{ CK_SESSION_ATTENDANCES : "điểm danh"
    CK_TUTORING_SESSIONS ||--o{ CK_SESSION_EVIDENCES : "minh chứng"
```

Hình 3.8: Sơ đồ ERD cơ sở dữ liệu PostgreSQL trên Supabase

### 3.6.2. Tổng hợp hệ thống bảng dữ liệu

Hệ thống cơ sở dữ liệu trên Supabase PostgreSQL gồm **21 bảng** (20 bảng nghiệp vụ tiền tố `ck_` trong migration khởi tạo và 1 bảng `public.notifications` trong `notifications_schema.sql`), chia thành các nhóm như trình bày tại Bảng 3.2.

| Nhóm nghiệp vụ | Danh sách bảng | Vai trò trong hệ thống |
| :--- | :--- | :--- |
| **1. Tài khoản & Đăng ký** | `ck_profiles`, `ck_programs`, `ck_courses`, `ck_program_registrations` | Quản lý hồ sơ người dùng, danh mục chương trình/học phần và đăng ký vai trò Mentor/Mentee kèm lịch rảnh. |
| **2. Phòng học & Ghép cặp** | `ck_study_rooms`, `ck_room_members`, `ck_room_invitations` | Quản lý phòng học tập, danh sách thành viên và luồng gửi lời mời/xin tham gia phòng. |
| **3. Tài liệu & Học liệu AI** | `ck_documents`, `ck_generated_sets`, `ck_generated_set_documents`, `ck_flashcards`, `ck_quizzes`, `ck_questions` | Lưu trữ metadata tài liệu PDF/DOCX và toàn bộ nội dung Flashcard/Quiz do AI sinh ra kèm trạng thái duyệt. |
| **4. Luyện tập & Thống kê** | `ck_quiz_attempts`, `ck_attempt_answers`, `ck_flashcard_progress` | Ghi nhận lịch sử làm bài trắc nghiệm, chi tiết đáp án và tiến độ ghi nhớ thẻ Flashcard của từng sinh viên. |
| **5. Buổi học & Minh chứng** | `ck_learning_plans`, `ck_tutoring_sessions`, `ck_session_attendances`, `ck_session_evidences` | Quản lý kế hoạch học tập, lịch buổi học, điểm danh 2 chiều (Mentor – Mentee) và ảnh minh chứng. |
| **6. Thông báo thời gian thực** | `public.notifications` | Lưu trữ thông báo người dùng (`user_id`, `title`, `body`, `type`, `room_id`, `is_read`, `created_at`) và phát sự kiện Supabase Realtime. |

Bảng 3.2: Tổng hợp 21 bảng dữ liệu trên Supabase theo các nhóm nghiệp vụ

### 3.6.3. Đặc tả chi tiết các bảng dữ liệu cốt lõi
Dưới đây là đặc tả cấu trúc của các bảng dữ liệu trọng tâm, đóng vai trò xương sống cho các luồng nghiệp vụ chính của hệ thống:

**1. Bảng `ck_profiles` (Hồ sơ người dùng)**

| Tên cột | Kiểu dữ liệu | Khóa / Ràng buộc | Mô tả |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | PK, FK → `auth.users(id)` | Mã định danh đồng bộ từ Supabase Auth |
| `email` | `TEXT` | `UNIQUE NOT NULL` | Email đăng nhập |
| `full_name` | `TEXT` | `NOT NULL` | Họ và tên sinh viên hoặc cán bộ |
| `student_id` | `TEXT` | `UNIQUE` | Mã số sinh viên |
| `faculty`, `class_name` | `TEXT` | Nullable | Khoa/Viện và lớp sinh hoạt |
| `role` | `TEXT` | `DEFAULT 'student'`, `CHECK ('student', 'admin')` | Phân quyền truy cập hệ thống |

**2. Bảng `ck_program_registrations` (Đăng ký Mentor/Mentee theo học phần)**

| Tên cột | Kiểu dữ liệu | Khóa / Ràng buộc | Mô tả |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | PK | Mã bản ghi đăng ký |
| `user_id` | `UUID` | FK → `ck_profiles(id)` `NOT NULL` | Sinh viên đăng ký |
| `course_id` | `UUID` | FK → `ck_courses(id)` `NOT NULL` | Học phần đăng ký (`UNIQUE(user_id, course_id)`) |
| `role` | `TEXT` | `NOT NULL`, `CHECK ('mentor', 'mentee')` | Vai trò trong học phần |
| `course_grade` | `NUMERIC(4,2)` | Nullable | Điểm tổng kết môn (thang 10, cho Mentor) |
| `max_mentees` | `INTEGER` | `DEFAULT 5` | Số lượng Mentee tối đa Mentor nhận |
| `available_slots` | `INTEGER[]` | `NOT NULL DEFAULT '{}'` | Mảng khung giờ rảnh (0..20, 7 ngày × 3 buổi) |

**3. Bảng `ck_study_rooms` (Phòng học tập)**

| Tên cột | Kiểu dữ liệu | Khóa / Ràng buộc | Mô tả |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | PK | Mã phòng học |
| `course_id` | `UUID` | FK → `ck_courses(id)` `NOT NULL` | Học phần của phòng |
| `mentor_id` | `UUID` | FK → `ck_profiles(id)` `NOT NULL` | Mentor phụ trách phòng |
| `name`, `description` | `TEXT` | `name NOT NULL` | Tên và mô tả phòng học |
| `room_code` | `TEXT` | `UNIQUE NOT NULL` | Mã tham gia phòng |
| `is_open` | `BOOLEAN` | `NOT NULL DEFAULT TRUE` | Trạng thái mở/đóng nhận thành viên |

**4. Bảng `ck_documents` (Tài liệu học tập)**

| Tên cột | Kiểu dữ liệu | Khóa / Ràng buộc | Mô tả |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | PK | Mã tài liệu |
| `room_id` | `UUID` | FK → `ck_study_rooms(id)` `NOT NULL` | Phòng học chứa tài liệu |
| `file_name`, `file_url` | `TEXT` | `NOT NULL` | Tên tệp và đường dẫn trên Supabase Storage |
| `file_type` | `TEXT` | `CHECK ('pdf', 'docx')` | Định dạng tệp cho phép |
| `file_size` | `BIGINT` | `CHECK (file_size <= 5242880)` | Dung lượng tệp (tối đa 5MB) |
| `uploaded_by` | `UUID` | FK → `ck_profiles(id)` `NOT NULL` | Người tải lên |

**5. Bảng `ck_generated_sets` (Bộ học liệu sinh bởi AI)**

| Tên cột | Kiểu dữ liệu | Khóa / Ràng buộc | Mô tả |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | PK | Mã bộ học liệu |
| `room_id` | `UUID` | FK → `ck_study_rooms(id)` `NOT NULL` | Phòng học sở hữu |
| `title` | `TEXT` | `NOT NULL` | Tiêu đề bộ Flashcard/Quiz |
| `content_type` | `TEXT` | `CHECK ('flashcard', 'quiz')` | Loại học liệu |
| `difficulty` | `TEXT` | `CHECK ('basic', 'medium', 'advanced')` | Mức độ kiến thức |
| `status` | `TEXT` | `DEFAULT 'draft'`, `CHECK ('draft', 'published')` | Trạng thái kiểm duyệt trước khi xuất bản |

**6. Bảng `ck_tutoring_sessions` & `ck_session_attendances` (Buổi học & Điểm danh 2 chiều)**

| Tên cột | Kiểu dữ liệu | Khóa / Ràng buộc | Mô tả |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | PK | Mã buổi học (`ck_tutoring_sessions`) |
| `room_id`, `mentor_id` | `UUID` | FK → `ck_study_rooms`, `ck_profiles` | Phòng học và Mentor tổ chức |
| `scheduled_start`, `scheduled_end` | `TIMESTAMPTZ` | `NOT NULL` | Thời gian dự kiến bắt đầu và kết thúc |
| `mode`, `location_or_link` | `TEXT` | `CHECK ('offline', 'online')` | Hình thức và địa điểm/liên kết học |
| `status` | `TEXT` | `CHECK ('scheduled', 'completed', 'cancelled')` | Trạng thái buổi học |
| `mentor_marked_status` | `TEXT` | `CHECK ('present', 'absent')` | Trạng thái điểm danh do Mentor đánh dấu (`ck_session_attendances`) |
| `mentee_confirmed` | `BOOLEAN` | `NOT NULL DEFAULT FALSE` | Xác nhận tham gia độc lập từ phía Mentee |

### 3.6.4. Bảo mật dữ liệu với Row Level Security (RLS)
Toàn bộ 21 bảng trên PostgreSQL (gồm 20 bảng `ck_*` và bảng `public.notifications`) đều kích hoạt cơ chế **Row Level Security (RLS)** của Supabase nhằm kiểm soát quyền truy cập ở mức từng dòng dữ liệu dựa trên định danh `auth.uid()`. Cụ thể, sinh viên chỉ được phép cập nhật hồ sơ cá nhân (`ck_profiles`), tự quản lý đăng ký học phần của mình (`ck_program_registrations`), đọc/cập nhật thông báo của riêng mình (`public.notifications`) và chỉ truy xuất được tài liệu, học liệu cũng như lịch buổi học thuộc các phòng mà bản thân là thành viên (`ck_room_members`). Quyền tạo buổi học, điểm danh và duyệt xuất bản học liệu AI (`status = 'published'`) được giới hạn riêng cho Mentor phụ trách phòng, trong khi quyền tự xác nhận tham gia buổi học (`mentee_confirmed`) thuộc về Mentee. Đối với tài khoản quản trị (`role = 'admin'`), hệ thống cấp quyền đọc tổng hợp trên toàn bộ dữ liệu để phục vụ công tác thống kê và hậu kiểm minh chứng.

### 3.6.5. Phân bố lưu trữ dữ liệu (Online/Offline, PostgreSQL vs Storage) và xử lý mất mạng

TLU PeerLearn được xây dựng theo định hướng **Online-first**: dữ liệu nghiệp vụ được đồng bộ tập trung trên nền tảng đám mây Supabase thay vì lưu trữ cơ sở dữ liệu cục bộ (SQLite/Hive/Drift) trên thiết bị. Nhờ đó, nhiều sinh viên và quản trị viên luôn nhìn thấy cùng một trạng thái dữ liệu nhất quán.

| Loại dữ liệu | Nơi lưu trữ | Chế độ (Online / Offline) | Cấu trúc / Đường dẫn |
| :--- | :--- | :--- | :--- |
| **Hồ sơ, học phần, đăng ký, phòng học, lời mời** | Supabase PostgreSQL (Online) | Online | Các bảng `ck_profiles`, `ck_programs`, `ck_courses`, `ck_program_registrations`, `ck_study_rooms`, `ck_room_members`, `ck_room_invitations`. |
| **Metadata tài liệu, học liệu AI, kết quả luyện tập** | Supabase PostgreSQL (Online) | Online | Các bảng `ck_documents`, `ck_generated_sets`, `ck_generated_set_documents`, `ck_flashcards`, `ck_quizzes`, `ck_questions`, `ck_quiz_attempts`, `ck_attempt_answers`, `ck_flashcard_progress`. |
| **Lịch buổi học, điểm danh, thông báo** | Supabase PostgreSQL (Online) | Online | Các bảng `ck_learning_plans`, `ck_tutoring_sessions`, `ck_session_attendances`, `ck_session_evidences`, `public.notifications`. |
| **Tệp tài liệu gốc (PDF, DOCX ≤ 5MB)** | Supabase Storage (Online) | Online | Bucket `room-documents`, đường dẫn `<roomId>/<timestamp>_<sanitizedFileName>`. |
| **Ảnh minh chứng buổi học (JPG/JPEG/PNG ≤ 500KB)** | Supabase Storage (Online) | Online | Bucket `session-evidences`, đường dẫn `<sessionId>/<timestamp>_<fileName>` (tối đa 1 ảnh/buổi). |
| **Phiên đăng nhập (JWT Session Token)** | Thiết bị cục bộ (SDK `supabase_flutter`) | Offline / Online | Được SDK tự động lưu trữ an toàn để duy trì đăng nhập giữa các lần mở ứng dụng. |
| **Cấu hình môi trường (`SUPABASE_URL`, `SUPABASE_ANON_KEY`)** | Tệp asset `.env` đóng gói trong app | Offline / Online | Đọc khi khởi chạy qua thư viện `flutter_dotenv`. |
| **Tạo bản nháp AI dự phòng** | Bộ nhớ RAM tạm thời (`LocalAiFallbackGenerator`) | Có thể hoạt động khi mất kết nối Edge Function | Trích xuất từ khóa trực tiếp từ chuỗi văn bản tài liệu đã có trên thiết bị (`TopicKeywordExtractor`). |

Bảng 3.9: Phân bố lưu trữ dữ liệu (Online/Offline, PostgreSQL, Storage)

**Cơ chế xử lý mất mạng và khả năng sử dụng Offline:**
- Ứng dụng **không phải ứng dụng offline-first đầy đủ**; các thao tác chính như đăng nhập mới, đồng bộ phòng học, tải lên/tải xuống tài liệu, lưu kết quả Quiz, điểm danh và nhận thông báo thời gian thực đều **yêu cầu kết nối Internet**.
- Khi mất mạng hoặc gặp lỗi API, các hàm trong tầng `Repository`/`Service` bọc lời gọi bất đồng bộ trong khối `try-catch` để tránh sập ứng dụng (crash): các hàm đọc danh sách trả về danh sách rỗng hoặc thông báo lỗi qua `AsyncValue.error`, các thao tác ghi hiển thị `SnackBar` báo lỗi rõ ràng cho người dùng.
- Riêng luồng tạo học liệu AI có sẵn cơ chế **dự phòng (`LocalAiFallbackGenerator`)**: nếu Edge Function không truy cập được do mất mạng hoặc chưa cấu hình API key, ứng dụng vẫn sinh được danh sách câu hỏi/thẻ nháp từ văn bản tài liệu thay vì dừng đột ngột.

## 3.7. Thiết kế giao diện và luồng màn hình

Ứng dụng thiết kế theo phong cách Material Design hiện đại, sử dụng bảng màu thống nhất trong `AppTheme.lightTheme` và widget dùng chung `GradientHeaderBanner`, `PlayfulNavBar`, `ResponsiveContainer`.

Luồng điều hướng của ứng dụng kết hợp hai cấp:
- **Cấp 1 – Tuyến chính (`GoRouter`):** Quản lý 9 route cấp cao (`/login`, `/register`, `/student`, `/profile`, `/registrations`, `/rooms`, `/rooms/:roomId`, `/admin`, `/admin/sessions`) có cơ chế `redirect` phân quyền.
- **Cấp 2 – Tab và màn hình con (`TabBarView`, `Navigator.push`, `showDialog`):** Bên trong chi tiết phòng học (`StudyRoomDetailScreen`) có 4 tab (`Tổng quan / Thành viên`, `Tài liệu`, `Ôn tập`, `Buổi học`) cùng các màn hình con và hộp thoại thao tác nghiệp vụ.

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
flowchart LR
    Login["/login\n(LoginScreen)"] -->|Đăng ký| Register["/register\n(RegisterScreen)"]
    Login -->|role = student| Student["/student\n(StudentHomeScreen)"]
    Login -->|role = admin| Admin["/admin\n(AdminDashboardScreen)"]

    Admin --> AdminSessions["/admin/sessions\n(AdminSessionLogsScreen)"]

    Student --> Profile["/profile\n(ProfileScreen)"]
    Student --> Reg["/registrations\n(CourseRegistrationScreen)"]
    Student --> Notifs["NotificationsScreen\n(Navigator.push)"]
    Student --> Rooms["/rooms\n(RoomMatchingScreen)"]

    Rooms --> RoomDetail["/rooms/:roomId\n(StudyRoomDetailScreen)"]

    subgraph RoomTabs ["4 Tab trong Chi tiết Phòng học"]
        T1["Tab 1: Tổng quan / Thành viên"]
        T2["Tab 2: Tài liệu\n(RoomDocumentsTab)"]
        T3["Tab 3: Ôn tập\n(RoomPracticeTab)"]
        T4["Tab 4: Buổi học\n(RoomSessionsTab)"]
    end

    RoomDetail --> T1
    RoomDetail --> T2
    RoomDetail --> T3
    RoomDetail --> T4

    T2 --> DocUpload["DocumentUploadDialog"]
    T2 --> DocPreview["DocumentPreviewScreen"]
    T2 --> GenAI["GenerateContentDialog\n(Tạo Quiz/Flashcard AI)"]
    T2 --> LearnContent["RoomLearningContentScreen"]
    LearnContent --> DraftReview["AiDraftReviewScreen\n(Duyệt & sửa bản nháp)"]
    DraftReview --> EditCard["FlashcardEditDialog /\nQuestionEditDialog"]
    LearnContent --> PublishedDetail["PublishedSetDetailScreen"]

    T3 --> FlashStudy["FlashcardStudyScreen"]
    T3 --> QuizTake["QuizTakingScreen"]
    T3 --> QuizStats["QuizAnalyticsScreen"]

    T4 --> CreateSes["CreateSessionDialog"]
    T4 --> SesDetail["SessionDetailScreen\n(Điểm danh & Minh chứng)"]
```

Hình 3.9: Sơ đồ điều hướng màn hình ứng dụng (GoRouter + Tab + Navigator.push)

# CHƯƠNG 4. XÂY DỰNG, TRIỂN KHAI VÀ KẾT QUẢ THỰC HIỆN ỨNG DỤNG

## 4.1. Môi trường phát triển

Ngôn ngữ lập trình: Dart SDK ^3.13.2

Framework: Flutter

IDE: Visual Studio Code / Android Studio

Backend as a Service: Supabase (Auth, PostgreSQL, Storage, Edge Functions)

Thiết bị kiểm thử: Thiết bị Android thực tế.

## 4.2. Cấu trúc source code

Mã nguồn trong `tlu_peerlearn/lib/` được tổ chức theo cấu trúc **Feature-First** (chia theo từng module nghiệp vụ), bên trong mỗi feature tách tầng **Data / Domain / Presentation**:

```text
tlu_peerlearn/lib/
├── core/
│   ├── supabase/supabase_provider.dart
│   ├── theme/app_theme.dart
│   └── widgets/
│       ├── gradient_header_banner.dart
│       ├── mascot_eyes.dart
│       ├── playful_nav_bar.dart
│       ├── responsive_container.dart
│       ├── study_room_card.dart
│       └── trophy_badges_grid.dart
├── router/
│   └── app_router.dart
├── features/
│   ├── admin/          (data/, domain/, presentation/)
│   ├── ai_generator/   (models/, screens/, services/, widgets/)
│   ├── auth_profile/   (data/, domain/, presentation/)
│   ├── documents/      (models/, screens/, services/, utils/, widgets/)
│   ├── notifications/  (models/, screens/, services/)
│   ├── practice_stats/ (models/, screens/, services/, widgets/)
│   ├── room_matching/  (data/, domain/, presentation/, utils/)
│   └── sessions/       (models/, screens/, services/, widgets/)
└── main.dart
```

Ngoài ra, mã nguồn phía đám mây Supabase đặt tại thư mục `supabase/` của dự án:
- `supabase/migrations/`: 4 tệp SQL khởi tạo 20 bảng `ck_*`, dữ liệu mẫu học phần/tài khoản và chính sách RLS.
- `supabase/notifications_schema.sql`: Khởi tạo bảng `public.notifications` và RLS policies cho thông báo thời gian thực.
- `supabase/functions/generate-learning-content/index.ts`: Supabase Edge Function (Deno/TypeScript) gọi Google Gemini LLM API.

## 4.3. Xây dựng giao diện

Khởi tạo ứng dụng (`main.dart`): Tải biến môi trường từ .env, khởi tạo Supabase.initialize(...), khởi tạo NotificationService.initialize() và bọc ứng dụng trong ProviderScope của Riverpod.

Điều hướng (`router/app_router.dart`): Sử dụng GoRouter với cơ chế redirect tự động kiểm tra trạng thái đăng nhập (currentProfileProvider): chưa đăng nhập chuyển về /login; nếu là Admin chuyển vào /admin, nếu là Sinh viên chuyển vào /student.

| Đường dẫn (Route) | Màn hình (Screen) | Mô tả |
| --- | --- | --- |
| /login, /register | LoginScreen, RegisterScreen | Đăng nhập và đăng ký tài khoản |
| /student | StudentHomeScreen | Trang chủ sinh viên |
| /profile | ProfileScreen | Hồ sơ cá nhân |
| /registrations | CourseRegistrationScreen | Đăng ký vai trò Mentor/Mentee theo học phần |
| /rooms | RoomMatchingScreen | Gợi ý kết nối & danh sách phòng học |
| /rooms/:roomId | StudyRoomDetailScreen | Chi tiết phòng học (Tài liệu, AI Quiz, Buổi học, Thống kê) |
| /admin, /admin/sessions | AdminDashboardScreen, AdminSessionLogsScreen | Giám sát thống kê & hậu kiểm buổi học |

## 4.4. Xây dựng các chức năng (8 module nghiệp vụ)

Các chức năng của hệ thống được hiện thực hóa thông qua 8 module độc lập tương ứng với cấu trúc `lib/features/`, kết nối chặt chẽ với tầng dữ liệu thông qua Riverpod. Dưới đây là trình bày kỹ thuật chi tiết cho **đầy đủ 8 module** của ứng dụng.

### 4.4.1. Module Xác thực & Quản lý phiên (`auth_profile`)

- **Công nghệ sử dụng:** `supabase_flutter` (`Supabase.instance.client.auth`), kết hợp `flutter_riverpod` (`authStateProvider`, `currentProfileProvider`) và `go_router` (`redirect` guard).
- **Đăng ký (`signUp`):** Gọi `_client.auth.signUp(email, password, data: {'full_name': fullName})`. Khi Supabase Auth tạo tài khoản thành công, ứng dụng thực hiện `upsert` bản ghi hồ sơ vào bảng `ck_profiles` với `role = 'student'`.
- **Đăng nhập (`signIn`):** Gọi `_client.auth.signInWithPassword(email, password)`. Supabase SDK tự động nhận, lưu trữ và làm mới phiên JWT trên thiết bị.
- **Đăng xuất (`signOut`):** Gọi `_client.auth.signOut()` để thu hồi phiên JWT hiện tại; `authStateProvider` phát sự kiện thay đổi làm `GoRouter` lập tức chuyển người dùng về `/login`.
- **Kiểm tra phiên khi mở ứng dụng:** Trong `main.dart`, `Supabase.initialize(url, publishableKey)` tự động khôi phục phiên đã lưu trước đó. `currentProfileProvider` theo dõi `authStateProvider` (luồng `onAuthStateChange`) và truy vấn hồ sơ từ `ck_profiles`. Nếu người dùng chưa đăng nhập, mọi đường dẫn khác `/login` và `/register` đều được `redirect` về `/login`; nếu đã đăng nhập, `profile.isAdmin == true` sẽ vào `/admin`, ngược lại vào `/student`.
- **Cập nhật hồ sơ & đăng ký vai trò học phần:** Hỗ trợ cập nhật `full_name`, `student_id`, `faculty`, `class_name`, `phone`, `avatar_url` qua `updateProfile()` và đăng ký vai trò `mentor`/`mentee` kèm lịch rảnh 21 khung giờ (`available_slots`, 7 ngày × 3 buổi) thông qua `CourseRegistrationScreen` và `ScheduleSlotPicker`.

### 4.4.2. Module Kết nối Mentor – Mentee & Quản lý Phòng học (`room_matching`)

- **Thành phần mã nguồn:** `RoomMatchingRepository`, `CompatibilityScoring`, `CompatibilityMatch`, `StudyRoom`, `RoomMember`, `RoomInvitation`, `RoomMatchingScreen`, `StudyRoomDetailScreen`.
- **Thuật toán gợi ý ghép cặp (`CompatibilityScoring`):** Truy vấn các bản ghi `ck_program_registrations` cùng `course_id` nhưng ngược vai trò (`mentor` ↔ `mentee`), đồng thời đếm số Mentee hiện tại trong các phòng mở của từng Mentor. Điểm tương thích được chuẩn hóa trong khoảng `0.0 – 1.0` theo 3 trọng số:
  - `timeWeight = 0.50`: Tỷ lệ giao/hợp (`Jaccard`) giữa tập khung giờ rảnh (`available_slots` trong khoảng `0..20`).
  - `academicWeight = 0.30`: Dựa trên điểm tổng kết môn của Mentor (`courseGrade / 10`), hoặc độ trùng từ khóa giữa thế mạnh Mentor và nhu cầu Mentee nếu chưa có điểm.
  - `capacityWeight = 0.20`: Tỷ lệ chỗ trống còn lại `(maxMentees - currentMentees) / maxMentees`.
- **Tạo và quản lý phòng học:**
  - `createRoom()`: Kiểm tra người tạo đã đăng ký vai trò `mentor` cho học phần, tự sinh mã phòng ngẫu nhiên **6 ký tự** duy nhất (bảng ký tự `ABCDEFGHJKLMNPQRSTUVWXYZ23456789`, bỏ qua ký tự dễ nhầm như `0/O`, `1/I`) qua `Random.secure()`, thử tối đa 10 lần tránh trùng khóa `23505`, sau đó thêm Mentor vào `ck_room_members` (có cơ chế rollback xóa phòng nếu thêm thành viên thất bại).
  - `joinRoomByCode()`: Chuẩn hóa và kiểm tra định dạng mã phòng 6 ký tự bằng Regex, thêm thành viên vào phòng và tự động gửi thông báo loại `'joined'` tới Mentor.
  - `removeMember()` / `leaveRoom()`: Chỉ Mentor phụ trách mới được xóa thành viên khác; không cho phép xóa chính Mentor khỏi phòng.
- **Luồng lời mời & yêu cầu tham gia (`ck_room_invitations`):** Hỗ trợ Mentor gửi lời mời (`sendInvitation()`, loại `'invite'`) và Mentee gửi yêu cầu tham gia (`requestToJoin()`). Hệ thống kiểm tra đầy đủ ràng buộc trước khi ghi: phòng đang mở, đúng học phần/vai trò, chưa là thành viên, chưa tham gia phòng khác cùng học phần, còn sức chứa và không trùng lời mời đang chờ. Khi gửi lời mời thành công, hệ thống chèn bản ghi thông báo loại `'invitation'` vào `public.notifications`.

### 4.4.3. Module Quản lý tài liệu (`documents`)

- **Thành phần mã nguồn:** `DocumentService`, `DocumentValidator`, `TextExtractor`, `DocxByteExtractor`, `DocxXmlParser`, `TopicKeywordExtractor`, `FileDownloader` (hỗ trợ IO/Web), `RoomDocumentsTab`, `DocumentPreviewScreen`, `DocumentUploadDialog`.
- **Kiểm tra dữ liệu đầu vào (`DocumentValidator`):** Chỉ chấp nhận tệp định dạng `.pdf` hoặc `.docx`, dung lượng **lớn hơn 0 bytes và tối đa 5MB** (`5 * 1024 * 1024` bytes – quy tắc BR-04) ngay tại Client trước khi tải lên.
- **Lưu trữ kết hợp Storage + PostgreSQL:**
  - Sử dụng `file_picker` (`^13.4.1`) chọn tệp từ thiết bị, làm sạch tên tệp (Regex `[^a-zA-Z0-9._-]`) và tải nhị phân lên **Supabase Storage** bucket `room-documents` theo đường dẫn `<roomId>/<timestamp>_<sanitizedFileName>`.
  - Lấy `publicUrl` và lưu metadata (`room_id`, `file_name`, `file_url`, `file_type`, `file_size`, `topic`, `uploaded_by`) vào bảng `ck_documents`.
- **Tải xuống và xóa tài liệu:** `downloadDocumentBytes()` tách đường dẫn tương đối từ URL để tải bytes trực tiếp từ Storage bucket phục vụ xem trước/trích xuất. `deleteDocument()` xóa cả bản ghi trong `ck_documents` lẫn tệp tương ứng trên Storage bucket.
- **Trích xuất văn bản (`TextExtractor`, `DocxByteExtractor`, `DocxXmlParser`):** Chuẩn hóa khoảng trắng/dòng trống, giải mã văn bản (từ XML bên trong tệp DOCX hoặc bytes UTF-8), kiểm tra độ dài tối thiểu **50 ký tự** (`hasSufficientContent`) và giới hạn tối đa **15.000 ký tự** (`maxCharacters = 15000`) trước khi đưa sang module `ai_generator`.

### 4.4.4. Module Tạo bài tập AI (`ai_generator`)

- **Mô hình kết nối (không cần backend riêng):** Ứng dụng Flutter không gọi trực tiếp đến API của Google (để tránh lộ khóa bí mật trong ứng dụng di động). Thay vào đó, `AiGeneratorService` gọi tới **Supabase Edge Function** có tên `generate-learning-content` bằng `_client.functions.invoke('generate-learning-content', body: {...})`. Edge Function chạy trên Deno runtime của Supabase và đọc `GEMINI_API_KEY` từ **Supabase Secrets**.
- **Mô hình LLM được sử dụng:** Gọi REST endpoint của Google Gemini:
  `https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent?key=${geminiApiKey}`
- **System Prompt thực tế sử dụng trong Edge Function:**
  > *"Bạn là trợ lý AI chuyên môn học tập của trường Đại học Thủy Lợi (TLU). Hãy tạo chính xác `{count}` `{câu hỏi trắc nghiệm 4 lựa chọn (Quiz) | thẻ ghi nhớ (Flashcard)}` từ tài liệu được cung cấp. Mức độ khó: `{difficulty}`. Chủ đề: `{topic || "Toàn bộ"}`. Toàn bộ câu hỏi, giải thích và nội dung phải bằng Tiếng Việt chuẩn."*
  >
  > Nội dung văn bản tài liệu nguồn (`documentContext`) được truyền kèm và giới hạn tối đa **15.000 ký tự** để tối ưu token và thời gian phản hồi.
- **Cơ chế ép kiểu JSON đầu ra (`Structured Outputs`):** Yêu cầu gửi tới Gemini thiết lập `generationConfig` gồm `temperature: 0.4`, `responseMimeType: "application/json"` và `responseSchema` bắt buộc:
  - **Với Quiz:** Object chứa mảng `questions`, mỗi phần tử gồm `question_text` (`STRING`, bắt buộc), `options` (`ARRAY<STRING>`, 4 phương án, bắt buộc), `correct_index` (`INTEGER`, `0..3`, bắt buộc), `explanation` (`STRING`) và `topic` (`STRING`).
  - **Với Flashcard:** Object chứa mảng `flashcards`, mỗi phần tử gồm `front_text` (`STRING`, bắt buộc), `back_text` (`STRING`, bắt buộc), `explanation` (`STRING`) và `topic` (`STRING`).
- **Ràng buộc nghiệp vụ và cơ chế dự phòng:**
  - `GeminiSchemaHelper` kiểm tra người dùng chọn **1–2 tài liệu** (BR-04) và số lượng **5–20 câu/thẻ**.
  - Nếu Edge Function lỗi hoặc mất mạng, `LocalAiFallbackGenerator` tự động trích xuất từ khóa từ văn bản tài liệu bằng `TopicKeywordExtractor` để sinh bộ bản nháp thay thế.
- **Quy trình kiểm duyệt (BR-06):** Kết quả sau khi sinh luôn được lưu vào bảng `ck_generated_sets` với `status = 'draft'`. Mentor xem, chỉnh sửa nội dung từng câu/thẻ trên `AiDraftReviewScreen`, sau đó mới nhấn **Xuất bản** để cập nhật `status = 'published'` cho các thành viên phòng học ôn tập.

### 4.4.5. Module Học tập & Thống kê (`practice_stats`)

- **Thành phần mã nguồn:** `PracticeService`, `FlashcardStudyItem`, `QuizAttempt`, `QuizAnalyticsSummary`, `RoomPracticeTab`, `FlashcardStudyScreen`, `QuizTakingScreen`, `QuizAnalyticsScreen`, `FlashcardCard`.
- **Truy xuất học liệu đã xuất bản:** `fetchPublishedSets(roomId)` chỉ lọc các bản ghi trong `ck_generated_sets` có `status = 'published'` (đảm bảo bản nháp của Mentor chưa lộ ra cho Mentee – quy tắc BR-06).
- **Học Flashcard (PRA-01):** `fetchFlashcardsWithProgress()` kết nối bảng `ck_flashcards` và `ck_flashcard_progress` để hiển thị trạng thái đã ghi nhớ (`is_remembered`) của từng sinh viên. Khi người học đánh dấu nhớ/chưa nhớ, `setFlashcardProgress()` thực hiện `upsert` tiến độ cá nhân lên PostgreSQL.
- **Làm bài Quiz & Chấm điểm tự động (PRA-02, BR-08):** `submitQuizAttempt()` so sánh đáp án người dùng chọn (`selectedAnswers`) với `correct_index` của từng câu hỏi, tính điểm theo **thang 10** (`(correctCount / totalCount) * 10`, làm tròn 2 chữ số thập phân), lưu lượt làm vào `ck_quiz_attempts` và lưu chi tiết từng câu trả lời vào `ck_attempt_answers`.
- **Thống kê kết quả (PRA-03):** `fetchQuizAnalytics()` tổng hợp số lượt làm bài (`totalAttempts`), điểm trung bình (`averageScore`), điểm cao nhất (`highestScore`) và tỷ lệ trả lời đúng (`correctRate`) của từng câu hỏi giúp Mentor/Mentee nhận biết phần kiến thức cần ôn lại.

### 4.4.6. Module Quản lý buổi học & Minh chứng (`sessions`)

- **Thành phần mã nguồn:** `SessionsService`, `TutoringSession`, `SessionAttendance`, `SessionEvidence`, `RoomSessionsTab`, `SessionDetailScreen`, `CreateSessionDialog`.
- **Lập lịch buổi học (SES-01):** `createSession()` kiểm tra thời gian kết thúc phải sau thời gian bắt đầu (`validateSessionTimes`), lưu lịch học (`mode`: `'offline'` hoặc `'online'`, địa điểm/link, nội dung dự kiến) vào `ck_tutoring_sessions` với `status = 'scheduled'`, đồng thời tự động tạo sẵn bản ghi điểm danh mặc định (`mentor_marked_status = 'absent'`, `mentee_confirmed = false`) trong `ck_session_attendances` cho toàn bộ Mentee trong phòng. Hỗ trợ cập nhật (`updateSession`) và xóa buổi học (`deleteSession`).
- **Điểm danh 2 chiều & báo cáo buổi học (SES-02, SES-03, BR-09, BR-10):**
  - **Phía Mentor:** `completeSessionReport()` ghi nhận thời lượng thực tế (`actual_duration_minutes`), nội dung đã hướng dẫn (`guided_content`), kết quả đạt được, khó khăn gặp phải, chuyển trạng thái buổi học thành `'completed'` và đánh dấu `'present'`/`'absent'` cho từng Mentee.
  - **Phía Mentee:** `confirmAttendanceByMentee()` cho phép Mentee tự xác nhận tham gia độc lập (`mentee_confirmed = true`, lưu `mentee_confirmed_at`).
- **Quản lý ảnh minh chứng:** `uploadEvidence()` kiểm tra định dạng chỉ chấp nhận **JPG, JPEG, PNG** và dung lượng **tối đa 500KB** (`500 * 1024` bytes), giữ **tối đa 1 ảnh minh chứng/buổi** (xóa bản ghi cũ nếu tải lại), tải lên **Supabase Storage** bucket `session-evidences` theo đường dẫn `<sessionId>/<timestamp>_<fileName>` và lưu `publicUrl` cùng chú thích (`caption`) vào bảng `ck_session_evidences`.

### 4.4.7. Module Thông báo (`notifications`)

- **Thư viện và cơ chế hoạt động:** Kết hợp **`flutter_local_notifications` (`^18.0.1`)** với **Supabase Realtime** (`onPostgresChanges`). Khi người dùng đăng nhập và mở `StudentHomeScreen`, `NotificationService.subscribeToUser(userId, ...)` đăng ký một `RealtimeChannel` lắng nghe sự kiện `INSERT` trên bảng `public.notifications` theo điều kiện `user_id = eq.<userId>`. Khi có thông báo mới được ghi từ bất kỳ thiết bị nào, ứng dụng nhận payload thời gian thực, hiển thị thông báo trên thanh trạng thái Android qua `showLocalNotification()` và làm mới danh sách thông báo trong app.
- **Quyền hệ thống xin trên Android:**
  - Khai báo `<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>` trong `android/app/src/main/AndroidManifest.xml`.
  - Khi khởi tạo `NotificationService.initialize()` trong `main.dart`, gọi `androidImpl?.requestNotificationsPermission()` để xin quyền hiển thị thông báo trên Android 13 trở lên.
- **Các loại thông báo và tính năng chính:**

| Thành phần / Loại thông báo | Mô tả chi tiết |
| :--- | :--- |
| Kênh thông báo Android | ID: `tlu_peerlearn_channel` – Tên: `TLU PeerLearn Thông báo` – `Importance.high`, `Priority.high`. |
| `invitation` | Thông báo khi nhận được lời mời kết nối hoặc lời mời tham gia Phòng học tập. |
| `accepted` | Thông báo khi lời mời hoặc yêu cầu tham gia phòng được chấp nhận. |
| `joined` | Thông báo khi có thành viên mới tham gia vào phòng học. |
| `session` | Thông báo liên quan đến lịch buổi học mới hoặc cập nhật buổi học. |
| `general` | Các thông báo chung từ hệ thống. |
| Nhắc lịch học tự động | Hàm `checkUpcomingSessions(userId)` quét các buổi học của Mentee bắt đầu trong vòng **30 phút tới** để phát thông báo nhắc giờ học cục bộ. |
| Giao diện `NotificationsScreen` | Hiển thị danh sách thông báo theo thời gian mới nhất (giới hạn 50 bản ghi), chấm tròn & badge đếm số chưa đọc, kéo làm mới (pull-to-refresh), đánh dấu đã đọc từng mục (`markAsRead`) và "Đọc tất cả" (`markAllAsRead`). |

Bảng 4.2: Các loại thông báo và cấu hình kênh thông báo trong ứng dụng

### 4.4.8. Module Quản trị hệ thống (`admin`)

- **Thành phần mã nguồn:** `AdminRepository`, `AdminOverviewStats`, `AdminRoomSummary`, `AdminSessionAttendance`, `AdminSessionLog`, `AdminDashboardScreen`, `AdminSessionLogsScreen`.
- **Phân quyền truy cập:** Chỉ tài khoản có `role = 'admin'` mới được `GoRouter` điều hướng vào `/admin` và `/admin/sessions`; đồng thời chính sách RLS trên Supabase cấp quyền đọc tổng hợp cho Admin.
- **Thống kê tổng quan (`getOverviewStats()`):** Truy vấn số liệu theo thời gian thực từ `ck_program_registrations`, `ck_study_rooms` và `ck_tutoring_sessions` để tổng hợp 6 chỉ số: tổng số Mentor (`totalMentors`), tổng số Mentee (`totalMentees`), tổng số phòng học (`totalRooms`), số phòng đang mở (`activeRooms`), tổng số buổi học (`totalSessions`) và số buổi đã hoàn thành (`completedSessions`).
- **Giám sát danh sách phòng học (`getRooms()`):** Hiển thị toàn bộ phòng học kèm mã phòng, trạng thái mở/đóng, tên học phần (`ck_courses`) và Mentor phụ trách (`ck_profiles`).
- **Hậu kiểm nhật ký buổi học & minh chứng (`getSessionLogs()`):** Truy vấn kết hợp (`join`) giữa `ck_tutoring_sessions`, `ck_study_rooms`, `ck_profiles`, `ck_session_attendances` và `ck_session_evidences`, giúp Admin đối chiếu trực tiếp trạng thái điểm danh 2 chiều (Mentor đánh dấu vs Mentee xác nhận), xem nội dung đã hướng dẫn và kiểm tra hình ảnh minh chứng của từng buổi học.

## 4.5. Tích hợp cơ sở dữ liệu và API
Ứng dụng kết nối tới Supabase thông qua thư viện `supabase_flutter`, trong đó các thông số cấu hình (`SUPABASE_URL`, `SUPABASE_ANON_KEY`) được quản lý an toàn qua tệp `.env` bằng `flutter_dotenv`. Mọi thao tác truy vấn và cập nhật dữ liệu với PostgreSQL cũng như gọi API dịch vụ AI đều được thực hiện bất đồng bộ (`Future`, `async`/`await`), kết hợp khối `try-catch` để bắt và xử lý các ngoại lệ về mạng, hết phiên đăng nhập hoặc lỗi định dạng, đồng thời phản hồi kịp thời cho người dùng thông qua `SnackBar`.

## 4.6. Xử lý các vấn đề kỹ thuật
Trong quá trình phát triển, nhóm đã giải quyết các vấn đề kỹ thuật trọng tâm như sau:
- **Quản lý trạng thái tập trung:** Áp dụng `flutter_riverpod` (`Provider`, `FutureProvider`, `ConsumerWidget`) giúp tách biệt hoàn toàn logic xử lý dữ liệu khỏi giao diện, tự động cập nhật UI khi dữ liệu thay đổi và tránh tình trạng rebuild không cần thiết.
- **Kiểm tra dữ liệu đầu vào (Validation):** Toàn bộ biểu mẫu đăng nhập, đăng ký, tạo buổi học và tải tài liệu đều được kiểm tra tính hợp lệ (định dạng email, độ dài mật khẩu, định dạng `.pdf`/`.docx` và dung lượng tối đa 5MB) ngay tại tầng Client trước khi gửi yêu cầu lên máy chủ.
- **Nhắc lịch cục bộ tin cậy:** `NotificationService` được cấu hình để lên lịch thông báo trước giờ học ngay trên thiết bị, đảm bảo sinh viên vẫn nhận được nhắc nhở đúng thời điểm ngay cả khi không có kết nối mạng liên tục.

## 4.7. Giao diện các màn hình thực tế

Dưới đây là danh sách các màn hình thực tế đã hoàn thiện của ứng dụng TLU PeerLearn trên thiết bị Android (chèn ảnh chụp màn hình thực tế vào đúng từng vị trí khi xuất bản báo cáo PDF/Word):

- **Hình 4.1: Màn hình Đăng nhập và Đăng ký (`/login`, `/register`)**
  > *(Chèn ảnh chụp màn hình thực tế `LoginScreen` / `RegisterScreen`)*
  > Mô tả: Cho phép người dùng đăng nhập hoặc đăng ký tài khoản mới qua Supabase Auth, kiểm tra dữ liệu đầu vào trước khi gửi yêu cầu.

- **Hình 4.2: Màn hình Trang chủ Sinh viên (`/student`)**
  > *(Chèn ảnh chụp màn hình thực tế `StudentHomeScreen`)*
  > Mô tả: Hiển thị lời chào cá nhân hóa, tiến độ học tập, lối tắt tới các chức năng chính, danh sách phòng học và biểu tượng thông báo có huy hiệu (badge) số lượng chưa đọc.

- **Hình 4.3: Màn hình Hồ sơ cá nhân & Đăng ký vai trò học phần (`/profile`, `/registrations`)**
  > *(Chèn ảnh chụp màn hình thực tế `ProfileScreen` / `CourseRegistrationScreen`)*
  > Mô tả: Cho phép cập nhật thông tin cá nhân và đăng ký vai trò Mentor/Mentee kèm bảng chọn lịch rảnh 21 khung giờ (7 ngày × 3 buổi).

- **Hình 4.4: Màn hình Gợi ý kết nối Mentor – Mentee & Phòng học (`/rooms`)**
  > *(Chèn ảnh chụp màn hình thực tế `RoomMatchingScreen`)*
  > Mô tả: Hiển thị danh sách Mentor/Mentee gợi ý sắp xếp theo điểm tương thích, hỗ trợ tạo phòng học mới hoặc gửi lời mời kết nối.

- **Hình 4.5: Màn hình Chi tiết Phòng học – Tài liệu & Học liệu AI (`/rooms/:roomId`)**
  > *(Chèn ảnh chụp màn hình thực tế `StudyRoomDetailScreen` – Tab Tài liệu & AI)*
  > Mô tả: Quản lý kho tài liệu PDF/DOCX dùng chung, hộp thoại tạo Flashcard/Quiz bằng AI và màn hình Mentor duyệt/chỉnh sửa bản nháp trước khi xuất bản.

- **Hình 4.6: Màn hình Ôn tập Flashcard, Làm Quiz & Thống kê (`practice_stats`)**
  > *(Chèn ảnh chụp màn hình thực tế `FlashcardStudyScreen` / `QuizTakingScreen` / `QuizAnalyticsScreen`)*
  > Mô tả: Giao diện lật thẻ Flashcard đánh dấu đã nhớ, làm bài trắc nghiệm chấm điểm tự động và xem thống kê kết quả.

- **Hình 4.7: Màn hình Buổi học, Điểm danh 2 chiều & Thông báo (`sessions`, `notifications`)**
  > *(Chèn ảnh chụp màn hình thực tế `SessionDetailScreen` / `NotificationsScreen`)*
  > Mô tả: Lập lịch buổi học, Mentor điểm danh & tải ảnh minh chứng, Mentee xác nhận tham gia và danh sách thông báo thời gian thực.

- **Hình 4.8: Màn hình Dashboard Quản trị & Nhật ký buổi học (`/admin`, `/admin/sessions`)**
  > *(Chèn ảnh chụp màn hình thực tế `AdminDashboardScreen` / `AdminSessionLogsScreen`)*
  > Mô tả: Cung cấp số liệu tổng quan cho Admin và công cụ hậu kiểm nhật ký cùng hình ảnh minh chứng các buổi hỗ trợ học tập.

## 4.8. Một số đoạn mã nguồn quan trọng thực tế

### 4.8.1. Khởi tạo Supabase, NotificationService và ứng dụng (`lib/main.dart`)

```dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    dotenv.loadFromString(envString: '', isOptional: true);
  }

  final supabaseUrl = dotenv.maybeGet('SUPABASE_URL') ?? '';
  final supabaseAnonKey = dotenv.maybeGet('SUPABASE_ANON_KEY') ?? '';

  if (supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty) {
    await Supabase.initialize(
      url: supabaseUrl,
      publishableKey: supabaseAnonKey,
    );
  }

  await NotificationService.initialize();

  runApp(
    const ProviderScope(
      child: TluPeerLearnApp(),
    ),
  );
}
```

### 4.8.2. Kiểm tra phiên đăng nhập và điều hướng phân quyền (`lib/router/app_router.dart`)

```dart
final appRouterProvider = Provider<GoRouter>((ref) {
  final profileAsync = ref.watch(currentProfileProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final profile = profileAsync.value;
      final isAuthRoute = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      if (profile == null) {
        return isAuthRoute ? null : '/login';
      }

      if (isAuthRoute) {
        return profile.isAdmin ? '/admin' : '/student';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/register', builder: (context, state) => const RegisterScreen()),
      GoRoute(path: '/student', builder: (context, state) => const StudentHomeScreen()),
      GoRoute(path: '/admin', builder: (context, state) => const AdminDashboardScreen()),
      // ... các tuyến /admin/sessions, /profile, /registrations, /rooms, /rooms/:roomId
    ],
  );
});
```

### 4.8.3. Xác thực người dùng với Supabase Auth (`lib/features/auth_profile/data/auth_repository.dart`)

```dart
Future<AuthResponse> signUp({
  required String email,
  required String password,
  required String fullName,
  String? studentId,
}) async {
  final response = await _client.auth.signUp(
    email: email.trim(),
    password: password,
    data: {'full_name': fullName.trim()},
  );

  final user = response.user;
  if (user != null) {
    await _client.from('ck_profiles').upsert({
      'id': user.id,
      'email': email.trim(),
      'full_name': fullName.trim(),
      'student_id': studentId?.trim().isEmpty == true ? null : studentId?.trim(),
      'role': 'student',
    });
  }
  return response;
}
```

### 4.8.4. Xin quyền thông báo và lắng nghe Supabase Realtime (`lib/features/notifications/services/notification_service.dart`)

```dart
static Future<void> initialize() async {
  if (_initialized || kIsWeb) return;
  const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
  const initSettings = InitializationSettings(android: androidInit);
  await _localPlugin.initialize(initSettings);

  final androidImpl = _localPlugin.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();
  await androidImpl?.requestNotificationsPermission();
  _initialized = true;
}

void subscribeToUser(String userId, VoidCallback onNewNotification) {
  final client = _client;
  if (client == null) return;
  _channel?.unsubscribe();
  _channel = client
      .channel('public:notifications:$userId')
      .onPostgresChanges(
        event: PostgresChangeEvent.insert,
        schema: 'public',
        table: 'notifications',
        filter: PostgresChangeFilter(
          type: PostgresChangeFilterType.eq,
          column: 'user_id',
          value: userId,
        ),
        callback: (payload) {
          final record = payload.newRecord;
          final title = record['title'] as String? ?? 'Thông báo mới';
          final body = record['body'] as String? ?? '';
          showLocalNotification(title: title, body: body);
          onNewNotification();
        },
      )
      .subscribe();
}
```

### 4.8.5. Thuật toán tính điểm tương thích Mentor – Mentee (`lib/features/room_matching/utils/compatibility_scoring.dart`)

```dart
class CompatibilityScoring {
  static const timeWeight = 0.50;
  static const academicWeight = 0.30;
  static const capacityWeight = 0.20;

  static double calculate({
    required double timeScore,
    required double academicScore,
    required double capacityScore,
  }) => bounded(
    timeWeight * bounded(timeScore) +
        academicWeight * bounded(academicScore) +
        capacityWeight * bounded(capacityScore),
  );
}
```

### 4.8.6. Gọi Google Gemini API và ép kiểu JSON Schema (`supabase/functions/generate-learning-content/index.ts`)

```typescript
const isQuiz = contentType === "quiz";
const systemPrompt = `Bạn là trợ lý AI chuyên môn học tập của trường Đại học Thủy Lợi (TLU). Hãy tạo chính xác ${count} ${
  isQuiz ? "câu hỏi trắc nghiệm 4 lựa chọn (Quiz)" : "thẻ ghi nhớ (Flashcard)"
} từ tài liệu được cung cấp. Mức độ khó: ${difficulty}. Chủ đề: ${topic || "Toàn bộ"}. Toàn bộ câu hỏi, giải thích và nội dung phải bằng Tiếng Việt chuẩn.`;

const responseSchema = isQuiz
  ? {
      type: "OBJECT",
      properties: {
        questions: {
          type: "ARRAY",
          items: {
            type: "OBJECT",
            properties: {
              question_text: { type: "STRING" },
              options: { type: "ARRAY", items: { type: "STRING" } },
              correct_index: { type: "INTEGER" },
              explanation: { type: "STRING" },
              topic: { type: "STRING" },
            },
            required: ["question_text", "options", "correct_index"],
          },
        },
      },
      required: ["questions"],
    }
  : {
      type: "OBJECT",
      properties: {
        flashcards: {
          type: "ARRAY",
          items: {
            type: "OBJECT",
            properties: {
              front_text: { type: "STRING" },
              back_text: { type: "STRING" },
              explanation: { type: "STRING" },
              topic: { type: "STRING" },
            },
            required: ["front_text", "back_text"],
          },
        },
      },
      required: ["flashcards"],
    };

const endpoint = `https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent?key=${geminiApiKey}`;
```

## 4.9. Đánh giá chung kết quả đạt được

- **Ưu điểm:**
  - Giao diện hiện đại, đồng bộ theo Material Design, thích ứng tốt trên nhiều kích thước màn hình (`ResponsiveContainer`).
  - Kiến trúc hệ thống Client – BaaS – Edge Function – LLM API rõ ràng, bảo mật khóa API bằng Supabase Secrets và kiểm soát dữ liệu bằng RLS; mã nguồn tổ chức theo cấu trúc Feature-First dễ bảo trì.
  - Ứng dụng AI đúng trọng tâm (chỉ sinh học liệu ôn tập từ tài liệu thực tế), có bước Mentor kiểm duyệt (`draft` → `published`) và có cơ chế dự phòng `LocalAiFallbackGenerator`.
  - Thông báo thời gian thực kết hợp mượt mà giữa Supabase Realtime và `flutter_local_notifications`.
- **Điểm cần hoàn thiện thêm:**
  - Chưa hỗ trợ OCR cho tài liệu PDF dạng ảnh scan hoặc chữ viết tay.
  - Chưa tích hợp gọi video trực tuyến (Video Call) trực tiếp trong phòng học.

# CHƯƠNG 5. KẾT LUẬN VÀ HƯỚNG PHÁT TRIỂN

## 5.1. Kết quả đạt được
Sau thời gian nghiên cứu và triển khai, nhóm đã hoàn thành đề tài **"Xây dựng ứng dụng di động TLU PeerLearn - Hỗ trợ tổ chức hoạt động học tập cộng tác cho sinh viên"** với đầy đủ 8 module chức năng theo mục tiêu ban đầu (`auth_profile`, `room_matching`, `documents`, `ai_generator`, `practice_stats`, `sessions`, `notifications`, `admin`). Ứng dụng đã vận dụng hiệu quả các công nghệ hiện đại gồm Flutter, Dart, Riverpod, GoRouter, nền tảng Supabase (Auth, PostgreSQL với 20 bảng bảo mật bằng RLS, Storage) và dịch vụ AI LLM API, tạo nên một sản phẩm hoàn chỉnh có khả năng ứng dụng thực tiễn vào hoạt động hỗ trợ học tập tại Trường Đại học Thủy Lợi.

## 5.2. Hạn chế
Bên cạnh những kết quả đạt được, sản phẩm vẫn còn một số mặt hạn chế cần tiếp tục cải thiện. Thứ nhất, ứng dụng hiện mới vận hành ở quy mô dữ liệu nhóm lớp học phần, chưa có điều kiện thử nghiệm chịu tải với hàng nghìn người dùng truy cập đồng thời. Thứ hai, chức năng trích xuất văn bản chưa hỗ trợ nhận dạng ký tự quang học (OCR) đối với tài liệu PDF dạng ảnh scan hoặc chữ viết tay. Thứ ba, ứng dụng hiện hoạt động theo định hướng online-first, chưa hỗ trợ đồng bộ dữ liệu cục bộ (offline cache) khi mất mạng kéo dài.

## 5.3. Hướng phát triển
Trong thời gian tới, nhóm định hướng tiếp tục nâng cấp ứng dụng theo các hướng chính: bổ sung công nghệ nhận dạng ký tự quang học (OCR) cho tài liệu dạng ảnh; hoàn thiện trải nghiệm người dùng với chế độ giao diện tối (Dark Mode) và tối ưu hiệu ứng chuyển cảnh; đồng thời bổ sung cơ chế lưu trữ đệm cục bộ (offline-first) để sinh viên có thể xem trước tài liệu và ôn tập Flashcard ngay cả khi ngoại tuyến, hướng tới đóng gói phát hành trên Google Play Store và Apple App Store.

# TÀI LIỆU THAM KHẢO

Google Flutter Documentation – [https://docs.flutter.dev](https://docs.flutter.dev)

Dart Language Tour – [https://dart.dev/guides](https://dart.dev/guides)

Riverpod State Management Documentation – [https://riverpod.dev](https://riverpod.dev)

GoRouter Package Documentation – [https://pub.dev/packages/go_router](https://pub.dev/packages/go_router)

Supabase Flutter Documentation – [https://supabase.com/docs/reference/dart](https://supabase.com/docs/reference/dart)

# PHỤ LỤC

2. Danh sách hình ảnh giao diện (Chèn khi hoàn thiện bản Word/PDF)

Màn hình Đăng nhập / Đăng ký (/login, /register)

Màn hình Trang chủ Sinh viên (/student) & Hồ sơ (/profile)

Màn hình Gợi ý kết nối & Phòng học (/rooms, /rooms/:roomId)

Màn hình Tạo Flashcard/Quiz bằng AI & Làm bài ôn tập

Màn hình Dashboard Admin & Nhật ký buổi học (/admin, /admin/sessions)
