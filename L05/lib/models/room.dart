// ============================================================
// L05 · models/room.dart — ข้อมูลห้องประชุม 1 ห้อง (ให้มาแล้ว ไม่ต้องแก้)
// ============================================================
// ต่อจาก L04: เพิ่ม id · building · floor · available
// ช่องที่เพิ่มมีค่าเริ่มต้น หน้าเพิ่มห้อง (ข้อ 1) จึงสร้าง Room ได้ด้วย 3 ค่า

class Room {
  final String id; // รหัสไม่ซ้ำ เช่น 'r01'
  final String name; // ชื่อห้อง — ใช้ค้นหาในข้อ 4
  final String building; // อาคาร เช่น 'อาคาร A' — ใช้ค้นหาในข้อ 4
  final int floor; // ชั้น
  final int capacity; // จำนวนที่นั่ง
  final double pricePerHour; // ค่าใช้ห้องต่อชั่วโมง (บาท)
  final bool available; // true = ว่าง · false = ไม่ว่าง
  final String note; // หมายเหตุ ไม่บังคับ

  const Room({
    this.id = '',
    required this.name,
    this.building = '-',
    this.floor = 1,
    required this.capacity,
    required this.pricePerHour,
    this.available = true,
    this.note = '',
  });

  // ข้อความบรรทัดที่ 2 ของการ์ด เช่น 'อาคาร A ชั้น 3 · 20 ที่นั่ง'
  String get subtitle => '$building ชั้น $floor · $capacity ที่นั่ง';
}
