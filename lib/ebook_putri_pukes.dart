import 'package:flutter/material.dart';

class EbookPutriPukes extends StatefulWidget {
  const EbookPutriPukes({super.key});

  @override
  State<EbookPutriPukes> createState() => _EbookPutriPukesState();
}

class _EbookPutriPukesState extends State<EbookPutriPukes> {
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'type': 'cover',
      'image': 'assets/ebook/cover.png',
    },
    {
      'type': 'story',
      'title': 'Awal Kisah',
      'content':
          'Di kaki Gunung Burni Telong, hiduplah seorang putri cantik bernama Putri Pukes. Kecantikannya terkenal hingga ke negeri-negeri jauh. Rambutnya hitam legam panjang terurai, kulitnya putih bersih bagaikan bulan purnama, dan senyumnya mampu menenangkan hati siapapun yang melihatnya.\n\n'
          'Putri Pukes dikenal tidak hanya karena kecantikannya, tetapi juga karena kebaikan hatinya. Ia sering membantu rakyat kecil, berbagi makanan kepada yang membutuhkan, dan selalu ramah kepada siapapun tanpa memandang status sosial.\n\n'
          'Banyak pangeran dari berbagai kerajaan datang melamarnya. Ada pangeran dari negeri seberang yang membawa harta melimpah, ada juga pangeran yang konon memiliki kesaktian luar biasa dengan jin yang mengikutinya kemana-mana. Namun Putri Pukes menolak semua lamaran itu dengan halus.',
    },
    {
      'type': 'story',
      'title': 'Cinta Sejati',
      'content':
          'Di balik semua kemewahan istana, hati Putri Pukes telah jatuh pada seorang pemuda desa sederhana bernama Mahmud. Pemuda itu bekerja sebagai petani di ladang dekat istana. Meski miskin, Mahmud memiliki hati yang tulus dan selalu bekerja keras untuk keluarganya.\n\n'
          'Mereka bertemu secara tidak sengaja di tepi danau, tempat Putri Pukes sering merenung. Dari pertemuan itu, tumbuh cinta yang tulus di antara mereka. Setiap hari, mereka bertemu diam-diam, berbagi cerita dan mimpi tentang masa depan.\n\n'
          'Namun, cinta mereka harus dijaga ketat. Sang ayah, Raja Tangkuban, tidak akan pernah merestui putrinya menikah dengan rakyat jelata. Putri Pukes dan Mahmud berjanji akan tetap bersama apapun yang terjadi.',
    },
    {
      'type': 'story',
      'title': 'Kutukan Abadi',
      'content':
          'Suatu hari, seorang pangeran dari negeri jauh datang dengan membawa jin saktinya. Ia sangat marah karena cintanya ditolak Putri Pukes. Dengan kesombongannya, sang pangeran mengutuk Putri Pukes.\n\n'
          '"Jika kau tidak mau menjadi permaisuriku, maka kau akan menjadi bagian dari bumi ini selamanya!" teriak sang pangeran dengan penuh amarah. Jin saktinya kemudian mengucapkan mantra, dan dalam sekejap mata, tubuh Putri Pukes mulai membatu.\n\n'
          'Tanah di bawah kakinya mulai retak, air jernih menyembur dari celah-celah tanah, dan perlahan terbentuk sebuah danau yang luas dan indah. Danau itu kini dikenal sebagai Danau Laut Tawar. Konon, roh Putri Pukes masih menjaga danau tersebut hingga kini.\n\n'
          'Masyarakat Gayo sangat menghormati danau ini. Mereka percaya bahwa Putri Pukes akan melindungi mereka yang menjaga kelestarian alamnya, namun akan murka pada siapa pun yang merusaknya. Hingga hari ini, legenda Putri Pukes masih hidup di hati masyarakat Aceh.',
    },
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      setState(() {
        _currentPage++;
      });
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      setState(() {
        _currentPage--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentPageData = _pages[_currentPage];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E9),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E9),
                
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF650109)),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Text(
                      'Kisah Putri Pukes',
                      style: TextStyle(
                        color: Color(0xFF650109),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48), // Balance the back button
                ],
              ),
            ),

            // Page Content
            Expanded(
              child: currentPageData['type'] == 'cover'
                  ? _buildCoverPage(currentPageData)
                  : _buildStoryPage(currentPageData),
            ),

            // Navigation Buttons
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Previous Button
                  ElevatedButton.icon(
                    onPressed: _currentPage > 0 ? _previousPage : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF650109),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey[300],
                      disabledForegroundColor: Colors.grey[600],
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_back, size: 20),
                    label: const Text(
                      'Kembali',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // Page Indicator
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF650109).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_currentPage + 1} / ${_pages.length}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF650109),
                      ),
                    ),
                  ),

                  // Next Button
                  ElevatedButton.icon(
                    onPressed:
                        _currentPage < _pages.length - 1 ? _nextPage : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF650109),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey[300],
                      disabledForegroundColor: Colors.grey[600],
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward, size: 20),
                    label: const Text(
                      'Lanjut',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoverPage(Map<String, dynamic> pageData) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Cover Image
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  pageData['image'],
                  height: 450,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 450,
                      width: 300,
                      decoration: BoxDecoration(
                        color: const Color(0xFF650109),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.menu_book,
                              size: 80, color: Colors.white),
                          SizedBox(height: 20),
                          Text(
                            'Putri Pukes',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Legenda Dari Aceh',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 30),
            
          ],
        ),
      ),
    );
  }

  Widget _buildStoryPage(Map<String, dynamic> pageData) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chapter Title
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF650109),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_stories, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Text(
                  pageData['title'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Story Content
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              pageData['content'],
              style: const TextStyle(
                fontSize: 16,
                height: 1.8,
                color: Colors.black87,
                letterSpacing: 0.3,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

