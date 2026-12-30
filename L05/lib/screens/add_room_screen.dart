// L05 · screens/add_room_screen.dart — หน้าเพิ่มห้องประชุม (ข้อ 1 · 2)
// ก่อนเริ่ม: main.dart บรรทัด 20 kScreen = 2 → Ctrl + S → R
import 'package:material_ui/material_ui.dart';

import '../models/room.dart';
import '../widgets/labeled_field.dart';

class AddRoomScreen extends StatefulWidget {
  const AddRoomScreen({super.key});

  @override
  State<AddRoomScreen> createState() => _AddRoomScreenState();
}

class _AddRoomScreenState extends State<AddRoomScreen> {
  final List<Room> _rooms = []; // ห้องที่บันทึกแล้ว
  final _nameCtrl = TextEditingController();
  final _capacityCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  // TODO 1.2 สร้าง _formKey — พิมพ์ใต้บรรทัดนี้

  @override
  void dispose() {
    _nameCtrl.dispose();
    _capacityCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  // TODO 1.1 ฟังก์ชันตรวจชื่อห้อง — พิมพ์ใต้บรรทัดนี้

  // ข้อ 2 เขียนเอง: ฟังก์ชันตรวจช่องที่นั่ง และช่องราคา

  // TODO 1.4 ฟังก์ชัน _save — พิมพ์ใต้บรรทัดนี้

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มห้องประชุม')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TODO 1.3 ใส่ Form ไว้ด้านนอก Column ถัดไป
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LabeledField(
                  label: 'ชื่อห้อง',
                  child: TextFormField(
                    controller: _nameCtrl,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      hintText: 'เช่น ห้องประชุมชั้น 3 (A301)',
                    ),
                    // TODO 1.1 ใส่ validator ให้ช่องชื่อห้อง — พิมพ์ใต้บรรทัดนี้
                  ),
                ),
                const SizedBox(height: 16),
                LabeledField(
                  label: 'จำนวนที่นั่ง',
                  child: TextFormField(
                    controller: _capacityCtrl,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(hintText: 'เช่น 20'),
                    // ข้อ 2 ใส่ validator ช่องที่นั่ง
                  ),
                ),
                const SizedBox(height: 16),
                LabeledField(
                  label: 'ราคาต่อชั่วโมง',
                  child: TextFormField(
                    controller: _priceCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'เช่น 150.00',
                      suffixText: 'บาท/ชม.',
                    ),
                    // ข้อ 2 ใส่ validator ช่องราคา
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {}, // TODO 1.4 เปลี่ยนเป็น _save
                  child: const Text('บันทึกห้องประชุม'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text('บันทึกแล้ว ${_rooms.length} ห้อง'),
            const Divider(height: 20),
            Expanded(
              child: ListView(
                children: [
                  for (final room in _rooms)
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.meeting_room_outlined),
                      title: Text(room.name),
                      subtitle: Text(
                        '${room.capacity} ที่นั่ง · ${room.pricePerHour} บาท/ชม.',
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
