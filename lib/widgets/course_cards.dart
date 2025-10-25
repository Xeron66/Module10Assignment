import 'package:flutter/material.dart';
class CourseCards extends StatelessWidget {
  final String img;
  final String label;
  final String batch;
  final String seats;
  final String days;

  const CourseCards({
    super.key,
    required this.img,
    required this.label,
    required this.batch,
    required this.seats,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      // Card Attributes
      clipBehavior: Clip.antiAlias,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        // This makes sure the image and content are left-aligned
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          Image.network(
            img,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
            // Add error handling for the image
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 150,
                width: double.infinity,
                color: Colors.grey[200],
                alignment: Alignment.center,
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: Colors.grey[500],
                  size: 50,
                ),
              );
            },
          ),
          // Content Section
          Padding(
            padding: const EdgeInsets.all(12), // A little more padding
            child: Column(
              // This aligns all content (chips, text, button) to the left
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info chips
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    // Batch
                    Row(
                      // Use MainAxisSize.min to make the Row
                      // only as wide as its children
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(
                          width: 4,
                        ), // Space between icon and text
                        Text(
                          batch,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),

                    // Seats
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.airline_seat_recline_normal_outlined,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          seats,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),

                    // Days
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.access_time_outlined,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          days,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Add space between chips and label
                const SizedBox(height: 12),

                // Label Text
                Text(
                  label,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                // Button
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.grey[100],
                    foregroundColor: Colors.grey[800],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'বিস্তারিত দেখি',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(width: 8), // Added space
                      Icon(Icons.arrow_forward,
                          size: 18, color: Colors.grey[800]),
                    ],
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

