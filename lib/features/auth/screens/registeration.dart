// import 'package:flutter/material.dart';
// import 'package:ineed_provider/features/auth/screens/locationPermission.dart';
// import 'package:ineed_provider/theme/app_theme.dart';

// class Registeration extends StatefulWidget {
//   const Registeration({super.key});

//   @override
//   State<Registeration> createState() => _RegisterationState();
// }

// class _RegisterationState extends State<Registeration> {
//   final _formKey = GlobalKey<FormState>();

//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();

//   String? _selectedGender; // "male", "female", "other"

//   @override
//   void dispose() {
//     _fullNameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   void _onContinue() {
//     if (!_formKey.currentState!.validate()) return;
//     if (_selectedGender == null) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Please select gender')));
//       return;
//     }

//     // This is the payload (without lat/long) that matches the API
//     final Map<String, dynamic> registrationData = {
//       "email": _emailController.text.trim(),
//       "password": _passwordController.text.trim(),
//       "full_name": _fullNameController.text.trim(),
//       "phone_number": _phoneController.text.trim(),
//       "gender": _selectedGender,
//       "role": "service_provider", // fixed as per your requirement
//     };

//     // TODO: Pass `registrationData` to LocationPermissionScreen,
//     // and after getting latitude/longitude, call the API:
//     // registrationData["latitude"] = lat;
//     // registrationData["longitude"] = lng;

//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => LocationPermissionScreen(
//           // If you want to pass this forward, add a parameter in that screen.
//           // registrationData: registrationData,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: const Icon(Icons.arrow_back, color: Colors.black),
//         actions: const [
//           Padding(
//             padding: EdgeInsets.only(right: 16),
//             child: Center(
//               child: Text(
//                 "Skip",
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 10),

//               /// Logo
//               Center(child: Image.asset("assets/images/logo.png", height: 60)),

//               const SizedBox(height: 30),

//               /// Title
//               const Text(
//                 "Complete your profile",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(height: 4),
//               const Text(
//                 "Fill below details",
//                 style: TextStyle(fontSize: 14, color: AppColors.textLight),
//               ),

//               const SizedBox(height: 24),

//               /// Full Name (full_name)
//               _inputField(
//                 label: "Full Name*",
//                 hint: "e.g Vinay H",
//                 controller: _fullNameController,
//                 keyboardType: TextInputType.name,
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Full name is required";
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),

//               /// Email
//               _inputField(
//                 label: "Email*",
//                 hint: "example@gmail.com",
//                 controller: _emailController,
//                 keyboardType: TextInputType.emailAddress,
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Email is required";
//                   }
//                   if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value.trim())) {
//                     return "Enter a valid email";
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),

//               /// Phone Number (phone_number)
//               _inputField(
//                 label: "Phone Number*",
//                 hint: "+919871540211",
//                 controller: _phoneController,
//                 keyboardType: TextInputType.phone,
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Phone number is required";
//                   }
//                   // Add more phone validation as needed
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),

//               /// Password
//               _inputField(
//                 label: "Password*",
//                 hint: "Enter password",
//                 controller: _passwordController,
//                 obscureText: true,
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return "Password is required";
//                   }
//                   if (value.trim().length < 6) {
//                     return "Password must be at least 6 characters";
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),

//               /// Gender Dropdown
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Gender*",
//                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//                   ),
//                   const SizedBox(height: 6),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(14),
//                       border: Border.all(color: Colors.grey.shade300),
//                     ),
//                     child: DropdownButtonFormField<String>(
//                       value: _selectedGender,
//                       decoration: const InputDecoration(
//                         border: InputBorder.none,
//                       ),
//                       hint: const Text(
//                         "Select gender",
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                       items: const [
//                         DropdownMenuItem(value: "male", child: Text("Male")),
//                         DropdownMenuItem(
//                           value: "female",
//                           child: Text("Female"),
//                         ),
//                         DropdownMenuItem(value: "other", child: Text("Other")),
//                       ],
//                       onChanged: (value) {
//                         setState(() {
//                           _selectedGender = value;
//                         });
//                       },
//                       validator: (value) {
//                         if (value == null) {
//                           return "Please select gender";
//                         }
//                         return null;
//                       },
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               /// Terms Text
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   Icon(Icons.verified_user, size: 18, color: Colors.grey),
//                   SizedBox(width: 8),
//                   Expanded(
//                     child: Text(
//                       "We'll send you a code to Terms of Services and verify your account",
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: AppColors.textLight,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               const Spacer(),

//               /// Continue Button
//               SizedBox(
//                 width: double.infinity,
//                 height: 56,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.primary,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(28),
//                     ),
//                     elevation: 0,
//                   ),
//                   onPressed: _onContinue,
//                   child: const Text(
//                     "Continue",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _inputField({
//     required String label,
//     required String hint,
//     required TextEditingController controller,
//     String? Function(String?)? validator,
//     TextInputType keyboardType = TextInputType.text,
//     bool obscureText = false,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//         ),
//         const SizedBox(height: 6),
//         Container(
//           height: 52,
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(14),
//             border: Border.all(color: Colors.grey.shade300),
//           ),
//           child: Center(
//             child: TextFormField(
//               controller: controller,
//               validator: validator,
//               keyboardType: keyboardType,
//               obscureText: obscureText,
//               decoration: InputDecoration(
//                 hintText: hint,
//                 border: InputBorder.none,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:ineed_provider/config.dart';
import 'package:ineed_provider/features/auth/screens/locationPermission.dart';
import 'package:ineed_provider/storage/auth_storage.dart';
import 'package:ineed_provider/theme/app_theme.dart'; // <-- import

class Registeration extends StatefulWidget {
  const Registeration({super.key});

  @override
  State<Registeration> createState() => _RegisterationState();
}

class _RegisterationState extends State<Registeration> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? _selectedGender;
  bool _isLoading = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final url = Uri.parse(ApiEndpoints.register);
      final body = {
        "email": _emailController.text.trim(),
        "password": _passwordController.text.trim(),
        "full_name": _fullNameController.text.trim(),
        "phone_number": _phoneController.text.trim(),
        "gender": _selectedGender,
        "role": "service_provider",
        "latitude": 17.38114,
        "longitude": 79.116671,
      };

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      debugPrint('Register status: ${response.statusCode}');
      debugPrint('Register body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> json =
            jsonDecode(response.body) as Map<String, dynamic>;

        // Safely go down to response.tokens
        final tokens =
            (json['response'] as Map<String, dynamic>?)?['tokens']
                as Map<String, dynamic>?;

        final String? accessToken = tokens?['access'] as String?;
        final String? refreshToken = tokens?['refresh'] as String?;

        debugPrint('accessToken from register = $accessToken');

        if (accessToken != null) {
          await AuthStorage.saveTokens(
            accessToken: accessToken,
            refreshToken: refreshToken,
          );
        } else {
          debugPrint('No access token found in register response. Check keys.');
        }

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration successful')),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const LocationPermissionScreen(),
          ),
        );
      } else {
        // handle error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Registration failed (${response.statusCode})'),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // ... keep the rest of your build method / UI as in the previous version ...
    // Only _register() changed to use ApiEndpoints.register
    // (to keep answer short, I’m not repeating the whole widget tree)
    // If you want, I can re-paste the full widget with no omissions.
    return Scaffold(
      backgroundColor: AppColors.background,

      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   leading: const Icon(Icons.arrow_back, color: Colors.black),
      //   title: const Text("Register", style: TextStyle(color: Colors.black)),
      // ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              Center(child: Image.asset("assets/images/logo.png", height: 100)),
              const SizedBox(height: 30),
              const Text(
                "Complete your profile",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              const Text(
                "Fill below details",
                style: TextStyle(fontSize: 14, color: AppColors.textLight),
              ),
              const SizedBox(height: 24),

              _inputField(
                label: "Full Name*",
                hint: "e.g Vinay H",
                controller: _fullNameController,
                keyboardType: TextInputType.name,
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? "Full name is required"
                    : null,
              ),
              const SizedBox(height: 16),

              _inputField(
                label: "Email*",
                hint: "example@gmail.com",
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Email is required";
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value.trim())) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              _inputField(
                label: "Phone Number*",
                hint: "+919871540211",
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? "Phone number is required"
                    : null,
              ),
              const SizedBox(height: 16),

              _inputField(
                label: "Password*",
                hint: "Enter password",
                controller: _passwordController,
                obscureText: true,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Password is required";
                  }
                  if (value.trim().length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Gender*",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: DropdownButtonFormField<String>(
                      value: _selectedGender,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                      ),
                      hint: const Text(
                        "Select gender",
                        style: TextStyle(color: Colors.grey),
                      ),
                      items: const [
                        DropdownMenuItem(value: "male", child: Text("Male")),
                        DropdownMenuItem(
                          value: "female",
                          child: Text("Female"),
                        ),
                        DropdownMenuItem(value: "other", child: Text("Other")),
                      ],
                      onChanged: (value) => setState(() {
                        _selectedGender = value;
                      }),
                      validator: (value) =>
                          value == null ? "Please select gender" : null,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.verified_user, size: 18, color: Colors.grey),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "We'll send you a code to Terms of Services and verify your account",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textLight,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    elevation: 0,
                  ),
                  onPressed: _isLoading ? null : _register,
                  child: _isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          "Continue",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 30),
            ],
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
    bool obscureText = false,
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
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Center(
            child: TextFormField(
              controller: controller,
              validator: validator,
              keyboardType: keyboardType,
              obscureText: obscureText,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
