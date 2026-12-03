import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const SanskritAksharaApp());
}

class SanskritAksharaApp extends StatelessWidget {
  const SanskritAksharaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sanskrit Akshara',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFAF8F3),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7045A5),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color purple = Color(0xFF7045A5);
  static const Color dark = Color(0xFF29233A);
  static const Color orange = Color(0xFFE99A48);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: purple,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Center(
                      child: Text(
                        'अ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sanskrit Akshara',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: dark,
                        ),
                      ),
                      Text(
                        'Handwritten Character Recognition',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.account_circle_outlined,
                    size: 30,
                    color: dark,
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // Welcome section
              const Text(
                'नमस्ते!',
                style: TextStyle(
                  fontSize: 19,
                  color: purple,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Discover the beauty of\nSanskrit characters.',
                style: TextStyle(
                  fontSize: 29,
                  height: 1.3,
                  fontWeight: FontWeight.bold,
                  color: dark,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Recognize handwritten Devanagari characters '
                'with the help of intelligent image recognition.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 25),

              // Main recognition card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7045A5),
                      Color(0xFF9A70C7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CHARACTER RECOGNITION',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        letterSpacing: 1.3,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Explore every Akshara',
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Upload a handwritten character '
                      'and discover its identity.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const RecognitionScreen(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.document_scanner),
                        label: const Text('Recognize Character'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: purple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Features
              const Text(
                'What you can do',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: dark,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: featureCard(
                      Icons.camera_alt_outlined,
                      'Capture',
                      'Take a photo of handwriting',
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: featureCard(
                      Icons.image_outlined,
                      'Upload',
                      'Choose an image from gallery',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 13),

              Row(
                children: [
                  Expanded(
                    child: featureCard(
                      Icons.auto_awesome_outlined,
                      'Recognize',
                      'Identify handwritten characters',
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: featureCard(
                      Icons.history,
                      'History',
                      'View previous recognitions',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Sanskrit section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1EAF8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: [
                    Text(
                      'अ आ इ ई उ ऊ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 27,
                        color: purple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Preserving the beauty of Sanskrit, '
                      'one character at a time.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: dark,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'Sanskrit Akshara  •  Version 1.0',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget featureCard(
    IconData icon,
    String title,
    String description,
  ) {
    return Container(
      height: 125,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFEDE8F2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: purple, size: 25),
          const SizedBox(height: 9),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

// Recognition Screen
class RecognitionScreen extends StatefulWidget {
  const RecognitionScreen({super.key});

  @override
  State<RecognitionScreen> createState() =>
      _RecognitionScreenState();
}
class _RecognitionScreenState extends State<RecognitionScreen> {
  final ImagePicker _picker = ImagePicker();

  Uint8List? _imageBytes;
  String? _imageName;
  bool _loading = false;

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 90,
      );
      if (image == null) return;
      final bytes = await image.readAsBytes();

      setState((){
        _imageBytes = bytes;
        _imageName = image.name;
    
      });

    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to select image: $e')),

      );
    } 

    
  }
  void removeImage() {
    setState(() {
      _imageBytes = null;
      _imageName = null;

    });
  }
  @override
  Widget build(BuildContext context){
    const purple = Color(0xFFF045A5);

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F3),
      appBar: AppBar(
        title: const Text(
          'Recognize Character',
          style: TextStyle(fontWeight: FontWeight.bold),

        ),
        backgroundColor: const Color(0xFFFAF8F3),

      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upload your handwriting',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            const Text(
              'Select an image containing a handwritten '
              'Devanagri character.',
              style: TextStyle(
                color: Colors.black54,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              height: 260,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFFD8CBE9),
                  width: 1.5,

                ),
              ),
              child: _imageBytes == null
                  ? const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        size: 55,
                        color: purple,
                      ),
                      SizedBox(height: 15),
                      Text(
                        'No image selected',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Your image preview will appear here',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  )
                : Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: SizedBox(
                        width: double.infinity,
                        height: double.infinity,
                        child: Image.memory(
                          _imageBytes!,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      top: 10,
                      child: IconButton.filled(
                        onPressed: removeImage,
                        icon: const Icon(Icons.close),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

            ),
            if (_imageName != null) ...[
              const SizedBox(height: 10),
              Text(
                'Selected: $_imageName',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                ),
              ),
            ],
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _loading
                ? null
                : () => pickImage(ImageSource.gallery),
                icon: const Icon(Icons.image_outlined),
                label: const Text('Choose from Gallery'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: purple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
          
              ),
            ),
            const SizedBox(height :13),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: _loading
                    ? null
                    : () => pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: const Text('Capture with camera'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: purple,
                      side: const BorderSide(color: purple),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),

                      ),
                    ),
              ),
               
            ),
            const SizedBox(height: 22),

            if (_imageBytes != null)
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _loading
                    ? null
                    : () => pickImage(ImageSource.camera),
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Capture with Camera'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: purple,
                  side: const BorderSide(color: purple),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),

                  ),
                ), 
              ),
            ),
            const SizedBox(height: 22),
            if (_imageBytes != null)
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Image uploaded! AI recognition '
                          'will be connected in the next stage.',
                        ),
                      ),
                    );
                  },  
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('Recognize Character'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE99A48),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
                    const SizedBox(height: 20),
                    const Center(
                      child: Text(
                        'Powered by Sanskrit Akshara',
                        style: TextStyle(
                          color:Colors.grey,
                          fontSize: 11,
                        ),
                      ),
                    ),
          ],
                ),
              )
          
        
      

    );

    
  }
}
