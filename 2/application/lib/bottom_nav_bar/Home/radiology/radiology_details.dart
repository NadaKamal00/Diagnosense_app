import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class RadiologyDetailsScreen extends StatefulWidget {
  const RadiologyDetailsScreen({super.key});

  @override
  State<RadiologyDetailsScreen> createState() => _RadiologyDetailsScreenState();
}

class _RadiologyDetailsScreenState extends State<RadiologyDetailsScreen> {
  final String assetPath = "assets/pdf/report.pdf";
  String localPath = "";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _prepareAssetPdf();
  }

  Future<void> _prepareAssetPdf() async {
    try {
      final dir = await getTemporaryDirectory();
      final file = File("${dir.path}/temp_asset_report.pdf");
      final data = await rootBundle.load(assetPath);
      final bytes = data.buffer.asUint8List();
      await file.writeAsBytes(bytes, flush: true);

      setState(() {
        localPath = file.path;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  Future<void> _downloadAndSaveFile() async {
    try {
      Directory? directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }

      final String savePath =
          "${directory!.path}/Radiology_Report_${DateTime.now().millisecondsSinceEpoch}.pdf";
      final File saveFile = File(savePath);

      final bytes = await File(localPath).readAsBytes();
      await saveFile.writeAsBytes(bytes);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("File saved to: ${saveFile.path}"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not save file to Downloads")),
      );
    }
  }

  Future<void> _shareFile() async {
    if (localPath.isNotEmpty) {
      await Share.shareXFiles([
        XFile(localPath, name: 'Radiology_Report.pdf'),
      ], text: 'Sharing my Radiology Report');
    }
  }

  @override
  Widget build(BuildContext context) {
    // تطبيق السيستم المعتمد للـ Responsive
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAff),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 56 * scaleFactor,
        leadingWidth: (isTablet ? 90 : 70) * scaleFactor,
        leading: Container(
          margin: EdgeInsets.only(left: (isTablet ? 20 : 12) * scaleFactor),
          alignment: Alignment.centerLeft,
          child: ClipOval(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: Padding(
                  padding: EdgeInsets.all(8 * scaleFactor),
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: const Color(0xFF0E1A34),
                    size: 20 * scaleFactor,
                  ),
                ),
              ),
            ),
          ),
        ),
        title: Text(
          'Radiology Report',
          style: TextStyle(
            color: const Color(0xFF0E1A34),
            fontWeight: FontWeight.bold,
            fontSize: 18 * scaleFactor,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          /// PDF Container
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(
                horizontal: (isTablet ? 30 : 20) * scaleFactor,
                vertical: 10 * scaleFactor,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12 * scaleFactor),
                border: Border(
                  top: BorderSide(
                    color: const Color(0xFF2563EB),
                    width: 5 * scaleFactor,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10 * scaleFactor,
                    offset: Offset(0, 5 * scaleFactor),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(12 * scaleFactor),
                ),
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : localPath.isNotEmpty
                    ? PDFView(
                  filePath: localPath,
                  enableSwipe: true,
                  swipeHorizontal: false,
                  autoSpacing: false,
                  pageFling: false,
                )
                    : const Center(child: Text("File not found")),
              ),
            ),
          ),

          /// Buttons Section
          Padding(
            padding: EdgeInsets.fromLTRB(
              (isTablet ? 30 : 20) * scaleFactor,
              15 * scaleFactor,
              (isTablet ? 30 : 20) * scaleFactor,
              (isTablet ? 25 : 15) * scaleFactor,
            ),
            child: Row(
              children: [
                // Save Button
                Expanded(
                  child: _buildActionButton(
                    label: 'Save PDF',
                    icon: Icons.file_download_outlined,
                    isPrimary: false,
                    scale: scaleFactor,
                    onPressed: localPath.isNotEmpty ? _downloadAndSaveFile : null,
                  ),
                ),
                SizedBox(width: 12 * scaleFactor),
                // Share Button
                Expanded(
                  child: _buildActionButton(
                    label: 'Share',
                    icon: Icons.share_outlined,
                    isPrimary: true,
                    scale: scaleFactor,
                    onPressed: localPath.isNotEmpty ? _shareFile : null,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10 * scaleFactor)
        ],
      ),
    );
  }

  /// ميثود موحدة للأزرار عشان نحافظ على نظافة الكود والتناسق
  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required bool isPrimary,
    required double scale,
    required VoidCallback? onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        size: 20 * scale,
        color: isPrimary ? Colors.white : const Color(0xFF0E1A34),
      ),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 14 * scale,
          fontWeight: FontWeight.w600,
          color: isPrimary ? Colors.white : const Color(0xFF0E1A34),
        ),
      ),
      style: ElevatedButton.styleFrom(
        elevation: isPrimary ? 2 : 0,
        backgroundColor: isPrimary ? const Color(0xFF2563EB) : Colors.white,
        padding: EdgeInsets.symmetric(vertical: 16 * scale),
        side: BorderSide(
          color: isPrimary ? Colors.transparent : const Color(0xFFCDCDCD),
          width: .8 * scale,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10 * scale),
        ),
      ),
    );
  }
}