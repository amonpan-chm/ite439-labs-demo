// L05 · widgets/room_card.dart — การ์ดห้อง 1 ใบ (ให้มาแล้ว ไม่ต้องแก้)
// ข้อ 3 เรียกใช้ใน ListView.builder: 1 แถว = RoomCard 1 ใบ
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';
import '../models/room.dart';

class RoomCard extends StatelessWidget {
  final Room room; // ข้อมูลห้องที่จะแสดง
  final VoidCallback? onTap; // ทำเมื่อแตะการ์ด (ไม่บังคับ)

  const RoomCard({super.key, required this.room, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(6),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        horizontalTitleGap: 10,
        minLeadingWidth: 24,
        leading: const Icon(
          Icons.meeting_room_outlined,
          color: AppColors.primary,
        ),
        title: Text(
          room.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(room.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                _StatusChip(available: room.available),
                Text(
                  '${room.pricePerHour.toStringAsFixed(0)} บาท/ชม.',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ป้ายสถานะ ว่าง = เขียว · ไม่ว่าง = เทา
class _StatusChip extends StatelessWidget {
  final bool available;

  const _StatusChip({required this.available});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: available ? const Color(0xFFE3F4E8) : const Color(0xFFECEEF2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        available ? 'ว่าง' : 'ไม่ว่าง',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: available ? const Color(0xFF2E7D32) : const Color(0xFF6B7280),
        ),
      ),
    );
  }
}
