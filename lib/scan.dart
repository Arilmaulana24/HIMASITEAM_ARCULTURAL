import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
    torchEnabled: false,
  );
  bool _handled = false;
  String? _scannedValue;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled) return;
    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;
    final String? value = barcodes.first.rawValue;
    if (value == null) return;

    // Update scanned value untuk ditampilkan
    setState(() {
      _scannedValue = value;
    });

    // Debug: print QR code yang terdeteksi
    print('QR Code terdeteksi: $value');

    final valueLower = value.toLowerCase();
    
    // Cek QR code dan arahkan ke model 3D yang sesuai
    String? title;
    String? glbPath;
    String? description;

    // Putri Pukes - asblr.com/FnnVIv
    if (valueLower.contains('putripukes') || valueLower.contains('asblr.com/fnnviv')) {
      title = 'Putri Pukes';
      glbPath = 'assets/3d/putripukes.glb';
      description = 'Konon, di kaki Gunung Burni Telong hiduplah Putri Pukes, putri cantik dan baik hati dari kerajaan di dataran tinggi Gayo. Banyak pangeran memihangnya, termasuk seorang pangeran dari negeri jauh yang membawa jin ajib. Namun, Putri Pukes menolak semua karena ia mencintai pemuda desa sederhana.\n\n'
          'Namun, sang pangeran mengutuknya menjadi patung dari bumi. Seketika tanah retak dan mancarkan air jernih hingga terbentuklah Danau Laut Tawar. Putri Pukes dipercaya kini menjadi arwah penjaga danau, menjaga kelestarian alamnya.\n\n'
          'Hingga kini, masyarakat Gayo menghormati Danau tersebut karena diyakini roh Putri Pukes masih melindunginya dan akan murka pada siapa pun yang merusak alam di sekitarnya.';
    }
    // Rumah Adat Aceh - asblr.com/34JXYK
    else if (valueLower.contains('rumahadat') || valueLower.contains('asblr.com/34jxyk')) {
      title = 'Rumah Adat Aceh';
      glbPath = 'assets/3d/rumah.glb';
      description = 'Rumah Krong Bade atau Rumoh Aceh adalah rumah adat tradisional masyarakat Aceh yang memiliki arsitektur unik dan sarat makna filosofis. Rumah panggung ini dibangun tanpa paku, menggunakan sistem pasak dan tali dari bahan alami yang tahan gempa.\n\n'
          'Struktur rumah terdiri dari tiga bagian utama: seulasa (bagian bawah sebagai tempat penyimpanan), rumah inong (rumah induk di tengah), dan rumoh dapu (dapur di belakang). Atap rumah berbentuk pelana dengan sudut 45 derajat, melambangkan keseimbangan antara dunia dan akhirat.\n\n'
          'Rumah Aceh memiliki 3-5 ruangan tanpa sekat permanen, mencerminkan keterbukaan dan kebersamaan keluarga. Tangga ganjil berjumlah gasal (5, 7, atau 9 anak tangga) melambangkan kesempurnaan. Ukiran pada dinding dan tiang rumah menampilkan motif flora khas Aceh yang indah.\n\n'
          'Hingga kini, rumah adat ini tetap dilestarikan sebagai identitas budaya Aceh dan simbol ketahanan masyarakat Aceh dalam menghadapi berbagai tantangan sejarah.';
    }

    // Jika QR code valid, buka halaman 3D
    if (title != null && glbPath != null && description != null) {
      _handled = true;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => _ModelViewerPage(
            title: title!,
            glbAssetPath: glbPath!,
            description: description!,
          ),
        ),
      ).then((_) {
        // Allow scanning again after returning
        _handled = false;
        setState(() {
          _scannedValue = null;
        });
      });
    } else {
      // Tampilkan pesan jika QR code tidak cocok
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('QR Code tidak valid: $value'),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.orange,
        ),
      );
      // Reset setelah 2 detik
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _scannedValue = null;
          _handled = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Scan'),
        backgroundColor: const Color(0xFF650109),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => _controller.toggleTorch(),
          ),
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: () => _controller.switchCamera(),
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
          ),
          // Overlay dengan frame untuk scanning
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(
                  color: _scannedValue != null ? Colors.green : Colors.white,
                  width: 3,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          // Info text di bawah
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _scannedValue != null
                          ? 'Terdeteksi: $_scannedValue'
                          : 'Arahkan kamera ke QR Code',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModelViewerPage extends StatefulWidget {
  final String title;
  final String glbAssetPath;
  final String description;

  const _ModelViewerPage({
    required this.title,
    required this.glbAssetPath,
    required this.description,
  });

  @override
  State<_ModelViewerPage> createState() => _ModelViewerPageState();
}

class _ModelViewerPageState extends State<_ModelViewerPage> {
  bool _showInfo = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color(0xFF650109),
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          // Model 3D
          Center(
            child: ModelViewer(
              src: widget.glbAssetPath,
              alt: widget.title,
              ar: false,
              autoRotate: true,
              cameraControls: true,
              backgroundColor: Colors.white,
            ),
          ),
          // Info Card (Deskripsi) - Posisi di bawah
          if (_showInfo)
            Positioned(
              left: 16,
              right: 16,
              bottom: 80,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.5,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header dengan tombol close
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: const BoxDecoration(
                          color: Color(0xFF650109),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                widget.title,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _showInfo = false;
                                });
                              },
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Konten deskripsi dengan scroll
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            widget.description,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.5,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          // Tombol info - selalu muncul
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              backgroundColor: const Color(0xFF650109),
              onPressed: () {
                setState(() {
                  _showInfo = !_showInfo;
                });
              },
              child: Icon(
                _showInfo ? Icons.close : Icons.info_outline,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

