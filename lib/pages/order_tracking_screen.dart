import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;

  const OrderTrackingScreen({
    super.key,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    final stages = [
      'Order Placed',
      'Packed',
      'Shipped',
      'Delivered',
    ];

    const currentStage = 1;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Track Order #$orderId',
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: stages.length,

        itemBuilder: (context, index) {
          final bool done = index < currentStage;
          final bool active = index == currentStage;

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: done
                  ? Colors.green
                  : active
                      ? Colors.orange
                      : Colors.grey.shade300,

              child: Icon(
                done ? Icons.check : Icons.circle,
                size: 14,
                color: Colors.white,
              ),
            ),

            title: Text(
              stages[index],

              style: TextStyle(
                fontWeight: active
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),

            subtitle: Text(
              done
                  ? 'Completed'
                  : active
                      ? 'In Progress'
                      : 'Pending',
            ),
          );
        },
      ),
    );
  }
}