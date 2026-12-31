// ============================================================
// L05 · main.dart — จุดเริ่มของแอป
// ============================================================
import 'package:material_ui/material_ui.dart';

import 'demo/perf_demo.dart';
import 'practice/buggy_repair.dart';
import 'screens/add_room_screen.dart';
import 'screens/booking_screen.dart';
import 'screens/login_screen.dart';
import 'screens/room_list_screen.dart';
import 'theme/app_theme.dart';

// เลือกหน้า: แก้เลขบรรทัด 20 → Ctrl + S → กด R ใน terminal ที่รันแอป
//   1 = หน้า Login (ทำเสร็จใน L04)     4 = สาธิต children vs builder
//   2 = หน้าเพิ่มห้อง (ข้อ 1 · 2)        5 = แบบฝึกเสริม H1 หน้าจองห้อง
//   3 = หน้ารายการห้อง (ข้อ 3 · 4)       6 = แบบฝึกเสริม H2 หาบั๊ก
//   R ตัวใหญ่ = hot restart (เริ่มแอปใหม่) · r ตัวเล็กใช้ไม่ได้กับ kScreen
// ------------------------------------------------------------
const int kScreen = 3;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      // ให้หน้าจอกว้างไม่เกินมือถือ แม้เปิดใน Chrome จอใหญ่ (ไม่ต้องแก้)
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE9EDF3),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: child,
          ),
        ),
      ),
      home: switch (kScreen) {
        1 => const LoginScreen(),
        3 => const RoomListScreen(),
        4 => const PerfDemo(),
        5 => const BookingScreen(),
        6 => const BuggyRepairScreen(),
        _ => const AddRoomScreen(),
      },
    );
  }
}
