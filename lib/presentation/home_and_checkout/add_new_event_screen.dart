import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:event_listing/main.dart';
import 'package:event_listing/presentation/home_and_checkout/map_picker_screen.dart';
import 'package:event_listing/presentation/home_and_checkout/service_controllers.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:event_listing/widgets/custom_drop_down.dart';
import 'package:event_listing/widgets/input_field.dart';
import 'package:event_listing/widgets/picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AddNewEventScreen extends ConsumerStatefulWidget {
  const AddNewEventScreen({super.key});

  @override
  ConsumerState<AddNewEventScreen> createState() => _AddNewEventScreenState();
}

class _AddNewEventScreenState extends ConsumerState<AddNewEventScreen> {
  final TextEditingController _eventTitleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  File? file;

  final List<DropdownMenuItem<String>> _seatOptions = [
    DropdownMenuItem(value: "10", child: Text("10")),
    DropdownMenuItem(value: "20", child: Text("20")),
    DropdownMenuItem(value: "50", child: Text("50")),
    DropdownMenuItem(value: "100", child: Text("100")),
    DropdownMenuItem(value: "200", child: Text("200")),
    DropdownMenuItem(value: "500", child: Text("500")),
    DropdownMenuItem(value: "1000", child: Text("1000")),
  ];

  @override
  void dispose() {
    _eventTitleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(eventControllerProvider, (previous, next) {
      next.whenOrNull(
        error: (error, stackTrace) {
          AwesomeDialog(
            context: context,
            animType: AnimType.scale,
            btnOkColor: Colors.red,
            dialogType: DialogType.error,
            title: "Error",
            desc: error.toString(),
          ).show();
        },
      );
    });

    final selectedLocation = ref.watch(locationProvider).value;
    final selectedDate = ref.watch(datePickerProvider);
    final selectedTime = ref.watch(timePickerProvider);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 12),
              AspectRatio(
                aspectRatio: 1,
                child: Consumer(
                  builder: (context, ref, child) {
                    final state = ref.watch(eventControllerProvider);

                    return state.when(
                      loading: () => const CircularProgressIndicator(),
                      data: (data) => buildImagePicker(),
                      error: (error, stackTrace) => buildImagePicker(),
                    );
                  },
                ),
              ),
              SizedBox(height: 24),
              InputField(
                controller: _eventTitleController,
                labelText: "Event Title",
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
                    return "Title cannot be empty";
                  } else if (value.trim().length < 3) {
                    return "Title should contain at least 3 letters";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              PickerField(
                label: selectedTime == null
                    ? "HH:MM"
                    : "${selectedTime.hour}:${selectedTime.minute.toString().padLeft(2, '0')}",
                value: selectedTime == null
                    ? "HH:MM"
                    : "${selectedTime.hour}:${selectedTime.minute.toString().padLeft(2, '0')}",
                onTap: () async {
                  final pickedTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (pickedTime != null) {
                    ref
                        .read(timePickerProvider.notifier)
                        .setTimeOfDay(pickedTime);
                  }
                },
              ),
              SizedBox(height: 20),
              PickerField(
                label: selectedDate == null
                    ? "DD/MM/YYYY"
                    : "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                value: selectedDate == null
                    ? "DD/MM/YYYY"
                    : "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2024),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null && picked.isBefore(DateTime.now())) {
                    AwesomeDialog(
                      context: context,
                      animType: AnimType.scale,
                      btnOkColor: Colors.red,
                      dialogType: DialogType.error,
                      title: "Invalid Date",
                      desc: "Please select a future date for the event.",
                    ).show();
                  }
                  if (picked != null) {
                    ref.read(datePickerProvider.notifier).setDateTime(picked);
                  }
                },
              ),
              SizedBox(height: 20),
              PickerField(
                label: ref
                    .watch(locationProvider)
                    .when(
                      data: (loc) => loc?.address ?? "Pick Location",
                      loading: () => "Loading location...",
                      error: (_, __) => "Pick Location",
                    ),
                value: ref
                    .watch(locationProvider)
                    .when(
                      data: (loc) => loc?.address ?? "Pick Location",
                      loading: () => "Loading location...",
                      error: (_, __) => "Pick Location",
                    ),
                onTap: () async {
                  final result = await context.push<Map<String, double>>(
                    MapPickerScreen.title,
                  );
                  if (result != null) {
                    final lat = result['lat']!;
                    final lon = result['lon']!;
                    await ref
                        .read(locationProvider.notifier)
                        .setManualLocation(lat, lon);
                  }
                },
              ),
              SizedBox(height: 20),
              CustomDropDown(
                onChanged: (value) {},
                initialValue: "100",
                labelText: "Number Of Seats",
                borderRadius: 30,
                dropDownItems: _seatOptions,
              ),
              SizedBox(height: 20),
              InputField(
                controller: _descriptionController,
                labelText: "Description",
                keyboardType: TextInputType.multiline,
                filled: false,
                maxLines: 10,
                minLines: 3,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Description cannot be empty";
                  }
                  return null;
                },
              ),
              SizedBox(height: 40),
              CustomButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {}
                },
                borderRadius: 30,
                backgroundColor: Colors.purple,
                text: "Submit",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildImagePicker() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: file != null
            ? DecorationImage(image: FileImage(file!), fit: BoxFit.cover)
            : null,
      ),
      child: Center(
        child: IconButton(
          onPressed: () async {
            file = await ref.read(eventControllerProvider.notifier).pickImage();
            setState(() {});
          },
          icon: const Icon(Icons.camera_alt_rounded),
        ),
      ),
    );
  }
}
