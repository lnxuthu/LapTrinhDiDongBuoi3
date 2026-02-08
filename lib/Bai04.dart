import 'package:flutter/material.dart';

class Bai04 extends StatelessWidget {
  const Bai04({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Bài 04 - Thông tin nhóm'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Thông tin nhóm',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  _InfoRow(label: 'Mã nhóm', value: 'N01'),
                  _InfoRow(label: 'Tên nhóm', value: 'Nhóm Flutter'),
                  _InfoRow(label: 'Số lượng thành viên', value: '3'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Danh sách thành viên',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _memberCard(
              maSV: 'SV001',
              tenSV: 'Nguyễn Văn A',
              vaiTro: 'Nhóm trưởng',
              isLeader: true,
            ),
            _memberCard(
              maSV: 'SV002',
              tenSV: 'Trần Thị B',
              vaiTro: 'Thành viên',
            ),
            _memberCard(
              maSV: 'SV003',
              tenSV: 'Lê Văn C',
              vaiTro: 'Thành viên',
            ),
          ],
        ),
      ),
    );
  }

  // ===== THẺ THÀNH VIÊN =====
  Widget _memberCard({
    required String maSV,
    required String tenSV,
    required String vaiTro,
    bool isLeader = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey.shade400,
            child: const Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      tenSV,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    if (isLeader)
                      const Padding(
                        padding: EdgeInsets.only(left: 6),
                        child: Icon(
                          Icons.star,
                          size: 16,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
                Text(
                  maSV,
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          Text(
            vaiTro,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
