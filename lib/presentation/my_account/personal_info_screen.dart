import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/custom_drop_down.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:email_validator/email_validator.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({
    super.key,
    this.profilePic = const NetworkImage(
      "https://images.unsplash.com/photo-1771600093613-75193793d0c8?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwzfHx8ZW58MHx8fHx8",
    ),
  });
  static const String title = "/personalInfo";
  final ImageProvider<Object>? profilePic;
  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Personal Info"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 200,
                width: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: widget.profilePic!,
                    fit: BoxFit.cover,
                  ),
                ),
                child: Center(
                  child: IconButton.outlined(
                    onPressed: () {},
                    icon: Icon(Icons.camera_alt_outlined),
                  ),
                ),
              ),
              SizedBox(height: 40),
              InputField(
                controller: _nameController,
                labelText: "Name",
                keyboardType: TextInputType.text,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Name cannot be empty";
                  } else if (value.trim().length < 3) {
                    return "Name should contain at least 3 letters";
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 20),
              InputField(
                controller: _emailController,
                labelText: "Email",
                keyboardType: TextInputType.emailAddress,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                enabled: true,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Email section should not be empty";
                  } else if (!EmailValidator.validate(value)) {
                    return "Invalid Email Address";
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 20),
              InputField(
                controller: _phoneController,
                labelText: "Mobile Phone Number",
                keyboardType: TextInputType.phone,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,

                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter a valid phone number";
                  } else if (value.trim().length < 10 ||
                      value.trim().length > 11) {
                    return "Invalid Mobile Number";
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 20),
              CustomDropDown(onChanged: (value) {}),

              const SizedBox(height: 40),
              CustomButton(
                onPressed: () {},
                backgroundColor: Colors.deepPurple,
                text: "Save",
                borderRadius: 30,
                textColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
