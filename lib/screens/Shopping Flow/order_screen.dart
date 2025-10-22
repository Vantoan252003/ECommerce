import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fresh_store_ui/components/app_bar.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  static String route() => '/orders';

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Giả lập dữ liệu đơn hàng
  final List<Map<String, dynamic>> _orders = [
    {
      'id': 'DH001',
      'date': '22/10/2023',
      'status': 'Đang giao',
      'total': 35000.0,
      'items': [
        {
          'name': 'Bút bi xanh Thiên Long',
          'quantity': 2,
          'price': 5000.0,
        },
        {
          'name': 'Vở Campus 200 trang',
          'quantity': 1,
          'price': 25000.0,
        },
      ],
    },
    {
      'id': 'DH002',
      'date': '21/10/2023',
      'status': 'Đã giao',
      'total': 150000.0,
      'items': [
        {
          'name': 'Balo học sinh',
          'quantity': 1,
          'price': 150000.0,
        },
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'đang giao':
        return Colors.blue;
      case 'đã giao':
        return Colors.green;
      case 'đã hủy':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Đơn hàng ${order['id']}',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      order['date'],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(order['status'])
                        .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order['status'],
                    style: TextStyle(
                      color: _getStatusColor(order['status']),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Items
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: order['items'].length,
            itemBuilder: (context, index) {
              final item = order['items'][index];
              return ListTile(
                title: Text(
                  item['name'],
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  '${item['quantity']}x ${item['price'].toStringAsFixed(0)}đ',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
                trailing: Text(
                  '${(item['quantity'] * item['price']).toStringAsFixed(0)}đ',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF3949AB),
                  ),
                ),
              );
            },
          ),

          const Divider(height: 1),

          // Footer
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Tổng cộng',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${order['total'].toStringAsFixed(0)}đ',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF3949AB),
                  ),
                ),
              ],
            ),
          ),

          // Actions
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      // TODO: Xem chi tiết đơn hàng
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF3949AB),
                      side: const BorderSide(color: Color(0xFF3949AB)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Chi tiết'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Đặt lại đơn hàng
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3949AB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Đặt lại'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: FRAppBar.defaultAppBar(
        context,
        title: 'Đơn hàng của tôi',
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF3949AB),
              unselectedLabelColor: Colors.grey[600],
              indicatorColor: const Color(0xFF3949AB),
              tabs: const [
                Tab(text: 'Tất cả'),
                Tab(text: 'Đang giao'),
                Tab(text: 'Hoàn thành'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tab Tất cả
                _orders.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: 86,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Chưa có đơn hàng nào',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _orders.length,
                        itemBuilder: (context, index) =>
                            _buildOrderCard(_orders[index]),
                      ),

                // Tab Đang giao
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _orders
                      .where((order) => order['status'] == 'Đang giao')
                      .length,
                  itemBuilder: (context, index) => _buildOrderCard(
                    _orders
                        .where((order) => order['status'] == 'Đang giao')
                        .toList()[index],
                  ),
                ),

                // Tab Hoàn thành
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _orders
                      .where((order) => order['status'] == 'Đã giao')
                      .length,
                  itemBuilder: (context, index) => _buildOrderCard(
                    _orders
                        .where((order) => order['status'] == 'Đã giao')
                        .toList()[index],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}