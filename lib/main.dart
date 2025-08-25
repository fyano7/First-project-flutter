import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SuperApp UI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212), // dark bg
        primaryColor: Colors.greenAccent,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  int _bannerIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<String> _banners = [
    "https://picsum.photos/500/250?1",
    "https://picsum.photos/500/250?2",
    "https://picsum.photos/500/250?3",
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void _openDetail(String title, IconData icon, Color color) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DetailScreen(title: title, icon: icon, color: color),
      ),
    );
  }

  void _handleSearch(String query) {
    if (query.toLowerCase() == "profile") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 🔹 AppBar Custom dengan Search
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[900],
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: Colors.white70),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                style: const TextStyle(color: Colors.white),
                                controller: _searchController,
                                decoration: const InputDecoration(
                                  hintText: "Cari layanan, makanan, & tujuan",
                                  hintStyle: TextStyle(color: Colors.white54),
                                  border: InputBorder.none,
                                ),
                                onSubmitted: _handleSearch,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const CircleAvatar(
                      radius: 20,
                      backgroundImage:
                          NetworkImage("https://i.pravatar.cc/100"),
                    ),
                  ],
                ),
              ),

              // 🔹 Banner Slider
              SizedBox(
                height: 180,
                child: PageView.builder(
                  itemCount: _banners.length,
                  onPageChanged: (index) {
                    setState(() => _bannerIndex = index);
                  },
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(
                          image: NetworkImage(_banners[index]),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 8,
                              offset: const Offset(0, 4))
                        ],
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.6),
                              Colors.transparent
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // 🔹 Indicator Banner
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_banners.length, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _bannerIndex == index ? 20 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _bannerIndex == index
                          ? Colors.greenAccent
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),

              // 🔹 Row Menu Utama
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildMainAction(Icons.qr_code, "Bayar"),
                    _buildMainAction(Icons.add_circle, "Top Up"),
                    _buildMainAction(Icons.apps, "Lainnya"),
                  ],
                ),
              ),

              // 🔹 Grid Menu 8 Item
              Padding(
                padding: const EdgeInsets.all(16),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _buildService(Icons.motorcycle, "Dimotor", Colors.green),
                    _buildService(Icons.directions_car, "Dimobil", Colors.blue),
                    _buildService(Icons.restaurant, "Dimakan", Colors.red),
                    _buildService(Icons.local_shipping, "Dikirim", Colors.teal),
                    _buildService(Icons.store, "Dimarket", Colors.orange),
                    _buildService(
                        Icons.account_balance_wallet, "Dibayar", Colors.purple),
                    _buildService(
                        Icons.health_and_safety, "Disehat", Colors.pinkAccent),
                    _buildService(Icons.more_horiz, "Lainnya", Colors.grey),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // 🔹 Bottom Navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.9),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, -2),
            )
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.greenAccent,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
            BottomNavigationBarItem(
                icon: Icon(Icons.local_offer), label: "Promo"),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget Main Action
  Widget _buildMainAction(IconData icon, String title) {
    return GestureDetector(
      onTap: () => _openDetail(title, icon, Colors.greenAccent),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.greenAccent.withOpacity(0.1),
            child: Icon(icon, color: Colors.greenAccent, size: 26),
          ),
          const SizedBox(height: 6),
          Text(title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.white)),
        ],
      ),
    );
  }

  // 🔹 Widget Service Menu
  Widget _buildService(IconData icon, String title, Color color) {
    return GestureDetector(
      onTap: () => _openDetail(title, icon, color),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, size: 26, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

// ==========================
// 🔹 Profile Screen
// ==========================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Profile"),
        actions: const [Icon(Icons.more_vert), SizedBox(width: 12)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Card Profile
            Card(
              color: Colors.grey[900],
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage:
                              NetworkImage("https://i.pravatar.cc/150"),
                        ),
                        SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("John Doe",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                            Text("johndoe@gmail.com",
                                style: TextStyle(
                                    fontSize: 13, color: Colors.white70)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        _ProfileStat("33", "Vouchers"),
                        _ProfileStat("0", "Subscriptions"),
                        _ProfileStat("1", "Missions"),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 List Menu
            _buildMenu(Icons.settings, "Pengaturan"),
            _buildMenu(Icons.history, "Riwayat Pesanan"),
            _buildMenu(Icons.payment, "Metode Pembayaran"),
            _buildMenu(Icons.help, "Bantuan"),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu(IconData icon, String title) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.greenAccent),
          title: Text(title, style: const TextStyle(color: Colors.white)),
          trailing: const Icon(Icons.arrow_forward_ios,
              size: 16, color: Colors.white54),
          onTap: () {},
        ),
        Divider(color: Colors.white10),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String value, label;
  const _ProfileStat(this.value, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}

// ==========================
// 🔹 Detail Screen
// ==========================
class DetailScreen extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const DetailScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(title),
        actions: const [Icon(Icons.more_vert), SizedBox(width: 12)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: color.withOpacity(0.2),
              ),
              child: Center(
                child: Icon(icon, size: 100, color: color),
              ),
            ),
            const SizedBox(height: 20),
            Text("Detail layanan $title",
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 10),
            const Text(
              "Ini adalah halaman detail untuk layanan yang kamu pilih.",
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Pesan Sekarang",
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
