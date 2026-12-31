// L05 · screens/room_list_screen.dart — หน้ารายการห้องประชุม (ข้อ 3 · 4)
// ก่อนเริ่ม: main.dart บรรทัด 20 kScreen = 3 → Ctrl + S → R
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';
import '../data/rooms_data.dart';
import '../models/room.dart';
import '../widgets/room_card.dart';

class RoomListScreen extends StatefulWidget {
  const RoomListScreen({super.key});

  @override
  State<RoomListScreen> createState() => _RoomListScreenState();
}

class _RoomListScreenState extends State<RoomListScreen> {
  final List<Room> _rooms = kRooms; // ข้อมูลจริง 24 ห้อง — ห้ามแก้
  final _searchCtrl = TextEditingController();
  String _keyword = ''; // คำค้นล่าสุด (พิมพ์แล้วเปลี่ยนทันที)

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ข้อ 4 เขียนเอง: เลือกเฉพาะห้องที่ตรงกับคำค้น
  List<Room> get _visibleRooms {
    final k = _keyword.trim().toLowerCase();
    if (k.isEmpty) return _rooms;
    return _rooms
        .where(
          (r) =>
              r.name.toLowerCase().contains(k) ||
              r.building.toLowerCase().contains(k),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final rooms = _visibleRooms;
    return Scaffold(
      appBar: AppBar(title: const Text('ห้องประชุม')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: _searchCtrl,
              decoration: const InputDecoration(
                hintText: 'ค้นหาชื่อห้องหรืออาคาร',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _keyword = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(
              'ทั้งหมด ${_rooms.length} ห้อง', // ข้อ 4 ข้อความบอกจำนวนห้อง
              style: AppText.subtitle,
            ),
          ),
          // TODO 3.1 แทนบรรทัดถัดไปด้วย Expanded(child: _list(rooms))
          Expanded(child: _list(rooms)),
        ],
      ),
    );
  }

  // TODO 3.2 ListView.builder · 3.3 แตะการ์ด · ข้อ 4 ข้อความเมื่อค้นไม่พบ
  Widget _list(List<Room> rooms) {
    return ListView.builder(
      itemCount: rooms.length,
      itemBuilder: (context, index) {
        final room = rooms[index];
        return RoomCard(
          room: room,
          onTap: () {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text('แถวที่ $index ${room.name}')),
              );
          },
        );
      },
    );
  }
}
