// ============================================================
// L05 · demo/perf_demo.dart — วัดผลจริง children vs builder (kScreen = 4 · ไม่ต้องแก้)
// ============================================================
// ใช้ในคาบ รอบที่ 2 (ผู้สอนสาธิต)
// ตัวเลขที่วัด: จำนวน widget แถวที่ถูกสร้าง · เวลาเตรียมรายการ (ms) · ความสูงพื้นที่แสดง (px)
import 'package:material_ui/material_ui.dart';

const int kPerfItems = 5000;
const double kRowHeight = 56;

class PerfDemo extends StatefulWidget {
  const PerfDemo({super.key});

  @override
  State<PerfDemo> createState() => _PerfDemoState();
}

class _PerfDemoState extends State<PerfDemo> {
  bool _builder = true; // true = ListView.builder · false = ListView(children:)
  int _round = 0; // เปลี่ยนเลขเพื่อสร้างรายการใหม่ทั้งหมด
  int _made = 0;
  double _ms = 0;
  double _height = 0;
  double _lastMs = 0;

  void _remeasure() {
    _PerfRow.created = 0;
    setState(() => _round++);
  }

  void _showLater() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_PerfRow.created != _made || _lastMs != _ms) {
        setState(() {
          _made = _PerfRow.created;
          _ms = _lastMs;
        });
      }
    });
  }

  Widget _buildList() {
    _PerfRow.created = 0; // นับใหม่ทุกครั้งที่สร้างรายการ
    final sw = Stopwatch()..start();
    final Widget list;
    if (_builder) {
      list = ListView.builder(
        key: ValueKey('b$_round'),
        itemExtent: kRowHeight,
        itemCount: kPerfItems,
        itemBuilder: (context, i) => _PerfRow(index: i),
      );
    } else {
      list = ListView(
        key: ValueKey('c$_round'),
        itemExtent: kRowHeight,
        children: List.generate(kPerfItems, (i) => _PerfRow(index: i)),
      );
    }
    sw.stop();
    _lastMs = sw.elapsedMicroseconds / 1000;
    return list;
  }

  @override
  Widget build(BuildContext context) {
    _showLater();
    return Scaffold(
      appBar: AppBar(title: const Text('วัดผล children vs builder')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('children')),
                ButtonSegment(value: true, label: Text('builder')),
              ],
              selected: {_builder},
              onSelectionChanged: (s) {
                _PerfRow.created = 0;
                setState(() {
                  _builder = s.first;
                  _round++;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _Stat(label: 'widget แถวที่สร้าง', value: '$_made ตัว'),
                _Stat(
                  label: 'เวลาเตรียมรายการ',
                  value: '${_ms.toStringAsFixed(2)} ms',
                ),
                _Stat(
                  label: 'ความสูงพื้นที่',
                  value: '${_height.toStringAsFixed(0)} px',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: OutlinedButton.icon(
              onPressed: _remeasure,
              icon: const Icon(Icons.refresh),
              label: const Text('วัดใหม่ (หลังย่อ/ขยายหน้าต่าง)'),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: LayoutBuilder(
              builder: (context, box) {
                _height = box.maxHeight;
                return _buildList();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;

  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        margin: const EdgeInsets.all(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          child: Column(
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 11),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// แถว 1 แถว — นับทุกครั้งที่ถูกสร้าง (constructor ทำงาน)
class _PerfRow extends StatelessWidget {
  static int created = 0;
  final int index;

  _PerfRow({required this.index}) {
    created++;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(title: Text('รายการที่ ${index + 1}'));
  }
}
