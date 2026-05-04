// import 'package:flutter/material.dart';

// import '../../../data/app_database.dart';

// class ReportsPage extends StatefulWidget {
//   const ReportsPage({super.key});

//   @override
//   State<ReportsPage> createState() => _ReportsPageState();
// }

// class _ReportsPageState extends State<ReportsPage> {
//   bool _loading = true;
//   double _revenue = 0;
//   double _profit = 0;
//   int _transactions = 0;
//   int _itemsSold = 0;

//   @override
//   void initState() {
//     super.initState();
//     _loadToday();
//   }

//   Future<void> _loadToday() async {
//     setState(() {
//       _loading = true;
//     });
//     final summary = await AppDatabase.instance.getDailySummary(DateTime.now());
//     setState(() {
//       _revenue = summary['revenue'] as double;
//       _profit = summary['profit'] as double;
//       _transactions = summary['transactions'] as int;
//       _itemsSold = summary['items_sold'] as int;
//       _loading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Reports'),
//       ),
//       body: RefreshIndicator(
//         onRefresh: _loadToday,
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: ListView(
//             children: [
//               Text(
//                 'Summary (Today)',
//                 style: Theme.of(context).textTheme.headlineSmall,
//               ),
//               const SizedBox(height: 12),
//               Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: _loading
//                       ? const Center(child: CircularProgressIndicator())
//                       : Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text('Revenue: ${_revenue.toStringAsFixed(2)}'),
//                             const SizedBox(height: 4),
//                             Text('Profit: ${_profit.toStringAsFixed(2)}'),
//                             const SizedBox(height: 4),
//                             Text('Transactions: $_transactions'),
//                             const SizedBox(height: 4),
//                             Text('Items sold: $_itemsSold'),
//                           ],
//                         ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               Text(
//                 'Reports',
//                 style: Theme.of(context).textTheme.headlineSmall,
//               ),
//               const SizedBox(height: 8),
//               ListTile(
//                 leading: const Icon(Icons.calendar_today),
//                 title: const Text('Daily reports'),
//                 onTap: () {
//                   // Could push a date-picker based screen later
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.date_range),
//                 title: const Text('Weekly reports'),
//                 onTap: () {},
//               ),
//               ListTile(
//                 leading: const Icon(Icons.timeline),
//                 title: const Text('Monthly reports'),
//                 onTap: () {},
//               ),
//               ListTile(
//                 leading: const Icon(Icons.history),
//                 title: const Text('Transaction history'),
//                 onTap: () {},
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

