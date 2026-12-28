import 'dart:math';

import 'package:bloc_api/core/bloc/stream_bloc/stream_bloc.dart';
import 'package:bloc_api/core/bloc/subject_bloc/subject_bloc.dart';
import 'package:bloc_api/core/service/urls.dart';
import 'package:bloc_api/ui/theme/app_theme.dart';
import 'package:bloc_api/ui/view/authentication/email_verify_screen.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../core/bloc/address/city_bloc/city_bloc.dart';
import '../../../core/bloc/address/country_bloc/country_bloc.dart';
import '../../../core/bloc/address/state_bloc/state_bloc.dart';
import '../../../core/bloc/auth/register_bloc/register_bloc.dart';
import '../../widget/common_button.dart';
import '../../widget/common_snackbar.dart';
import '../../widget/common_textfield.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _registerKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final mobileController = TextEditingController();
  final countryController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final universityController = TextEditingController();
  final collegeController = TextEditingController();
  final languageController = TextEditingController();
  final otherController = TextEditingController();
  final streamController = TextEditingController();
  final subjectsController = TextEditingController();
  final ValueNotifier<bool> _obscurePassword = ValueNotifier(true);

  int countryValue = 0;
  int stateValue = 0;
  int cityValue = 0;
  String? streamValue;
  String? subjectValue;

  final Random _random = Random();
  int randomNumber = 0;

  void generateRandomNumber() {
    randomNumber = 1000 + _random.nextInt(9000);
  }

  @override
  void initState() {
    super.initState();
    callApi();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    mobileController.dispose();
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    universityController.dispose();
    collegeController.dispose();
    languageController.dispose();
    otherController.dispose();
    streamController.dispose();
    subjectsController.dispose();
    _obscurePassword.dispose();
    super.dispose();
  }

  void callApi() {
    BlocProvider.of<CountryBloc>(context)
        .add(const UserCountryEvent(url: Urls.country));

    if (countryValue != 0) {
      BlocProvider.of<StateBloc>(context).add(UserStateEvent(
        url: Urls.state,
        countryId: countryValue.toString(),
      ));
    }

    if (stateValue != 0) {
      BlocProvider.of<CityBloc>(context).add(UserCityEvent(
        url: Urls.city,
        stateId: stateValue.toString(),
      ));
    }

    BlocProvider.of<StreamBloc>(context)
        .add(const UserStreamEvent(url: Urls.streams));

    if (streamValue != null) {
      BlocProvider.of<SubjectBloc>(context).add(UserSubjectEvent(
        url: Urls.subject,
        uuid: streamValue.toString(),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text("Create Account"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Join Notes Hub",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Fill in your details to get started.",
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              _registerForm(),
              const SizedBox(height: 12),
              BlocConsumer<RegisterScreenBloc, RegisterState>(
                listener: (context, state) {
                  if (state is RegisterSuccess) {
                    showSnackBar(
                      context: context,
                      isError: false,
                      message: state.registerModel.message ??
                          "Registered successfully",
                    );
                    Get.to(() => EmailVerifiedScreen(
                          email: emailController.text.trim(),
                          isSignUp: true,
                        ));
                  } else if (state is RegisterFailed) {
                    showSnackBar(
                      context: context,
                      isError: true,
                      message: state.error,
                    );
                  }
                },
                builder: (context, state) {
                  return CustomBtn(
                    loading: state is RegisterLoading,
                    name: "Sign Up",
                    onTap: () {
                      generateRandomNumber();
                      BlocProvider.of<RegisterScreenBloc>(context).add(
                        UserSignUpEvent(
                          url: Urls.register,
                          body: {
                            "email": emailController.text.trim(),
                            "password": passwordController.text,
                            "name": nameController.text.trim(),
                            "mobile": mobileController.text.trim(),
                            "university_name": universityController.text.trim(),
                            "college_name": collegeController.text.trim(),
                            "preferred_language":
                                languageController.text.trim(),
                            "other_information": otherController.text.trim(),
                            "country": countryValue.toString(),
                            "state": stateValue.toString(),
                            "city": cityValue.toString(),
                            "stream_uuid": streamValue.toString(),
                            "subjects": subjectValue.toString(),
                            "access_token": randomNumber,
                          },
                        ),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginPage()),
                      );
                    },
                    child: const Text(
                      "Sign In",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppTheme.primary,
          letterSpacing: 0.4,
        ),
      ),
    );
  }

  Widget _registerForm() {
    return Form(
      key: _registerKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader("ACCOUNT DETAILS"),
          CustomField(
            controller: nameController,
            label: "Full Name",
            hint: "Enter your full name",
            prefixIcon: const Icon(Icons.person_outline,
                color: AppTheme.textSecondary, size: 20),
            autofillHints: const [AutofillHints.name],
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
          ),
          CustomField(
            controller: emailController,
            label: "Email Address",
            hint: "you@example.com",
            prefixIcon: const Icon(Icons.email_outlined,
                color: AppTheme.textSecondary, size: 20),
            autofillHints: const [AutofillHints.email],
            keyboardType: TextInputType.emailAddress,
          ),
          CustomField(
            controller: mobileController,
            label: "Mobile Number",
            hint: "Enter mobile number",
            prefixIcon: const Icon(Icons.phone_outlined,
                color: AppTheme.textSecondary, size: 20),
            autofillHints: const [AutofillHints.telephoneNumber],
            keyboardType: TextInputType.phone,
          ),
          ValueListenableBuilder(
            valueListenable: _obscurePassword,
            builder: (context, obscure, _) {
              return CustomField(
                controller: passwordController,
                label: "Password",
                hint: "Create a password",
                prefixIcon: const Icon(Icons.lock_outline,
                    color: AppTheme.textSecondary, size: 20),
                suffixIcon: IconButton(
                  icon: Icon(
                    obscure
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: AppTheme.textSecondary,
                    size: 20,
                  ),
                  onPressed: () =>
                      _obscurePassword.value = !_obscurePassword.value,
                ),
                obscureText: obscure,
                autofillHints: const [AutofillHints.password],
                keyboardType: TextInputType.visiblePassword,
              );
            },
          ),
          const SizedBox(height: 8),
          _sectionHeader("LOCATION"),
          CustomField(
            controller: countryController,
            label: "Country",
            hint: "Select country",
            prefixIcon: const Icon(Icons.public_outlined,
                color: AppTheme.textSecondary, size: 20),
            suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: AppTheme.textSecondary),
            readOnly: true,
            onTap: () => countryBottomSheet(context),
          ),
          CustomField(
            controller: stateController,
            label: "State",
            hint: "Select state",
            prefixIcon: const Icon(Icons.map_outlined,
                color: AppTheme.textSecondary, size: 20),
            suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: AppTheme.textSecondary),
            readOnly: true,
            onTap: () {
              callApi();
              stateBottomSheet(context);
            },
          ),
          CustomField(
            controller: cityController,
            label: "City",
            hint: "Select city",
            prefixIcon: const Icon(Icons.location_city_outlined,
                color: AppTheme.textSecondary, size: 20),
            suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: AppTheme.textSecondary),
            readOnly: true,
            onTap: () {
              callApi();
              cityBottomSheet();
            },
          ),
          const SizedBox(height: 8),
          _sectionHeader("ACADEMIC INFORMATION"),
          CustomField(
            controller: universityController,
            label: "University",
            hint: "Enter university name",
            prefixIcon: const Icon(Icons.account_balance_outlined,
                color: AppTheme.textSecondary, size: 20),
            keyboardType: TextInputType.text,
          ),
          CustomField(
            controller: collegeController,
            label: "College",
            hint: "Enter college name",
            prefixIcon: const Icon(Icons.school_outlined,
                color: AppTheme.textSecondary, size: 20),
            keyboardType: TextInputType.text,
          ),
          CustomField(
            controller: streamController,
            label: "Stream",
            hint: "Select stream",
            prefixIcon: const Icon(Icons.category_outlined,
                color: AppTheme.textSecondary, size: 20),
            suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: AppTheme.textSecondary),
            readOnly: true,
            onTap: streamsBottomSheet,
          ),
          CustomField(
            controller: subjectsController,
            label: "Subject",
            hint: "Select subject",
            prefixIcon: const Icon(Icons.menu_book_outlined,
                color: AppTheme.textSecondary, size: 20),
            suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: AppTheme.textSecondary),
            readOnly: true,
            onTap: subjectBottomSheet,
          ),
          CustomField(
            controller: languageController,
            label: "Preferred Language",
            hint: "e.g. English",
            prefixIcon: const Icon(Icons.translate_outlined,
                color: AppTheme.textSecondary, size: 20),
            autofillHints: const [AutofillHints.language],
            keyboardType: TextInputType.text,
          ),
          CustomField(
            controller: otherController,
            label: "Other Information",
            hint: "Optional notes or bio",
            prefixIcon: const Icon(Icons.info_outline,
                color: AppTheme.textSecondary, size: 20),
            keyboardType: TextInputType.text,
          ),
        ],
      ),
    );
  }

  void _showSelectionSheet({
    required String title,
    required Widget content,
  }) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.55,
            child: Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 12, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded,
                            color: AppTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                Expanded(child: content),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _sheetMessage(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 15),
        ),
      ),
    );
  }

  void countryBottomSheet(BuildContext context) {
    _showSelectionSheet(
      title: "Select Country",
      content: BlocBuilder<CountryBloc, CountryState>(
        builder: (context, state) {
          if (state is CountryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CountrySuccess) {
            final items = state.country.data ?? [];
            if (items.isEmpty) return _sheetMessage("No countries found");
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final name = items[index].name ?? "";
                final id = items[index].id ?? 0;
                return ListTile(
                  title: Text(name,
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                  trailing: countryValue == id
                      ? const Icon(Icons.check_rounded, color: AppTheme.primary)
                      : null,
                  onTap: () {
                    countryController.text = name;
                    countryValue = id;
                    stateController.clear();
                    stateValue = 0;
                    cityController.clear();
                    cityValue = 0;
                    callApi();
                    Navigator.pop(context);
                  },
                );
              },
            );
          } else if (state is CountryFailed) {
            return _sheetMessage(state.error);
          }
          return _sheetMessage("No data found");
        },
      ),
    );
  }

  void stateBottomSheet(BuildContext context) {
    _showSelectionSheet(
      title: "Select State",
      content: BlocBuilder<StateBloc, StateState>(
        builder: (context, state) {
          if (state is StateLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StateSuccess) {
            final items = state.states.data ?? [];
            if (items.isEmpty) return _sheetMessage("No states found");
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final name = items[index].name ?? "";
                final id = items[index].id ?? 0;
                return ListTile(
                  title: Text(name,
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                  trailing: stateValue == id
                      ? const Icon(Icons.check_rounded, color: AppTheme.primary)
                      : null,
                  onTap: () {
                    stateController.text = name;
                    stateValue = id;
                    cityController.clear();
                    cityValue = 0;
                    callApi();
                    Navigator.pop(context);
                  },
                );
              },
            );
          } else if (state is StateFailed) {
            return _sheetMessage("Failed to load states");
          }
          if (countryValue == 0) {
            return _sheetMessage("Please select a Country first");
          }
          return _sheetMessage("No data found");
        },
      ),
    );
  }

  void cityBottomSheet() {
    _showSelectionSheet(
      title: "Select City",
      content: BlocBuilder<CityBloc, CityState>(
        builder: (context, state) {
          if (state is CityLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CitySuccess) {
            final items = state.cityModel.data ?? [];
            if (items.isEmpty) return _sheetMessage("No cities found");
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final name = items[index].name ?? "";
                final id = items[index].id ?? 0;
                return ListTile(
                  title: Text(name,
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                  trailing: cityValue == id
                      ? const Icon(Icons.check_rounded, color: AppTheme.primary)
                      : null,
                  onTap: () {
                    cityController.text = name;
                    cityValue = id;
                    Navigator.pop(context);
                  },
                );
              },
            );
          } else if (state is CityFailed) {
            return _sheetMessage("Failed to load cities");
          }
          if (stateValue == 0) {
            return _sheetMessage("Please select a State first");
          }
          return _sheetMessage("No data found");
        },
      ),
    );
  }

  void streamsBottomSheet() {
    _showSelectionSheet(
      title: "Select Stream",
      content: BlocBuilder<StreamBloc, StreamState>(
        builder: (context, state) {
          if (state is StreamLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StreamSuccess) {
            final items = state.streamData.data ?? [];
            if (items.isEmpty) return _sheetMessage("No streams found");
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final name = items[index].title ?? "";
                final id = items[index].uuid ?? "";
                return ListTile(
                  title: Text(name,
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                  trailing: streamValue == id.toString()
                      ? const Icon(Icons.check_rounded, color: AppTheme.primary)
                      : null,
                  onTap: () {
                    streamController.text = name;
                    streamValue = id.toString();
                    subjectsController.clear();
                    subjectValue = null;
                    callApi();
                    Navigator.pop(context);
                  },
                );
              },
            );
          } else if (state is StreamFailed) {
            return _sheetMessage("Failed to load streams");
          }
          return _sheetMessage("No data found");
        },
      ),
    );
  }

  void subjectBottomSheet() {
    _showSelectionSheet(
      title: "Select Subject",
      content: BlocBuilder<SubjectBloc, SubjectState>(
        builder: (context, state) {
          if (state is SubjectLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is SubjectSuccess) {
            final items = state.subject.data ?? [];
            if (items.isEmpty) return _sheetMessage("No subjects found");
            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final name = items[index].title ?? "";
                final id = items[index].uuid ?? "";
                return ListTile(
                  title: Text(name,
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                  trailing: subjectValue == id.toString()
                      ? const Icon(Icons.check_rounded, color: AppTheme.primary)
                      : null,
                  onTap: () {
                    subjectsController.text = name;
                    subjectValue = id.toString();
                    Navigator.pop(context);
                  },
                );
              },
            );
          } else if (state is SubjectFailed) {
            return _sheetMessage("Failed to load subjects");
          }
          if (streamValue == null) {
            return _sheetMessage("Please select a Stream first");
          }
          return _sheetMessage("No data found");
        },
      ),
    );
  }
}
