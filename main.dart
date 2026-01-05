import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

void main() {
  // Pastikan memanggil EcoPoinApp, BUKAN MyApp
  runApp(const EcoPoinApp()); 
}

// --- KONFIGURASI TEMA & WARNA ---
class AppColors {
  static const Color primaryGreen = Color(0xFF2E7D32); // Hijau EcoPoin
  static const Color secondaryGreen = Color(0xFF43A047);
  static const Color lightGreen = Color(0xFFE8F5E9);
  static const Color textDark = Color(0xFF212121);
  static const Color textGrey = Color(0xFF757575);
}

class EcoPoinApp extends StatelessWidget {
  const EcoPoinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoPoin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primaryGreen,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        textTheme: GoogleFonts.poppinsTextTheme(), // Menggunakan font Poppins/Modern
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryGreen),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

// ==========================================
// 1. LOGIN SCREEN (Sesuai Hal 1-2)
// ==========================================
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo Placeholder
              const Icon(Icons.eco, size: 80, color: AppColors.primaryGreen),
              Text(
                "EcoPoin",
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: 40),
              
              // Form Input
              _buildTextField(label: "Username"),
              const SizedBox(height: 16),
              _buildTextField(label: "Password", isPassword: true),
              
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: Text("Forgot Password?", style: TextStyle(color: AppColors.textGrey)),
              ),
              
              const SizedBox(height: 30),
              
              // Tombol Login
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainNavigation()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Login", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Tombol Register Outline
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primaryGreen),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Register", style: TextStyle(color: AppColors.primaryGreen, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),

              const SizedBox(height: 30),
              const Text("Or Login with", style: TextStyle(color: AppColors.textGrey)),
              const SizedBox(height: 20),
              
              // Social Login Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialButton(Icons.facebook, Colors.blue),
                  const SizedBox(width: 20),
                  _socialButton(Icons.g_mobiledata, Colors.red, size: 40),
                  const SizedBox(width: 20),
                  _socialButton(Icons.apple, Colors.black),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }

  Widget _socialButton(IconData icon, Color color, {double size = 30}) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: size),
    );
  }
}

// ==========================================
// 2. REGISTER SCREEN (Sesuai Hal 3)
// ==========================================
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
        title: const Text("EcoPoin", style: TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildTextField("Username"),
            const SizedBox(height: 16),
            _buildTextField("Email"),
            const SizedBox(height: 16),
            _buildTextField("Password", isPassword: true),
            const SizedBox(height: 16),
            _buildTextField("Confirm Password", isPassword: true),
            const SizedBox(height: 16),
            
            // Dropdown Mitra
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[100],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  hint: const Text("Pilih Mitra"),
                  items: const [
                    DropdownMenuItem(value: "Mitra A", child: Text("Magot Jaya Bu Nunuk")),
                    DropdownMenuItem(value: "Mitra B", child: Text("Bank Sampah Sejahtera")),
                  ],
                  onChanged: (val) {},
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Register", style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }
}

// ==========================================
// 3. MAIN NAVIGATION (Bottom Bar)
// ==========================================
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const NasabahScreen(), // Halaman Nasabah (List User)
    const Center(child: Text("Scan QR")), // Placeholder Scan
    const KeuanganScreen(), // Halaman Keuangan
    const ProfileScreen(), // Halaman Profil
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryGreen,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Nasabah"),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner, size: 30), label: "Scan"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: "Keuangan"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}

// ==========================================
// 4. HOME SCREEN (Dashboard - Hal 4)
// ==========================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Container(
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Welcome", style: TextStyle(color: Colors.grey)),
                          const Text("Magot Jaya Bu Nunuk", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const CircleAvatar(
                        backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=5"), // Placeholder img
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Info Cards
                  Row(
                    children: [
                      Expanded(
                        child: _infoCard("Total Pemasukan", currencyFormatter.format(12075000), Colors.green.shade50),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _infoCard("Total Sampah", "940 Kg", Colors.blue.shade50),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Menu Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _menuItem(Icons.swap_horiz, "Transaksi"),
                  _menuItem(Icons.group, "Nasabah"),
                  _menuItem(Icons.monetization_on, "Keuangan"),
                  _menuItem(Icons.settings, "Pengaturan"),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // List Nasabah Aktif
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Nasabah Paling Aktif", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(0),
              itemCount: 4,
              itemBuilder: (context, index) {
                final names = ["Maman", "Mariana", "Jimanti", "Hartono"];
                final weights = ["0,7 Kg", "0,3 Kg", "2,7 Kg", "1 Kg"];
                return ListTile(
                  leading: CircleAvatar(backgroundColor: Colors.grey.shade200, child: Text(names[index][0])),
                  title: Text(names[index], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text("Setor Sampah Organik"),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(weights[index], style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                      const Text("17 Jan 2025", style: TextStyle(fontSize: 10, color: Colors.grey)),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
          const SizedBox(height: 5),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 5)],
          ),
          child: Icon(icon, color: AppColors.primaryGreen),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

// ==========================================
// 5. NASABAH SCREEN (List User - Hal 5)
// ==========================================
class NasabahScreen extends StatelessWidget {
  const NasabahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> nasabahList = [
      {"name": "Maman", "total": "98 Kg"},
      {"name": "Mariana", "total": "95 Kg"},
      {"name": "Jimanti", "total": "78 Kg"},
      {"name": "Hartono", "total": "74 Kg"},
      {"name": "Munir", "total": "69 Kg"},
      {"name": "Sabar", "total": "67 Kg"},
      {"name": "Dani", "total": "64 Kg"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Nasabah", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: const [Padding(padding: EdgeInsets.only(right: 20), child: Icon(Icons.search))],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total ${nasabahList.length} orang", style: const TextStyle(fontWeight: FontWeight.bold)),
                const Icon(Icons.filter_list, color: AppColors.primaryGreen),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: nasabahList.length,
              separatorBuilder: (ctx, i) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: AppColors.lightGreen,
                    child: Text(nasabahList[index]['name'][0], style: const TextStyle(color: AppColors.primaryGreen)),
                  ),
                  title: Text(nasabahList[index]['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(nasabahList[index]['total'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(width: 10),
                      const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                    ],
                  ),
                  onTap: () {
                    // Navigasi ke detail nasabah
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 6. KEUANGAN SCREEN (Hal 7-8)
// ==========================================
class KeuanganScreen extends StatelessWidget {
  const KeuanganScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGreen,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Keuangan", style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: ["Semua", "Bulan ini", "Bulan lalu", "Pilih bulan"]
                  .map((e) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Chip(
                          label: Text(e, style: TextStyle(color: e == "Semua" ? Colors.white : Colors.black)),
                          backgroundColor: e == "Semua" ? AppColors.primaryGreen : Colors.white,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                      ))
                  .toList(),
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Summary Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Pemasukan", style: TextStyle(color: Colors.grey)),
                    Text("Pengeluaran", style: TextStyle(color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 5),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Rp.12.075.000", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green)),
                    Text("Rp.4.805.000", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.red)),
                  ],
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    // Show Input Dialog
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text("TAMBAH PEMASUKAN", style: TextStyle(color: Colors.white)),
                )
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Transaction List
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Text("Transaksi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 10),
                  _financeItem("Jual Magot", "Rp. 600.000", "19 Jan 2025", "100 Kg", true),
                  _financeItem("Kotoran Magot", "Rp. 900.000", "18 Jan 2025", "150 Kg", true),
                  _financeItem("Pupuk", "Rp. 1.200.000", "17 Jan 2025", "200 Kg", true),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _financeItem(String title, String price, String date, String weight, bool isIncome) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.shade100, blurRadius: 5, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isIncome ? Colors.green.shade100 : Colors.red.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isIncome ? Icons.arrow_upward : Icons.arrow_downward,
              color: isIncome ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("$date • $weight", style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(price, style: TextStyle(fontWeight: FontWeight.bold, color: isIncome ? Colors.green : Colors.red)),
        ],
      ),
    );
  }
}

// ==========================================
// 7. PROFILE SCREEN (Hal 10/11)
// ==========================================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Profile"), centerTitle: true, elevation: 0, backgroundColor: Colors.white),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=5"),
            ),
            const SizedBox(height: 10),
            const Text("Mariana S.", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text("marianasword@gmail.com", style: TextStyle(color: Colors.grey)),
            
            const SizedBox(height: 30),
            
            // Info Section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Account Number", style: TextStyle(color: AppColors.primaryGreen)),
                      Text("903402383011", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                  Icon(Icons.copy, color: AppColors.primaryGreen),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Settings List
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(alignment: Alignment.centerLeft, child: Text("Security", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
            ),
            _settingTile("Change PIN"),
            _settingTile("Change Password"),
            _settingTile("Change Fingerprint"),
            
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(alignment: Alignment.centerLeft, child: Text("Other", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
            ),
            _settingTile("Change Language"),
            
            // Dark Mode Switch
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              title: const Text("Dark Theme"),
              trailing: Switch(
    value: false, 
    onChanged: (val) {},
    // Jika ingin memaksa warna hijau di track:
    activeTrackColor: AppColors.primaryGreen, 
  ),
            ),
            
             const SizedBox(height: 20),
             TextButton(onPressed: (){}, child: const Text("Log Out", style: TextStyle(color: Colors.red)))
          ],
        ),
      ),
    );
  }

  Widget _settingTile(String title) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {},
    );
  }
}