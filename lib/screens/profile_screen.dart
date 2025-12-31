import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'order_history_screen.dart';
import '../user_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserService();
    return Scaffold(
       appBar: AppBar(
         title: Text('Profile', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)), 
         automaticallyImplyLeading: false
       ),
       body: Center(
         child: SingleChildScrollView(
           padding: const EdgeInsets.all(24),
           child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               const CircleAvatar(
                 radius: 60,
                 backgroundColor: Colors.deepOrange,
                 child: Icon(Icons.person, size: 60, color: Colors.white),
               ),
               const SizedBox(height: 24),
                Text(user.username ?? 'Guest', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                if (user.email != null && user.email!.isNotEmpty)
                  Text(user.email!, style: const TextStyle(color: Colors.grey)),
               const SizedBox(height: 48),
               Container(
                 decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.circular(16),
                   boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                 ),
                 child: Column(
                   children: [
                     ListTile(
                       leading: Container(
                         padding: const EdgeInsets.all(8),
                         decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8)),
                         child: const Icon(Icons.history, color: Colors.blue),
                       ),
                       title: const Text('Order History', style: TextStyle(fontWeight: FontWeight.bold)),
                       trailing: const Icon(Icons.chevron_right),
                       onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderHistoryScreen()));
                       },
                     ),
                   ],
                 ),
               ),
               const SizedBox(height: 32),
               SizedBox(
                 width: double.infinity,
                 child: OutlinedButton(
                   onPressed: () {
                     UserService().clear();
                     Navigator.pushReplacementNamed(context, '/login');
                   },
                   style: OutlinedButton.styleFrom(
                     foregroundColor: Colors.red,
                     side: const BorderSide(color: Colors.red),
                     padding: const EdgeInsets.symmetric(vertical: 16),
                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                   ),
                   child: const Text('Logout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                 ),
               )
             ],
           ),
         ),
       ),
    );
  }
}
