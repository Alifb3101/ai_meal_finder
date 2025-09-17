import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../bloc/meal_analysis_bloc.dart';
import '../../../../bloc/meal_analysis_event.dart';
import '../../../../bloc/meal_analysis_state.dart';
import '../../../../core/utils/image_utils.dart';

class MealCameraPage extends StatefulWidget {
  const MealCameraPage({super.key});

  @override
  _MealCameraPageState createState() => _MealCameraPageState();
}

class _MealCameraPageState extends State<MealCameraPage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _image;

  Future<void> _takePhoto() async {
    var status = await Permission.camera.request();
    if (status.isGranted) {
      final image = await _picker.pickImage(source: ImageSource.camera, imageQuality: 85);
      if (image != null) {
        setState(() {
          _image = image;
        });

        final base64Image = await convertImageToBase64(File(image.path));

        context.read<MealAnalysisBloc>().add(
          AnalyzeMealEvent(base64Image),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Camera permission is required to take photos')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Meal Analyzer', style: TextStyle(color: Colors.white),),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2ECC71), Color(0xFF16A085)]
              ,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Image preview with overlay for loading
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.grey[200],
                    image: _image != null
                        ? DecorationImage(
                      image: FileImage(File(_image!.path)),
                      fit: BoxFit.cover,
                    )
                        : null,
                  ),
                  child: _image == null
                      ? const Center(
                    child: Text(
                      'No image selected',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  )
                      : null,
                ),
                BlocBuilder<MealAnalysisBloc, MealAnalysisState>(
                  builder: (context, state) {
                    if (state is MealAnalysisLoading) {
                      return Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black38,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: CircularProgressIndicator(color: Colors.white),
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _takePhoto,
              icon: const Icon(Icons.camera_alt, color: Colors.white),
              label: const Text('Take Photo', style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<MealAnalysisBloc, MealAnalysisState>(
                builder: (context, state) {
                  if (state is MealAnalysisInitial) {
                    return const Center(
                      child: Text(
                        'Take a photo to analyze your meal',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  if (state is MealAnalysisFailure) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  if (state is MealAnalysisSuccess) {
                    final meal = state.meal;
                    return SingleChildScrollView(
                      padding: const EdgeInsets.only(top: 8),
                      child: Card(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 4,
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(meal.name,
                                  style: const TextStyle(
                                      fontSize: 22, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(
                                meal.description.isEmpty
                                    ? "No description available."
                                    : meal.description,
                                style: const TextStyle(fontSize: 16),
                              ),
                              const Divider(height: 24, thickness: 1),
                              const Text('Nutrients',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              ...meal.nutrients.entries.map(
                                    (e) => Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(e.key, style: const TextStyle(fontSize: 16)),
                                      Text(e.value.toString(),
                                          style: const TextStyle(
                                              fontSize: 16, fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                ),
                              ),
                              const Divider(height: 24, thickness: 1),
                              const Text('Ingredients',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(meal.ingredients.join(', '),
                                  style: const TextStyle(fontSize: 16)),
                              const SizedBox(height: 12),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
