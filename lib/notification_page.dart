import 'package:flutter/material.dart';
import 'subscription.dart';
import 'profile.dart';
import 'scan.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  int _selectedIndex = 1; // Notification is selected

  // Sample notification data
  final List<Map<String, String>> notifications = [
    {
      'email': 'Emailku@gmail.com',
      'message':
          'Selamat datang di ARCultural! Jelajahi keajaiban budaya Nusantara bersama kami 🎉',
    },
    {
      'email': 'Emailku@gmail.com',
      'message':
          'Kamu baru saja menyelesaikan eksplorasi Putri Pukes dalam mode AR! Hebat sekali!',
    },
    {
      'email': 'Emailku@gmail.com',
      'message':
          'Ada tarian baru yang dapat lihat legenda Gunung Seulawah Agam sekarang!',
    },
    {
      'email': 'Emailku@gmail.com',
      'message':
          'Tahukah kamu? Tari Saman dari Aceh ditetapkan sebagai Tarian Seribu Tangan!',
    },
    {
      'email': 'Emailku@gmail.com',
      'message':
          'Sudah waktunya menjelajahi cerita budaya baru! Yuk buka aplikasi dan AR kamu!',
    },
  ];

  double _getHeaderHeight() {
    // Calculate header height: padding + logo
    return 40 + 150 + 40; // approximately 230
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(
                        left: 20, right: 20, top: 60, bottom: 16),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      return _buildNotificationCard(
                        email: notifications[index]['email']!,
                        message: notifications[index]['message']!,
                      );
                    },
                  ),
                ),
              ],
            ),
            // Notification Container positioned at header border
            Positioned(
              top: _getHeaderHeight() - 25,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 45, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E9),
                    borderRadius: BorderRadius.circular(35),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 1,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.notifications,
                        color: Color(0xFF650109),
                        size: 28,
                      ),
                      SizedBox(width: 15),
                      Text(
                        'Notification',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF650109),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF650109),
        image: const DecorationImage(
          image: AssetImage('assets/img/batik.png'),
          fit: BoxFit.cover,
          opacity: 0.95,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 4,
            offset: const Offset(0, 6),
            spreadRadius: 0,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Stack(
        children: [
          // Back button at top left
          Positioned(
            left: 0,
            top: 0,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
          // Logo centered
          Center(
            child: _buildLogo(),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Align(
      alignment: Alignment.center,
      child: Image.asset(
        'assets/img/LogoTari.png',
        height: 150,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Column(
            children: [
              _buildOrnament(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildOrnament() {
    return SizedBox(
      height: 50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Ornamen kiri
          _buildCurve(true),
          const SizedBox(width: 8),
          // Icon tengah
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFD4AF37),
              border: Border.all(color: Colors.white, width: 2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.account_balance,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 8),
          // Ornamen kanan
          _buildCurve(false),
        ],
      ),
    );
  }

  Widget _buildCurve(bool isLeft) {
    return CustomPaint(
      size: const Size(50, 30),
      painter: OrnamePainter(isLeft: isLeft),
    );
  }

  Widget _buildNotificationCard({
    required String email,
    required String message,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 2,
            offset: const Offset(0, 5),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gmail Icon
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Image.asset(
                  'assets/img/Gmail.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: CustomPaint(
                        size: const Size(24, 24),
                        painter: GmailLogoPainter(),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Notification content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  email,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        color: const Color(0xFF650109),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, 'Home', 0),
              _buildNavItem(Icons.notifications, 'Notification', 1),
              const SizedBox(width: 60),
              _buildNavItem(Icons.card_membership, 'Subscription', 3),
              _buildNavItem(Icons.person, 'Profil', 4),
            ],
          ),
          Positioned(
            top: -25,
            left: MediaQuery.of(context).size.width / 2 - 35,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = 2;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ScanPage(),
                  ),
                );
              },
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFF650109),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.qr_code_scanner,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
        if (index == 0) {
          Navigator.pushReplacementNamed(context, '/home');
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ScanPage(),
            ),
          );
        } else if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SubscriptionPage(),
            ),
          );
        } else if (index == 4) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProfilePage(),
            ),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.white70,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter untuk ornamen dekoratif
class OrnamePainter extends CustomPainter {
  final bool isLeft;

  OrnamePainter({required this.isLeft});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();

    if (isLeft) {
      // Curve untuk ornamen kiri
      path.moveTo(size.width, size.height / 2);
      path.quadraticBezierTo(
        size.width * 0.5,
        0,
        0,
        size.height / 2,
      );
      path.quadraticBezierTo(
        size.width * 0.5,
        size.height,
        size.width,
        size.height / 2,
      );
    } else {
      // Curve untuk ornamen kanan (mirror)
      path.moveTo(0, size.height / 2);
      path.quadraticBezierTo(
        size.width * 0.5,
        0,
        size.width,
        size.height / 2,
      );
      path.quadraticBezierTo(
        size.width * 0.5,
        size.height,
        0,
        size.height / 2,
      );
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom Painter untuk Gmail Logo
class GmailLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..style = PaintingStyle.fill;

    // Simplified Gmail M logo with colors
    // Red part (top left)
    paint.color = const Color(0xFFEA4335);
    Path redPath = Path()
      ..moveTo(size.width * 0.5, size.height * 0.3)
      ..lineTo(size.width * 0.1, size.height * 0.6)
      ..lineTo(size.width * 0.1, size.height * 0.2)
      ..close();
    canvas.drawPath(redPath, paint);

    // Blue part (top right)
    paint.color = const Color(0xFF4285F4);
    Path bluePath = Path()
      ..moveTo(size.width * 0.5, size.height * 0.3)
      ..lineTo(size.width * 0.9, size.height * 0.2)
      ..lineTo(size.width * 0.9, size.height * 0.6)
      ..close();
    canvas.drawPath(bluePath, paint);

    // Yellow part (bottom left)
    paint.color = const Color(0xFFFBBC04);
    Path yellowPath = Path()
      ..moveTo(size.width * 0.1, size.height * 0.6)
      ..lineTo(size.width * 0.1, size.height * 0.85)
      ..lineTo(size.width * 0.35, size.height * 0.65)
      ..close();
    canvas.drawPath(yellowPath, paint);

    // Green part (bottom right)
    paint.color = const Color(0xFF34A853);
    Path greenPath = Path()
      ..moveTo(size.width * 0.9, size.height * 0.6)
      ..lineTo(size.width * 0.65, size.height * 0.65)
      ..lineTo(size.width * 0.9, size.height * 0.85)
      ..close();
    canvas.drawPath(greenPath, paint);

    // White center envelope
    paint.color = Colors.white;
    Path whitePath = Path()
      ..moveTo(size.width * 0.35, size.height * 0.65)
      ..lineTo(size.width * 0.5, size.height * 0.5)
      ..lineTo(size.width * 0.65, size.height * 0.65)
      ..lineTo(size.width * 0.5, size.height * 0.75)
      ..close();
    canvas.drawPath(whitePath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
