import 'package:flutter/material.dart';
import 'package:iti_project/features/home/views/history_order_view.dart';
import 'package:iti_project/features/home/views/on_going_order_view.dart';

import '../../../core/utils/app_text_styles.dart';


class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          title: Text(
            'Orders',
            style: AppTextStyles.k24TextButton,
          ),
          bottom: TabBar(
            indicatorColor: Colors.orange,
            indicatorWeight: 3,
            labelColor: Colors.orange,
            unselectedLabelColor: const Color(0xff6D3805),
            labelStyle: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
            ),
            tabs: const [
              Tab(text: 'Ongoing'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            OngoingOrdersView(),
            HistoryOrdersView(),
          ],
        ),
      ),
    );
  }
}