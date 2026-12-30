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
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _capacityCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  // TODO 1.1 ฟังก์ชันตรวจชื่อห้อง — พิมพ์ใต้บรรทัดนี้
  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกขื่อห้อง';
    }
    return null;
  }

  // ข้อ 2 เขียนเอง: ฟังก์ชันตรวจช่องที่นั่ง และช่องราคา
  String? _validateCapacity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกจำนวนที่นั่ง';
    }
    final n = int.tryParse(value.trim());
    if (n == null) {
      return 'กรอกเป็นตัวเลขจำนวนเต็มเท่านั้น';
    }
    if (n < 1 || n > 100) {
      return 'จำนวนที่นั่งต้องอยู่ระหว่าง 1 ถึง 100';
    }
    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกราคาต่อชั่วโมง';
    }
    final p = double.tryParse(value.trim());
    if (p == null) {
      return 'กรอกราคาเป็นตัวเลขเท่านั้น';
    }
    if (p <= 10 || p > 2000) {
      return 'ราคาต้องมากกว่า 0 และไม่เกิน 2,000 บาท';
    }
    return null;
  }

  // TODO 1.4 ฟังก์ชัน _save — พิมพ์ใต้บรรทัดนี้
  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final room = Room(
      name: _nameCtrl.text.trim(),
      capacity: int.parse(_capacityCtrl.text.trim()),
      pricePerHour: double.parse(_priceCtrl.text.trim()),
    );
    setState(() => _rooms.add(room));
    _nameCtrl.clear();
    _capacityCtrl.clear();
    _priceCtrl.clear();
    _formKey.currentState!.reset();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('บันทึก ${room.name} แล้ว')));
  }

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
            Form(
              key: _formKey,
              child: Column(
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
                      validator: _validateName,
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
                      validator: _validateCapacity,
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
                      validator: _validatePrice,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _save, // TODO 1.4 เปลี่ยนเป็น _save
                    child: const Text('บันทึกห้องประชุม'),
                  ),
                ],
              ),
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
