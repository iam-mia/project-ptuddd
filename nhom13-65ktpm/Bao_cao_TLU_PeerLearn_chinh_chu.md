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

Danh mục bảng biểu:

Bảng 1.1: Mục tiêu cụ thể của đề tài TLU PeerLearn

Bảng 2.1: Các thư viện chính sử dụng trong pubspec.yaml

Bảng 3.1: Danh sách các module chức năng thực tế của hệ thống

Bảng 3.2: Đặc tả các Use Case quan trọng

Bảng 3.3: Mô tả các thực thể/bảng dữ liệu chính trên Supabase

Bảng 4.1: Danh sách các tuyến điều hướng (go_router) trong ứng dụng

Bảng 5.1: Kịch bản kiểm thử chức năng (Test Cases)

Bảng 5.2: Tổng hợp kết quả kiểm thử

Danh mục sơ đồ / hình ảnh:

Hình 3.1: Biểu đồ Use Case tổng quát hệ thống TLU PeerLearn

Hình 3.2: Activity Diagram luồng tạo Flashcard/Quiz bằng AI

Hình 3.3: Sequence Diagram luồng kết nối Mentor – Mentee và tạo Phòng học

Hình 3.4: Sơ đồ ERD cơ sở dữ liệu Supabase

Hình 3.5: Sơ đồ điều hướng màn hình ứng dụng

Hình 4.1 – 4.6: Ảnh chụp giao diện các màn hình chính của ứng dụng (chèn khi xuất bản PDF/Word)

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

Ngoài phần mở đầu, kết luận và các tài liệu tham khảo, nội dung chính của báo cáo được tổ chức thành 6 chương với các nội dung cụ thể như sau:

Chương 1: Giới thiệu đề tài. Trình bày lý do lựa chọn đề tài, mục tiêu thực hiện, đối tượng và phạm vi nghiên cứu, phương pháp thực hiện cũng như bố cục tổng thể của báo cáo.

Chương 2: Cơ sở lý thuyết và công nghệ sử dụng. Trình bày các kiến thức nền tảng liên quan đến phát triển ứng dụng di động, ngôn ngữ Dart, framework Flutter và các công nghệ được sử dụng trong quá trình xây dựng hệ thống như Riverpod, GoRouter, Supabase, PostgreSQL và mô hình ngôn ngữ lớn (LLM).

Chương 3: Phân tích và thiết kế hệ thống. Phân tích yêu cầu chức năng, yêu cầu phi chức năng và nghiệp vụ của các đối tượng sử dụng. Đồng thời, trình bày các biểu đồ UML, thiết kế kiến trúc phần mềm, mô hình cơ sở dữ liệu, quy trình xử lý nghiệp vụ và thiết kế giao diện ứng dụng.

Chương 4: Xây dựng và triển khai ứng dụng. Trình bày quá trình hiện thực hóa hệ thống bằng Flutter và Supabase, cách tổ chức mã nguồn theo kiến trúc Feature-first, triển khai các module chức năng và tích hợp dịch vụ AI trong quá trình tạo học liệu ôn tập.

Chương 5: Kiểm thử và đánh giá hệ thống. Trình bày phương pháp kiểm thử, các kịch bản kiểm thử chức năng, kết quả thực nghiệm và đánh giá mức độ đáp ứng yêu cầu của ứng dụng.

Chương 6: Kết luận và hướng phát triển. Tổng kết những kết quả đạt được, đánh giá các hạn chế còn tồn tại và đề xuất những định hướng cải tiến, mở rộng hệ thống trong tương lai.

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

## 2.4. Các công nghệ và thư viện sử dụng thực tế

| Thư viện / Công nghệ | Phiên bản | Vai trò trong dự án |
| --- | --- | --- |
| flutter_riverpod | ^3.5.0 | Quản lý trạng thái (State Management) và Dependency Injection. |
| go_router | ^18.1.4 | Điều hướng màn hình, bảo vệ route theo trạng thái đăng nhập và phân quyền (redirect). |
| supabase_flutter | ^2.18.3 | Kết nối BaaS Supabase: Xác thực (Auth), Cơ sở dữ liệu PostgreSQL, Storage và Edge Functions. |
| flutter_dotenv | ^6.0.2 | Đọc biến môi trường (SUPABASE_URL, SUPABASE_ANON_KEY) từ tệp .env. |
| file_picker | ^13.4.1 | Chọn tệp tài liệu (PDF, DOCX) và ảnh minh chứng từ thiết bị. |
| http | ^1.6.0 | Gửi yêu cầu HTTP tới API / Edge Functions xử lý AI. |
| flutter_local_notifications | ^23.0.4 | Hiển thị thông báo cục bộ (nhắc lịch buổi học, thông báo hệ thống). |
| cupertino_icons | ^1.0.8 | Bộ icon phong cách iOS. |
| flutter_lints | ^6.0.0 | Kiểm tra chuẩn mực mã nguồn Dart/Flutter. |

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
| 7 | notifications | Khởi tạo và hiển thị thông báo cục bộ nhằm nhắc lịch học | Sinh viên |
| 8 | admin | Cung cấp Dashboard thống kê, theo dõi nhật ký và kiểm tra minh chứng buổi học | Admin |

### 3.2.1. Module quản lý tài khoản và hồ sơ (auth_profile)

Đây là module chịu trách nhiệm quản lý thông tin định danh và hồ sơ người dùng. Module cung cấp các chức năng đăng ký, đăng nhập, cập nhật thông tin cá nhân và đăng ký vai trò học tập theo từng học phần.

Thông tin tài khoản được xác thực thông qua Supabase Auth. Sau khi đăng nhập thành công, hệ thống xác định thông tin và quyền hạn của người dùng để điều hướng đến giao diện tương ứng.

### 3.2.2. Module kết nối và quản lý phòng học (room_matching)

Module này hỗ trợ hình thành các nhóm học tập thông qua việc kết nối Mentor và Mentee.

Dựa trên thông tin học phần và vai trò đăng ký, hệ thống cung cấp danh sách các đối tượng phù hợp để người dùng lựa chọn. Sinh viên có thể gửi lời mời kết nối hoặc tạo Phòng học tập mới. Những lời mời này được quản lý theo trạng thái xử lý, cho phép người nhận chấp nhận hoặc từ chối tham gia.

### 3.2.3. Module quản lý tài liệu (documents)

Module documents đảm nhiệm việc quản lý nguồn học liệu được chia sẻ trong từng Phòng học tập.

Người dùng có thể tải lên tài liệu định dạng PDF hoặc DOCX. Sau khi tải lên, tài liệu được lưu trữ và liên kết với phòng tương ứng. Nội dung văn bản từ tài liệu có thể được trích xuất để làm dữ liệu đầu vào cho chức năng tạo Flashcard và Quiz bằng AI.

### 3.2.4. Module tạo học liệu bằng AI (ai_generator)

Đây là một trong những module trọng tâm của hệ thống. Module cho phép tận dụng khả năng xử lý ngôn ngữ tự nhiên của mô hình AI để tự động xây dựng học liệu ôn tập.

Quy trình bắt đầu khi người dùng lựa chọn tài liệu trong Phòng học tập. Nội dung văn bản sau khi được trích xuất sẽ được gửi đến dịch vụ xử lý thông qua Edge Function và LLM API.

Kết quả trả về được chuẩn hóa theo cấu trúc JSON để ứng dụng có thể phân tích và lưu trữ thành các bộ Flashcard hoặc Quiz. Trước khi học liệu được phát hành, Mentor có thể kiểm tra và chỉnh sửa nhằm đảm bảo nội dung phù hợp với tài liệu gốc.

### 3.2.5. Module học tập và thống kê (practice_stats)

Module này cung cấp môi trường để sinh viên sử dụng các học liệu đã được phát hành.

Đối với Flashcard, người học có thể xem nội dung câu hỏi và đáp án nhằm ghi nhớ kiến thức. Đối với Quiz, người dùng thực hiện các câu hỏi trắc nghiệm và nhận kết quả chấm điểm tự động sau khi hoàn thành.

Kết quả học tập được lưu trữ để phục vụ việc thống kê và theo dõi tiến độ ôn tập của từng thành viên cũng như hoạt động chung của Phòng học tập.

### 3.2.6. Module quản lý buổi học (sessions)

Module sessions hỗ trợ Mentor tổ chức và quản lý các buổi học trực tiếp hoặc trực tuyến theo kế hoạch của phòng.

Mentor có thể tạo buổi học, thiết lập thời gian và thực hiện điểm danh các thành viên. Mentee được cung cấp chức năng tự xác nhận tham gia. Ngoài ra, Mentor có thể tải lên hình ảnh minh chứng để lưu lại thông tin về hoạt động học tập thực tế.

### 3.2.7. Module thông báo (notifications)

Module notifications sử dụng thư viện flutter_local_notifications để tạo và hiển thị thông báo cục bộ trên thiết bị di động.

Thông báo được sử dụng chủ yếu để nhắc nhở sinh viên về lịch học đã được thiết lập. Chức năng này giúp người dùng chủ động theo dõi kế hoạch và hạn chế tình trạng bỏ lỡ các buổi học.

### 3.2.8. Module quản trị hệ thống (admin)

Module admin cung cấp các chức năng dành riêng cho quản trị viên.

Thông qua Dashboard, Admin có thể theo dõi số liệu tổng quan và kiểm tra các hoạt động diễn ra trong hệ thống. Đặc biệt, chức năng hậu kiểm cho phép Admin xem nhật ký tổ chức buổi học và hình ảnh minh chứng do Mentor cung cấp.

Việc phân quyền truy cập được thực hiện nhằm đảm bảo các chức năng quản trị chỉ được sử dụng bởi tài khoản có thẩm quyền.

## 3.3. Biểu đồ Use Case

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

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

### 3.4.1. Kiến trúc tổng thể hệ thống (Client – BaaS – AI Service)

Hệ thống **TLU PeerLearn** được thiết kế theo mô hình **Client – BaaS (Backend as a Service)** kết hợp với dịch vụ **AI bên thứ ba**, giúp tối ưu chi phí vận hành, đảm bảo tính thời gian thực và mở rộng linh hoạt:

- **Tầng Client (Flutter Mobile App):** Ứng dụng di động đa nền tảng (Android/iOS) viết bằng Flutter/Dart. Chịu trách nhiệm hiển thị giao diện người dùng (UI), quản lý trạng thái cục bộ, xác thực phiên đăng nhập, lập lịch nhắc nhở cục bộ (`flutter_local_notifications`) và giao tiếp với Backend qua HTTPS/WSS.
- **Tầng Backend as a Service (Supabase):**
- **Supabase Auth:** Quản lý đăng ký, đăng nhập, phân quyền phiên làm việc bằng JWT (JSON Web Token).
- **Supabase PostgreSQL:** Lưu trữ toàn bộ dữ liệu nghiệp vụ có cấu trúc (20 bảng với tiền tố `ck_`) và áp dụng **Row Level Security (RLS)** để kiểm soát quyền truy cập dữ liệu ở mức từng dòng.
- **Supabase Storage:** Lưu trữ tệp tài liệu học tập (PDF, DOCX) và ảnh minh chứng buổi học.
- **Tầng Dịch vụ AI (AI Generation Service):** Tiếp nhận văn bản trích xuất từ tài liệu (PDF/DOCX) thông qua HTTP REST API để sinh tự động bộ câu hỏi trắc nghiệm (Quiz) và thẻ ghi nhớ (Flashcard) theo định dạng JSON có cấu trúc.

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
flowchart TB
    subgraph Client ["Tầng Client (Flutter Mobile App)"]
        UI["Presentation Layer<br/>(Screens, Widgets, GoRouter)"]
        State["State & Domain Layer<br/>(Riverpod Providers, Models)"]
        Data["Data Layer<br/>(Repositories, Services)"]
        LocalNotif["Local Notification<br/>(flutter_local_notifications)"]
        UI --> State --> Data
        State --> LocalNotif
    end

    subgraph BaaS ["Tầng Backend as a Service (Supabase)"]
        Auth["Supabase Auth (JWT)"]
        DB[("PostgreSQL Database<br/>(20 bảng + RLS Policies)")]
        Storage["Supabase Storage<br/>(Tài liệu & Ảnh minh chứng)"]
    end

    subgraph External ["Dịch vụ bên ngoài"]
        AI["AI LLM API<br/>(Sinh Flashcard & Quiz JSON)"]
    end

    Data <-->|"HTTPS / Auth"| Auth
    Data <-->|"PostgREST / Realtime"| DB
    Data <-->|"Upload / Download"| Storage
    Data <-->|"HTTP REST API"| AI
```

Hình 3.4: Kiến trúc tổng thể hệ thống TLU PeerLearn

### 3.4.2. Kiến trúc mã nguồn ứng dụng Flutter (Feature-First + Layered Architecture)

Bên trong ứng dụng Flutter (`tlu_peerlearn/lib/`), nhóm áp dụng kiến trúc **Feature-First** kết hợp phân tầng (**Layered Architecture**) để tách biệt rõ ràng giữa giao diện, logic nghiệp vụ và truy xuất dữ liệu:

1. **`core/` (Thành phần dùng chung):** Chứa cấu hình theme (`AppTheme`), các provider nền tảng (`supabase_provider.dart`) và các widget tái sử dụng (`GradientHeaderBanner`, `ResponsiveContainer`).
2. **`router/` (Điều hướng tập trung):** Sử dụng `go_router` (`app_router.dart`) để định nghĩa toàn bộ tuyến đường (routes) và cơ chế bảo vệ route (`redirect`) dựa trên trạng thái đăng nhập và vai trò (`student` / `admin`).
3. **`features/` (8 module nghiệp vụ độc lập):** Mỗi tính năng (`auth_profile`, `room_matching`, `documents`, `ai_generator`, `practice_stats`, `sessions`, `notifications`, `admin`) được tổ chức gọn gàng thành các tầng:
- **Presentation:** Các màn hình (`screens/`) và thành phần giao diện (`widgets/`) sử dụng `ConsumerWidget` / `ConsumerStatefulWidget` của Riverpod.
- **Domain / State:** Các lớp mô hình dữ liệu (`models/`) và các `Provider` / `FutureProvider` / `Notifier` quản lý trạng thái bất đồng bộ.
- **Data:** Các lớp `Repository` hoặc `Service` đóng gói toàn bộ lời gọi tới `SupabaseClient`, `SupabaseStorage` và `http` API.

## 3.5. Thiết kế quy trình xử lý

### Activity Diagram: Luồng tạo học liệu ôn tập bằng AI

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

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

Hình 3.2: Activity Diagram luồng tạo Flashcard/Quiz bằng AI

### Sequence Diagram: Luồng kết nối Mentor – Mentee

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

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

Hình 3.3: Sequence Diagram luồng kết nối Mentor – Mentee và tạo Phòng học

## 3.6. Thiết kế cơ sở dữ liệu

Hệ thống sử dụng hệ quản trị cơ sở dữ liệu quan hệ **PostgreSQL** trên nền tảng **Supabase**, gồm **20 bảng** (đặt tiền tố `ck_`) chia thành 5 nhóm nghiệp vụ chính. Toàn bộ khóa chính đều sử dụng kiểu `UUID` (tự sinh qua `uuid_generate_v4()`, riêng `ck_profiles.id` tham chiếu trực tiếp `auth.users(id)` của Supabase Auth).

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

Hình 3.6: Sơ đồ ERD cơ sở dữ liệu PostgreSQL trên Supabase

### 3.6.2. Đặc tả chi tiết các bảng dữ liệu

#### Nhóm 1: Tài khoản, Chương trình và Đăng ký học phần

1. **Bảng `ck_profiles`** – Lưu thông tin hồ sơ người dùng (Sinh viên và Admin):

| Tên cột | Kiểu dữ liệu | Khóa / Ràng buộc | Mô tả |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | PK, FK → `auth.users(id)` (`ON DELETE CASCADE`) | Mã định danh người dùng đồng bộ từ Supabase Auth |
| `email` | `TEXT` | `UNIQUE NOT NULL` | Email đăng nhập |
| `full_name` | `TEXT` | `NOT NULL` | Họ và tên |
| `student_id` | `TEXT` | `UNIQUE` | Mã số sinh viên |
| `faculty` | `TEXT` | Nullable | Khoa / Viện (ví dụ: CNTT) |
| `class_name` | `TEXT` | Nullable | Lớp sinh hoạt (ví dụ: 65KTPM) |
| `phone` | `TEXT` | Nullable | Số điện thoại liên hệ |
| `avatar_url` | `TEXT` | Nullable | Đường dẫn ảnh đại diện |
| `role` | `TEXT` | `NOT NULL DEFAULT 'student'`, `CHECK ('student', 'admin')` | Vai trò hệ thống |
| `created_at`, `updated_at` | `TIMESTAMPTZ` | `NOT NULL DEFAULT NOW()` | Thời điểm tạo và cập nhật |

2. **Bảng `ck_programs` & `ck_courses`** – Danh mục chương trình hỗ trợ và học phần:
- `ck_programs`: `id` (`UUID`, PK), `name` (`TEXT NOT NULL`), `description` (`TEXT`), `is_active` (`BOOLEAN DEFAULT TRUE`), `created_at` (`TIMESTAMPTZ`).
- `ck_courses`: `id` (`UUID`, PK), `program_id` (`UUID`, FK → `ck_programs(id)`), `code` (`TEXT UNIQUE NOT NULL` – mã học phần), `name` (`TEXT NOT NULL`), `credits` (`INTEGER DEFAULT 3`), `created_at` (`TIMESTAMPTZ`).

3. **Bảng `ck_program_registrations`** – Đăng ký làm Mentor hoặc Mentee theo từng học phần:

| Tên cột | Kiểu dữ liệu | Khóa / Ràng buộc | Mô tả |
| :--- | :--- | :--- | :--- |
| `id` | `UUID` | PK | Mã bản ghi đăng ký |
| `user_id` | `UUID` | FK → `ck_profiles(id)` `NOT NULL` | Sinh viên đăng ký |
| `course_id` | `UUID` | FK → `ck_courses(id)` `NOT NULL` | Học phần đăng ký (`UNIQUE(user_id, course_id)` – mỗi môn chỉ giữ 1 vai trò) |
| `role` | `TEXT` | `NOT NULL`, `CHECK ('mentor', 'mentee')` | Vai trò trong học phần |
| `course_grade` | `NUMERIC(4,2)` | Nullable | Điểm tổng kết môn (thang 10, dành cho Mentor) |
| `strengths_or_needs` | `TEXT` | Nullable | Thế mạnh (Mentor) hoặc khó khăn cần hỗ trợ (Mentee) |
| `max_mentees` | `INTEGER` | `DEFAULT 5` | Số lượng Mentee tối đa Mentor có thể nhận |
| `available_slots` | `INTEGER[]` | `NOT NULL DEFAULT '{}'` | Mảng khung giờ rảnh (0..20 tương ứng 7 ngày × 3 buổi) |

#### Nhóm 2: Phòng học tập và Ghép cặp (Matching)

4. **Bảng `ck_study_rooms`** – Quản lý phòng học tập:
- `id` (`UUID`, PK), `course_id` (`UUID`, FK → `ck_courses`), `mentor_id` (`UUID`, FK → `ck_profiles`), `name` (`TEXT NOT NULL`), `description` (`TEXT`), `room_code` (`TEXT UNIQUE NOT NULL`), `is_open` (`BOOLEAN DEFAULT TRUE`), `created_at` (`TIMESTAMPTZ`).
5. **Bảng `ck_room_members`** – Thành viên trong phòng học:
- `id` (`UUID`, PK), `room_id` (`UUID`, FK → `ck_study_rooms`), `user_id` (`UUID`, FK → `ck_profiles`), `role` (`CHECK ('mentor', 'mentee')`), `joined_at` (`TIMESTAMPTZ`), ràng buộc `UNIQUE(room_id, user_id)`.
6. **Bảng `ck_room_invitations`** – Lời mời từ Mentor hoặc yêu cầu xin vào phòng từ Mentee:
- `id` (`UUID`, PK), `room_id` (`UUID`, FK), `sender_id` (`UUID`, FK), `receiver_id` (`UUID`, FK), `type` (`CHECK ('invite', 'request')`), `status` (`DEFAULT 'pending'`, `CHECK ('pending', 'accepted', 'rejected')`).

#### Nhóm 3: Tài liệu và Học liệu sinh bởi AI

7. **Bảng `ck_documents`** – Lưu metadata tài liệu tải lên Supabase Storage:
- `id` (`UUID`, PK), `room_id` (`UUID`, FK), `file_name` (`TEXT NOT NULL`), `file_url` (`TEXT NOT NULL`), `file_type` (`CHECK ('pdf', 'docx')`), `file_size` (`BIGINT CHECK (file_size <= 5242880)` – giới hạn tối đa 5MB), `topic` (`TEXT`), `uploaded_by` (`UUID`, FK → `ck_profiles`), `uploaded_at` (`TIMESTAMPTZ`).
8. **Bảng `ck_generated_sets` & `ck_generated_set_documents`** – Bộ học liệu AI và liên kết tài liệu nguồn:
- `ck_generated_sets`: `id` (`UUID`, PK), `room_id` (`UUID`, FK), `created_by` (`UUID`, FK), `title` (`TEXT NOT NULL`), `content_type` (`CHECK ('flashcard', 'quiz')`), `difficulty` (`CHECK ('basic', 'medium', 'advanced')`), `topic` (`TEXT`), `status` (`DEFAULT 'draft'`, `CHECK ('draft', 'published')` – Mentor duyệt trước khi xuất bản), `version` (`INTEGER DEFAULT 1`), `created_at`, `published_at`.
- `ck_generated_set_documents`: Bảng trung gian N-N (`set_id`, `document_id`, `PRIMARY KEY (set_id, document_id)`).
9. **Bảng `ck_flashcards`, `ck_quizzes`, `ck_questions`** – Nội dung chi tiết Flashcard và Quiz:
- `ck_flashcards`: `id` (`UUID`, PK), `set_id` (`UUID`, FK → `ck_generated_sets`), `front_text`, `back_text`, `explanation`, `topic`, `difficulty`, `order_index` (`INTEGER`).
- `ck_quizzes`: `id` (`UUID`, PK), `set_id` (`UUID UNIQUE`, FK → `ck_generated_sets`), `time_limit_minutes` (`INTEGER DEFAULT 15`), `total_questions` (`INTEGER DEFAULT 0`).
- `ck_questions`: `id` (`UUID`, PK), `quiz_id` (`UUID`, FK → `ck_quizzes`), `question_text` (`TEXT NOT NULL`), `options` (`JSONB NOT NULL` – mảng 4 phương án), `correct_index` (`INTEGER CHECK (0..3)`), `explanation`, `order_index`.

#### Nhóm 4: Luyện tập và Thống kê tiến độ

10. **Bảng `ck_quiz_attempts` & `ck_attempt_answers`** – Lịch sử làm bài trắc nghiệm:
- `ck_quiz_attempts`: `id` (`UUID`, PK), `quiz_id` (`UUID`, FK), `user_id` (`UUID`, FK), `score` (`NUMERIC(4,2) NOT NULL`), `correct_count` (`INTEGER`), `total_count` (`INTEGER`), `submitted_at` (`TIMESTAMPTZ`).
- `ck_attempt_answers`: `id` (`UUID`, PK), `attempt_id` (`UUID`, FK → `ck_quiz_attempts`), `question_id` (`UUID`, FK → `ck_questions`), `selected_index` (`INTEGER`), `is_correct` (`BOOLEAN`).
11. **Bảng `ck_flashcard_progress`** – Theo dõi trạng thái ghi nhớ từng thẻ của sinh viên:
- `id` (`UUID`, PK), `user_id` (`UUID`, FK), `flashcard_id` (`UUID`, FK), `is_remembered` (`BOOLEAN DEFAULT FALSE`), `updated_at` (`TIMESTAMPTZ`), ràng buộc `UNIQUE(user_id, flashcard_id)`.

#### Nhóm 5: Kế hoạch, Buổi học, Điểm danh và Minh chứng

12. **Bảng `ck_learning_plans`** – Kế hoạch học tập của phòng: `id`, `room_id` (FK), `planned_sessions` (`INTEGER DEFAULT 1`), `description`, `created_at`.
13. **Bảng `ck_tutoring_sessions`** – Quản lý lịch và nội dung buổi học:
- `id` (`UUID`, PK), `room_id` (`UUID`, FK), `mentor_id` (`UUID`, FK), `title` (`TEXT NOT NULL`), `scheduled_start` (`TIMESTAMPTZ`), `scheduled_end` (`TIMESTAMPTZ`), `mode` (`CHECK ('offline', 'online')`), `location_or_link`, `planned_content`, `actual_duration_minutes`, `guided_content`, `outcomes`, `issues`, `status` (`DEFAULT 'scheduled'`, `CHECK ('scheduled', 'completed', 'cancelled')`).
14. **Bảng `ck_session_attendances` & `ck_session_evidences`** – Điểm danh 2 chiều và ảnh minh chứng:
- `ck_session_attendances`: `id`, `session_id` (FK), `mentee_id` (FK), `mentor_marked_status` (`CHECK ('present', 'absent')`), `mentee_confirmed` (`BOOLEAN DEFAULT FALSE`), `mentee_confirmed_at` (`TIMESTAMPTZ`), ràng buộc `UNIQUE(session_id, mentee_id)`.
- `ck_session_evidences`: `id`, `session_id` (FK), `image_url` (`TEXT NOT NULL`), `caption`, `uploaded_at` (`TIMESTAMPTZ`).

### 3.6.3. Bảo mật dữ liệu với Row Level Security (RLS)

Toàn bộ các bảng trên PostgreSQL đều bật cơ chế **RLS (Row Level Security)** của Supabase. Quyền truy cập được kiểm soát chặt chẽ dựa trên `auth.uid()`:

- Sinh viên chỉ có thể chỉnh sửa hồ sơ cá nhân (`ck_profiles`), đăng ký học phần của chính mình (`ck_program_registrations`), và chỉ xem được tài liệu/học liệu/buổi học thuộc các phòng mà mình là thành viên (`ck_room_members`).
- Chỉ Mentor của phòng mới có quyền tạo/sửa buổi học, điểm danh (`mentor_marked_status`) và duyệt xuất bản học liệu AI (`status = 'published'`).
- Chỉ Mentee mới có quyền tự xác nhận tham gia buổi học (`mentee_confirmed`).
- Tài khoản có `role = 'admin'` có quyền truy vấn tổng hợp toàn hệ thống để phục vụ thống kê và hậu kiểm minh chứng.

## 3.7. Thiết kế giao diện

Ứng dụng thiết kế theo phong cách Material Design hiện đại, sử dụng bảng màu thống nhất trong `AppTheme.lightTheme` và widget dùng chung `GradientHeaderBanner`, `ResponsiveContainer`.

[SƠ ĐỒ MINH HỌA – CẦN KẾT XUẤT THÀNH HÌNH VÀ CHÈN VÀO VỊ TRÍ NÀY]

```mermaid
flowchart LR
    Login[/login] -->|Sinh viên| Student[/student]
    Login -->|Admin| Admin[/admin]
    Login --> Register[/register]
    Student --> Profile[/profile]
    Student --> Reg[/registrations]
    Student --> Rooms[/rooms]
    Rooms --> RoomDetail[/rooms/:roomId]
    Admin --> AdminSessions[/admin/sessions]
```

Hình 3.7: Sơ đồ điều hướng màn hình ứng dụng

# CHƯƠNG 4. XÂY DỰNG VÀ TRIỂN KHAI ỨNG DỤNG VỚI FLUTTER

## 4.1. Môi trường phát triển

Ngôn ngữ lập trình: Dart SDK ^3.13.2

Framework: Flutter

IDE: Visual Studio Code / Android Studio

Backend as a Service: Supabase (Auth, PostgreSQL, Storage, Edge Functions)

Thiết bị kiểm thử: Thiết bị Android thực tế.

## 4.2. Cấu trúc source code

Mã nguồn trong tlu_peerlearn/lib/ được tổ chức theo kiến trúc Feature-first, tách biệt rõ tầng data, domain, presentation:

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

## 4.4. Xây dựng chức năng

Module `auth_profile`: Xác thực qua Supabase.instance.client.auth, lưu và cập nhật hồ sơ sinh viên, quản lý danh sách đăng ký học phần (ProgramRegistration).

Module `room_matching`: RoomMatchingRepository thực hiện truy vấn và tính toán độ phù hợp giữa Mentor và Mentee theo học phần và lịch rảnh, hỗ trợ tạo phòng học và gửi/nhận lời mời.

Module `documents` & `ai_generator`: Sử dụng file_picker chọn tệp PDF/DOCX, tải lên Supabase Storage, trích xuất nội dung văn bản và gửi qua http tới AI API để sinh Flashcard/Quiz, sau đó cho phép Mentor kiểm duyệt trước khi lưu.

Module `practice_stats`: Cung cấp giao diện lật thẻ Flashcard, làm bài trắc nghiệm có chấm điểm tự động và hiển thị biểu đồ/chỉ số thống kê kết quả.

Module `sessions` & `notifications`: Quản lý lịch buổi học, điểm danh, tải ảnh minh chứng và lên lịch nhắc nhở cục bộ qua flutter_local_notifications.

Module `admin`: Hiển thị số liệu tổng hợp toàn hệ thống và danh sách nhật ký buổi học kèm minh chứng để Admin kiểm tra.

## 4.5. Tích hợp cơ sở dữ liệu và API

Kết nối Supabase thông qua supabase_flutter và cấu hình bảo mật bằng .env (SUPABASE_URL, SUPABASE_ANON_KEY).

Mọi thao tác đọc/ghi dữ liệu đều thực hiện bất đồng bộ (Future, async/await), có khối try-catch xử lý ngoại lệ mạng/xác thực và hiển thị thông báo thân thiện (SnackBar) cho người dùng.

## 4.6. Xử lý các vấn đề kỹ thuật

Quản lý trạng thái: Sử dụng flutter_riverpod (Provider, FutureProvider, ConsumerWidget) giúp tách biệt logic dữ liệu khỏi UI và tự động cập nhật giao diện khi dữ liệu thay đổi.

Kiểm tra dữ liệu đầu vào: Validate form đăng nhập, đăng ký, dung lượng/định dạng tệp tải lên trước khi gửi lên server.

Thông báo cục bộ: Cấu hình NotificationService để nhắc lịch học đúng thời điểm mà không phụ thuộc hoàn toàn vào kết nối mạng liên tục.

# CHƯƠNG 5. KIỂM THỬ VÀ ĐÁNH GIÁ ỨNG DỤNG

## 5.1. Mục tiêu kiểm thử

Quá trình kiểm thử nhằm đảm bảo các chức năng của TLU PeerLearn hoạt động đúng theo yêu cầu nghiệp vụ, giao diện hiển thị chuẩn xác trên nhiều kích thước màn hình, dữ liệu đồng bộ an toàn với Supabase và xử lý tốt các trường hợp ngoại lệ.

## 5.2. Các phương pháp kiểm thử

Kiểm thử giao diện (UI Testing): Kiểm tra bố cục, font chữ, màu sắc, khả năng cuộn và tính Responsive trên trình giả lập Android.

Kiểm thử chức năng (Functional Testing): Kiểm tra từng luồng nghiệp vụ từ đăng nhập, đăng ký Mentor/Mentee, matching, upload tài liệu, tạo Quiz AI đến điểm danh và Admin.

Kiểm thử dữ liệu (Data Validation Testing): Kiểm tra các trường hợp nhập thiếu thông tin, sai định dạng email/mật khẩu, tải tệp vượt quá giới hạn.

Kiểm thử trên thiết bị / trình giả lập: Chạy trực tiếp ứng dụng ở chế độ Debug/Release để đánh giá độ mượt và tốc độ phản hồi.

## 5.3. Kịch bản kiểm thử

| STT | Chức năng | Dữ liệu đầu vào | Kết quả mong đợi | Trạng thái |
| --- | --- | --- | --- | --- |
| 1 | Đăng nhập | Tài khoản sinh viên hợp lệ | Đăng nhập thành công, chuyển tới /student | Đạt |
| 2 | Đăng nhập | Sai mật khẩu hoặc email | Hiển thị thông báo lỗi, giữ nguyên màn hình | Đạt |
| 3 | Phân quyền Admin | Tài khoản có role Admin | Tự động điều hướng tới /admin | Đạt |
| 4 | Đăng ký Mentor/Mentee | Chọn học phần, vai trò, lịch rảnh | Lưu đăng ký thành công vào Supabase | Đạt |
| 5 | Gợi ý Matching & Tạo phòng | Học phần đã đăng ký | Hiển thị danh sách gợi ý phù hợp, tạo phòng thành công | Đạt |
| 6 | Tải tài liệu & Tạo Quiz AI | Tệp PDF/DOCX hợp lệ (≤ 5MB) | Trích xuất text, AI sinh Flashcard/Quiz để Mentor duyệt | Đạt |
| 7 | Làm bài Quiz & Thống kê | Chọn đáp án và nộp bài | Chấm điểm tự động, lưu kết quả và cập nhật thống kê | Đạt |
| 8 | Điểm danh & Minh chứng | Tạo buổi học, chọn ảnh minh chứng | Lưu trạng thái điểm danh và ảnh lên Storage | Đạt |

## 5.4. Kết quả kiểm thử

Tổng số kịch bản kiểm thử chức năng chính: 8 kịch bản cốt lõi.

Số kịch bản đạt: 8/8 (100% các luồng chính hoạt động ổn định).

Hình ảnh minh họa kết quả: (Chèn ảnh chụp màn hình kết quả chạy thực tế từ thiết bị/emulator khi xuất bản báo cáo).

## 5.5. Đánh giá ứng dụng

Ưu điểm:

Giao diện hiện đại, đồng bộ theo Material Design, dễ sử dụng cho sinh viên.

Kiến trúc Feature-first kết hợp Riverpod và GoRouter giúp mã nguồn sạch sẽ, dễ bảo trì và mở rộng.

Ứng dụng AI đúng trọng tâm (chỉ sinh học liệu ôn tập từ tài liệu thực tế), có bước kiểm duyệt của Mentor nên đảm bảo chất lượng kiến thức.

Hạn chế:

Chưa hỗ trợ OCR cho tài liệu PDF dạng ảnh scan hoặc chữ viết tay.

Chưa tích hợp gọi video trực tuyến (Video Call) trực tiếp trong phòng học.

# CHƯƠNG 6. KẾT LUẬN VÀ HƯỚNG PHÁT TRIỂN

## 6.1. Kết quả đạt được

Hoàn thành đầy đủ 8 module chức năng theo mục tiêu đề ra (auth_profile, room_matching, documents, ai_generator, practice_stats, sessions, notifications, admin).

Áp dụng thành công các công nghệ hiện đại: Flutter, Dart, Riverpod, GoRouter, Supabase và LLM API.

Xây dựng được một sản phẩm hoàn chỉnh phục vụ thiết thực cho hoạt động hỗ trợ học tập giữa sinh viên tại Trường Đại học Thủy Lợi.

## 6.2. Hạn chế

Bộ dữ liệu kiểm thử hiện tại ở quy mô nhóm lớp, chưa thử nghiệm chịu tải với hàng nghìn người dùng đồng thời.

Một số tính năng nâng cao như nhắc lịch qua Push Notification (FCM) khi tắt ứng dụng hoàn toàn chưa được triển khai (hiện dùng Local Notifications).

## 6.3. Hướng phát triển

Bổ sung chức năng mới: Tích hợp Firebase Cloud Messaging (FCM) để gửi thông báo đẩy thời gian thực; hỗ trợ OCR cho tài liệu ảnh.

Cải thiện UI/UX: Bổ sung chế độ Dark Mode, tối ưu hóa hiệu ứng chuyển cảnh.

Tối ưu hiệu năng & bảo mật: Bổ sung caching dữ liệu cục bộ (offline-first), tăng cường kiểm thử tự động (Unit Test, Widget Test).

Phát hành: Đóng gói bản build phát hành trên Google Play Store và Apple App Store.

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
