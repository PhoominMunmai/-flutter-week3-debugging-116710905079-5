import 'package:flutter/material.dart';

// LEVEL 4 — UNIVERSITY DASHBOARD
// Intentionally poor colors, mismatched icon, missing cards, and bad spacing.
class Challenge4DashboardApp extends StatelessWidget {
  const Challenge4DashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade50, // เปลี่ยนจากสีเขียวเป็นสีขาว/เทาอ่อน
        appBar: AppBar(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          title: const Text('University Dashboard'),
          centerTitle: true, // จัดหัวข้อให้อยู่กึ่งกลาง
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20), // Outer padding 20 px
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // จัดชิดซ้าย
              children: [
                const Text(
                  'Welcome, Student!',
                  style: TextStyle(
                    fontSize: 22, // 22 px
                    fontWeight: FontWeight.bold, // ตัวหนา
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Choose a service',
                  style: TextStyle(
                    fontSize: 15, // 14–16 px
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 20),
                // การ์ดบริการทั้ง 4 อัน
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.indigo.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.book, size: 30, color: Colors.indigo),
                            SizedBox(height: 8),
                            Text(
                              'Courses',
                              style: TextStyle(
                                fontSize: 13, // 12–14 px
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.indigo.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_month,
                                size: 30, color: Colors.indigo),
                            SizedBox(height: 8),
                            Text(
                              'Schedule',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.indigo.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.assignment,
                                size: 30,
                                color: Colors.indigo), // แก้จากแดงเป็น indigo
                            SizedBox(height: 8),
                            Text(
                              'Tasks',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.indigo.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.notifications,
                                size: 30, color: Colors.indigo),
                            SizedBox(height: 8),
                            Text(
                              'Notices',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // การ์ดประกาศโทนอ่อนอ่านง่าย
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.indigo.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.indigo, size: 22),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Today: 2 upcoming classes',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // ปุ่มทั้งสองสไตล์เดียวกัน สีตัวอักษรตัดกับพื้นหลังชัดเจน
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Explore'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.indigo,
                          side: const BorderSide(color: Colors.indigo),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('Profile'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
