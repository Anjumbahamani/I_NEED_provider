import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:ineed_provider/components/navigation_bar.dart';
import 'package:ineed_provider/config.dart'; // ApiEndpoints here
import 'package:ineed_provider/storage/auth_storage.dart';
import 'package:ineed_provider/theme/app_theme.dart';

class SubmitKycScreen extends StatefulWidget {
  const SubmitKycScreen({super.key});

  @override
  State<SubmitKycScreen> createState() => _SubmitKycScreenState();
}

class _SubmitKycScreenState extends State<SubmitKycScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _aadhaarNumberController =
      TextEditingController();
  final TextEditingController _professionalTitleController =
      TextEditingController();
  final TextEditingController _yearsOfExperienceController =
      TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  double _serviceRadiusKm = 5; // default radius

  // --------- CATEGORIES STATE (DYNAMIC FROM API) ---------
  List<_ServiceCategory> _categories = [];
  final Set<int> _selectedCategoryIds = {};
  bool _isCategoriesLoading = false;
  String? _categoriesError;
  // -------------------------------------------------------

  final ImagePicker _picker = ImagePicker();
  File? _profileImageFile;
  File? _aadhaarImageFile;

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  @override
  void dispose() {
    _aadhaarNumberController.dispose();
    _professionalTitleController.dispose();
    _yearsOfExperienceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickProfileImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _profileImageFile = File(picked.path);
      });
    }
  }

  Future<void> _pickAadhaarImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _aadhaarImageFile = File(picked.path);
      });
    }
  }

  // --------- FETCH CATEGORIES FROM API ---------
  Future<void> _fetchCategories() async {
    setState(() {
      _isCategoriesLoading = true;
      _categoriesError = null;
    });

    try {
      final accessToken = await AuthStorage.getAccessToken();
      final uri = Uri.parse(ApiEndpoints.categories);

      final headers = <String, String>{};
      if (accessToken != null) {
        headers['Authorization'] = 'Bearer $accessToken';
      }

      final res = await http.get(uri, headers: headers);

      debugPrint('Categories status: ${res.statusCode}');
      debugPrint('Categories body: ${res.body}');

      if (res.statusCode == 200) {
        final Map<String, dynamic> json =
            jsonDecode(res.body) as Map<String, dynamic>;

        final List<dynamic> list = json['response'] as List<dynamic>;

        setState(() {
          _categories = list
              .map((e) => _ServiceCategory.fromJson(e as Map<String, dynamic>))
              .toList();
        });
      } else {
        setState(() {
          _categoriesError = 'Failed to load categories (${res.statusCode})';
        });
      }
    } catch (e) {
      setState(() {
        _categoriesError = 'Error loading categories: $e';
      });
    } finally {
      if (mounted) {
        setState(() => _isCategoriesLoading = false);
      }
    }
  }
  // -------------------------------------------------------

  // ---------- KYC SUBMIT LOGIC HERE ----------
  Future<void> _submitKyc() async {
    debugPrint('KYC: Continue tapped');

    final isValid = _formKey.currentState!.validate();
    debugPrint('KYC: form valid = $isValid');
    if (!isValid) return;

    if (_profileImageFile == null) {
      debugPrint('KYC: profile image missing');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload profile picture')),
      );
      return;
    }

    if (_aadhaarImageFile == null) {
      debugPrint('KYC: Aadhaar image missing');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please upload Aadhaar document')),
      );
      return;
    }

    if (_selectedCategoryIds.isEmpty) {
      debugPrint('KYC: no services selected');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one service')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final accessToken = await AuthStorage.getAccessToken();
      debugPrint('KYC: accessToken from storage = $accessToken');

      if (accessToken == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Session expired. Please login again.')),
        );
        setState(() => _isSubmitting = false);
        return;
      }

      final uri = Uri.parse(ApiEndpoints.submitKyc);
      final request = http.MultipartRequest('POST', uri);
      request.headers['Authorization'] = 'Bearer $accessToken';

      // fields...
      request.fields['aadhaar_number'] = _aadhaarNumberController.text.trim();
      request.fields['professional_title'] = _professionalTitleController.text
          .trim();
      request.fields['years_of_experience'] = _yearsOfExperienceController.text
          .trim();
      request.fields['description'] = _descriptionController.text.trim();
      request.fields['service_radius_km'] = _serviceRadiusKm.toInt().toString();
      request.fields['service_categories'] = _selectedCategoryIds.join(',');

      // files...
      request.files.add(
        await http.MultipartFile.fromPath(
          'profile_picture',
          _profileImageFile!.path,
        ),
      );
      request.files.add(
        await http.MultipartFile.fromPath(
          'aadhaar_document',
          _aadhaarImageFile!.path,
        ),
      );

      final streamedResponse = await request.send();
      final responseBody = await streamedResponse.stream.bytesToString();

      debugPrint('KYC: statusCode = ${streamedResponse.statusCode}');
      debugPrint('KYC: body = $responseBody');

      if (streamedResponse.statusCode == 200 ||
          streamedResponse.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('KYC submitted successfully')),
        );
        // TODO: navigate to dashboard/home
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainNavigation()),
        );
      } else {
        String errorMessage = 'KYC failed (${streamedResponse.statusCode})';
        try {
          final decoded = jsonDecode(responseBody);
          if (decoded is Map && decoded.isNotEmpty) {
            if (decoded['message'] != null) {
              errorMessage = decoded['message'].toString();
            }
          }
        } catch (_) {}
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMessage)));
      }
    } catch (e) {
      debugPrint('KYC: exception = $e');
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }
  // ---------- END KYC SUBMIT LOGIC ----------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Complete KYC',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Upload Profile Photo
                Center(
                  child: InkWell(
                    onTap: _pickProfileImage,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: _profileImageFile != null
                              ? FileImage(_profileImageFile!)
                              : null,
                          child: _profileImageFile == null
                              ? const Icon(
                                  Icons.camera_alt,
                                  color: Colors.grey,
                                  size: 28,
                                )
                              : null,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Upload Profile Photo',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'This will be visible to customers',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                /// Aadhaar
                const Text(
                  'KYC DOCUMENT',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 8),
                _inputField(
                  label: 'Aadhaar Number*',
                  hint: 'Enter Aadhaar number',
                  controller: _aadhaarNumberController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Aadhaar number is required';
                    }
                    if (value.trim().length < 8) {
                      return 'Enter a valid Aadhaar number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: _pickAadhaarImage,
                  icon: const Icon(Icons.upload_file),
                  label: Text(
                    _aadhaarImageFile == null
                        ? 'Upload Aadhaar Document'
                        : 'Change Aadhaar Document',
                  ),
                ),
                if (_aadhaarImageFile != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, top: 4),
                    child: Text(
                      _aadhaarImageFile!.path
                          .split(Platform.pathSeparator)
                          .last,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),

                const SizedBox(height: 24),

                /// Professional details
                const Text(
                  'PROFESSIONAL DETAILS',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 8),
                _inputField(
                  label: 'Professional Title*',
                  hint: 'e.g. Plumber, Electrician',
                  controller: _professionalTitleController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Professional title is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                _inputField(
                  label: 'Years of Experience*',
                  hint: 'Enter number of years',
                  controller: _yearsOfExperienceController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Years of experience is required';
                    }
                    if (int.tryParse(value.trim()) == null) {
                      return 'Enter a valid number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                _inputField(
                  label: 'Description*',
                  hint: 'Describe your skills & services',
                  controller: _descriptionController,
                  maxLines: 4,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Description is required';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                /// Service categories
                const Text(
                  'SELECT YOUR SERVICES',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 8),

                if (_isCategoriesLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (_categoriesError != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _categoriesError!,
                          style: const TextStyle(color: Colors.red),
                        ),
                        TextButton(
                          onPressed: _fetchCategories,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                else if (_categories.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('No categories available'),
                  )
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _categories.map((cat) {
                      final selected = _selectedCategoryIds.contains(cat.id);
                      return ChoiceChip(
                        label: Text(cat.name),
                        selected: selected,
                        selectedColor: AppColors.primary.withOpacity(0.15),
                        onSelected: (bool value) {
                          setState(() {
                            if (value) {
                              _selectedCategoryIds.add(cat.id);
                            } else {
                              _selectedCategoryIds.remove(cat.id);
                            }
                          });
                        },
                        labelStyle: TextStyle(
                          color: selected ? AppColors.primary : Colors.black,
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      );
                    }).toList(),
                  ),

                const SizedBox(height: 24),

                /// Service area / radius
                const Text(
                  'SERVICE AREA',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Service Radius (km)',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Slider(
                        value: _serviceRadiusKm,
                        min: 1,
                        max: 30,
                        divisions: 29,
                        label: '${_serviceRadiusKm.toInt()} km',
                        activeColor: AppColors.primary,
                        onChanged: (value) {
                          setState(() => _serviceRadiusKm = value);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 60,
                      child: Text(
                        '${_serviceRadiusKm.toInt()} km',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                      elevation: 0,
                    ),
                    onPressed: _isSubmitting ? null : _submitKyc,
                    child: _isSubmitting
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Continue',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextFormField(
            controller: controller,
            validator: validator,
            keyboardType: keyboardType,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }
}

/// Category model
class _ServiceCategory {
  final int id;
  final String name;
  final String? icon;

  const _ServiceCategory({required this.id, required this.name, this.icon});

  factory _ServiceCategory.fromJson(Map<String, dynamic> json) {
    return _ServiceCategory(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      icon: json['icon'] as String?,
    );
  }
}
