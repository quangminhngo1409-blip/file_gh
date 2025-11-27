import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard Demo',
      debugShowCheckedModeBanner: false,
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Demo")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thông tin sinh viên
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // CircleAvatar(

                        //   radius: 80,
                        //   backgroundColor: Colors.grey [200],
                        //   backgroundImage: CachedNetworkImageProvider(
                        //    "https://photo2.tinhte.vn/data/attachment-files/2022/08/6105924_cover-pexel-tinhte.jpg",
                        //    )
                        // ),
                        ClipOval(
                          child: CachedNetworkImage(
                            imageUrl:
                                // "https://photo2.tinhte.vn/data/attachment-files/2022/08/6105924_cover-pexel-tinhte.jpg",
                                // "https://sb.tinhte.vn/2022/08/6105924_cover-pexel-tinhte.jpg",
                                "https://vcdn1-giaitri.vnecdn.net/2024/02/14/phanmanhquynh1-1707882743-1707-4804-8525-1707883509.jpg?w=500&h=300&q=100&dpr=1&fit=crop&s=nKHQR_KLOfHxU_NPr-_LQA",
                            width: 80,
                            height: 80,
                            memCacheWidth: 80,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 10),
                        const Text(
                          "NGÔ QUANG MINH",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        buildInfoRow("MSSV", "25103100203"),

                        buildInfoRow("Lớp học", "DHTI19A4HN"),
                        buildInfoRow("Khóa học", "2025 - 2029"),
                        buildInfoRow("Ngành", "Công nghệ thông tin"),
                      ],
                    ),
                  ),
                ),

                // Các ô nhắc nhở, lịch học, lịch thi
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: buildSmallCard(
                              title: "Nhắc nhở mới",
                              value: "0",
                              color: Colors.white,
                              icon: Icons.notifications,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: buildSmallCard(
                              title: "Lịch học trong tuần",
                              value: "5",
                              color: Colors.lightBlue.shade50,
                              icon: Icons.calendar_today,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: buildSmallCard(
                              title: "Lịch thi trong tuần",
                              value: "0",
                              color: Colors.orange.shade50,
                              icon: Icons.assignment,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 12,
              
              children: [
                Expanded(
                  child: buildFeatureCard(Icons.file_copy, "Đề xuất biểu mẫu"),
                ),
                Expanded(
                  child: buildFeatureCard(
                    Icons.notifications_active,
                    "Nhắc nhở",
                  ),
                ),
                Expanded(
                  child: buildFeatureCard(Icons.bar_chart, "Kết quả học tập"),
                ),
                Expanded(
                  child: buildFeatureCard(
                    Icons.calendar_month,
                    "Lịch theo tuần",
                  ),
                ),
                Expanded(
                  child: buildFeatureCard(Icons.timeline, "Lịch theo tiến độ"),
                ),
                Expanded(
                  child: buildFeatureCard(
                    Icons.attach_money,
                    "Tra cứu công nợ",
                  ),
                ),
                Expanded(
                  child: buildFeatureCard(
                    Icons.payment,
                    "Thanh toán trực tuyến",
                  ),
                ),
                Expanded(
                  child: buildFeatureCard(Icons.receipt, "Phiếu thu tổng hợp"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Ô thông tin sinh viên
  static Widget buildInfoRow(String label, String value) {
    return Row(
      children: [
        Text(
          "$label: ",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 13))),
      ],
    );
  }

  // Ô nhắc nhở / lịch học / lịch thi
  static Widget buildSmallCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  // Ô chức năng ở dòng dưới
  static Widget buildFeatureCard(IconData icon, String title) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28, color: Colors.blue),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
