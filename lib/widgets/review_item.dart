import 'package:flutter/material.dart';
import '../model/review.dart';

class ReviewItem extends StatelessWidget {
  final Review review;

  const ReviewItem({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text(review.name.isNotEmpty ? review.name[0].toUpperCase() : '?')),
      title: Text(review.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (review.email.isNotEmpty)
            Text(review.email, style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
          const SizedBox(height: 4),
          Text(review.body),
          if (review.isLocal)
            const Padding(
              padding: EdgeInsets.only(top: 4.0),
              child: Text('Local review', style: TextStyle(fontSize: 10, color: Colors.green)),
            ),
        ],
      ),
    );
  }
}
