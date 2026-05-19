import 'dart:io';
import 'package:flutter/material.dart';

import 'inventory_page.dart';
import '../services/inventory_service.dart';

class ItemScannedPage extends StatelessWidget {
  final String imagePath;

  const ItemScannedPage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: const Color(0xFF76A82A),
        elevation: 0,
        toolbarHeight: 55,
        automaticallyImplyLeading: false,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 28),
        ),
      ),

      // ================= BODY =================
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),

            child: Column(
              children: [
                // ================= IMAGE =================
                Container(
                  width: double.infinity,
                  height: 190,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: Colors.grey.shade300,

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],

                    image: DecorationImage(
                      image: FileImage(File(imagePath)),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // ================= TITLE =================
                const Text(
                  "Banana",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 18),

                // ================= DESCRIPTION =================
                const Text(
                  "Bananas are a healthy fruit rich in potassium, vitamin B6, vitamin C, and fiber, which help support heart health, digestion, and provide quick energy. They usually last about 2–5 days at room temperature and ripen quickly, turning from green to yellow and then brown.",
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.7,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 28),

                // ================= ADD BUTTON =================
                SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: ElevatedButton(
                    onPressed: () async {
                      /// 🔥 SAVE TO INVENTORY
                      await InventoryService.addItem({
                        "image": imagePath,
                        "title": "Banana",
                        "subtitle": "Added just now",
                        "badge": "NEW",
                        "status": "Fresh",
                        "color": 0xFF4CAF50,
                        "progress": 1.0,
                      });

                      /// 🔥 GO TO INVENTORY
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const InventoryPage(),
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF76A82A),
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    child: const Text(
                      "Add to Inventory",

                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // ================= CANCEL BUTTON =================
                SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF76A82A),
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    child: const Text(
                      "Cancel",

                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
