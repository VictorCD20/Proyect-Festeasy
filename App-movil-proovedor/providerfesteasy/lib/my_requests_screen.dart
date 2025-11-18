import 'package:flutter/material.dart';

class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFE53734);
    const Color backgroundLight = Color(0xFFF8F6F6);
    const Color zinc900 = Color(0xFF18181B); // Corresponds to neutral-800 dark:neutral-100 or zinc-900
    const Color zinc100 = Color(0xFFF4F4F5); // Corresponds to neutral-100
    const Color zinc200 = Color(0xFFE4E4E7); // Corresponds to neutral-200
    const Color zinc500 = Color(0xFF71717A); // Corresponds to neutral-500
    const Color zinc800 = Color(0xFF27272A); // Corresponds to neutral-800

    return Scaffold(
      backgroundColor: backgroundLight,
      appBar: AppBar(
        backgroundColor: backgroundLight,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: zinc900),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Mis Solicitudes',
          style: TextStyle(
            color: zinc900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: const [
          SizedBox(width: 48), // To balance the leading icon
        ],
      ),
      body: Column(
        children: [
          // Categories
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _buildCategoryChip('Todos', primaryColor, Colors.white),
                const SizedBox(width: 12),
                _buildCategoryChip('Bodas', zinc200, zinc900),
                const SizedBox(width: 12),
                _buildCategoryChip('Cumpleaños', zinc200, zinc900),
                const SizedBox(width: 12),
                _buildCategoryChip('Otros', zinc200, zinc900),
              ],
            ),
          ),
          // Request List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: const [
                RequestCard(
                  service1Icon: Icons.restaurant,
                  service1Name: 'Catering',
                  service2Icon: Icons.local_florist,
                  service2Name: 'Decoración',
                ),
                SizedBox(height: 16),
                RequestCard(
                  service1Icon: Icons.music_note,
                  service1Name: 'Música',
                  service2Icon: Icons.celebration,
                  service2Name: 'Entretenimiento',
                ),
                SizedBox(height: 16),
                RequestCard(
                  service1Icon: Icons.place,
                  service1Name: 'Local',
                  service2Icon: Icons.local_shipping,
                  service2Name: 'Logística',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class RequestCard extends StatelessWidget {
  final IconData service1Icon;
  final String service1Name;
  final IconData service2Icon;
  final String service2Name;

  const RequestCard({
    super.key,
    required this.service1Icon,
    required this.service1Name,
    required this.service2Icon,
    required this.service2Name,
  });

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFE53734);
    const Color zinc900 = Color(0xFF18181B);
    const Color zinc500 = Color(0xFF71717A);

    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: primaryColor, width: 0.5),
      ),
      elevation: 4,
      shadowColor: primaryColor.withOpacity(0.2),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(service1Icon, color: primaryColor),
                const SizedBox(width: 8),
                Text(
                  service1Name,
                  style: const TextStyle(
                    color: primaryColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(service2Icon, color: primaryColor),
                const SizedBox(width: 8),
                Text(
                  service2Name,
                  style: const TextStyle(
                    color: primaryColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Estado: pendiente',
                  style: TextStyle(
                    color: zinc500,
                    fontSize: 16,
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle "Revisar" button tap
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                    ),
                    child: const Text(
                      'Revisar',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
