import 'package:flutter/material.dart';

class CreatePostCard extends StatelessWidget {
  final VoidCallback onTap;

  const CreatePostCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(16),
        ),

        child: const Row(
          children: [
            CircleAvatar(radius: 22, child: Icon(Icons.person)),

            SizedBox(width: 12),

            Text("Write a post...", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
