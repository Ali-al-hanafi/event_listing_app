import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:event_listing/domain/entities/event.dart';
import 'package:event_listing/domain/entities/event_category.dart';
import 'package:event_listing/domain/entities/event_location.dart';
import 'package:event_listing/domain/entities/event_type.dart';

import 'package:event_listing/presentation/home_and_checkout/map_picker_screen.dart';
import 'package:event_listing/presentation/home_and_checkout/service_controllers.dart';
import 'package:event_listing/presentation/login_and_signup/auth_controller.dart';
import 'package:event_listing/presentation/login_and_signup/login_screen.dart';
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
  final TextEditingController _priceController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  File? _imageFile;
  late EventType? _eventType;
  late EventCategory? _eventCategory;
  EventLocation? _pickedLocation;

  final List<DropdownMenuItem<EventType>> _eventTypeOptions = EventType.values
      .map((eventType) {
        return DropdownMenuItem(
          value: eventType,
          child: Text(eventType.toString().split('.').last.toUpperCase()),
        );
      })
      .toList();

  final List<DropdownMenuItem<EventCategory>> _eventCategoryOptions =
      EventCategory.values.map((category) {
        return DropdownMenuItem(
          value: category,
          child: Text(category.toString().split('.').last.toUpperCase()),
        );
      }).toList();

  @override
  void initState() {
    super.initState();
    _eventCategory = EventCategory.music;
    _eventType = EventType.free;
    Future.microtask(() {
      ref.read(locationProvider.notifier).fetchLocation();
    });
  }

  @override
  void dispose() {
    _eventTitleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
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
            btnOkOnPress: () {},
            dialogType: DialogType.error,
            title: "Error",
            desc: error.toString(),
          ).show();
        },
      );
    });

    ref.listen(eventCreator, (previous, next) {
      next.whenOrNull(
        data: (data) {
          AwesomeDialog(
            context: context,
            animType: AnimType.scale,
            btnOkColor: Colors.green,
            dialogType: DialogType.success,
            btnOkOnPress: () {
              _eventTitleController.clear();
              _descriptionController.clear();
              _priceController.clear();
            },
            title: "Success",
            desc: "Event Created Successfully",
          ).show();
        },
        error: (e, st) {
          AwesomeDialog(
            context: context,
            animType: AnimType.scale,
            btnOkOnPress: () {},
            btnOkColor: Colors.red,
            dialogType: DialogType.error,
            title: "Error",
            desc: e.toString(),
          ).show();
        },
      );
    });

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
                      data: (data) {
                        try {
                          return buildImagePicker();
                        } catch (e) {
                          return Text("Error $e");
                        }
                      },
                      error: (error, stackTrace) {
                        try {
                          return buildImagePicker();
                        } catch (e) {
                          return Text("Error $e");
                        }
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
              const Text(
                "Preferred Image Size: 1:1 aspect ratio & Max size: 5MB",
                style: TextStyle(fontSize: 10),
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
              CustomDropDown<EventType>(
                onChanged: (value) {
                  _eventType = value;
                },
                initialValue: _eventType,
                labelText: "Event Type",
                borderRadius: 30,
                dropDownItems: _eventTypeOptions.map((eventType) {
                  return DropdownMenuItem(
                    value: eventType.value,
                    child: Text(
                      eventType.value!.name.characters.first.toUpperCase() +
                          eventType.value!.name.characters.skip(1).toString(),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 20),
              InputField(
                controller: _priceController,
                labelText: "Entry Fee (PKR)",
                keyboardType: TextInputType.number,
                filled: false,
                disabledBorderColor: Colors.black54,
                enabledBorderColor: Colors.blueGrey,
                borderColor: Colors.black45,
                inputTextColor: Colors.black,
                labelTextColor: Colors.black,
                focusedBorderColor: Colors.deepPurple,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please specify entry fee";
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
                    firstDate: DateTime(2025),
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
                      data: (loc) {
                        if (loc != null) {
                          _pickedLocation = loc;
                        }
                        return loc?.address ?? "Tap to Pick Location";
                      },
                      loading: () => "Loading location...",
                      error: (_, __) => "Pick Location",
                    ),
                value: ref
                    .watch(locationProvider)
                    .when(
                      data: (loc) => loc?.address ?? "Tap to Pick Location",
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
                    _pickedLocation = await ref
                        .read(locationProvider.notifier)
                        .setManualLocation(lat, lon);
                  }
                },
              ),

              SizedBox(height: 20),
              CustomDropDown<EventCategory>(
                onChanged: (value) {
                  _eventCategory = value;
                },
                initialValue: _eventCategory,
                labelText: "Event Category",
                borderRadius: 30,
                dropDownItems: _eventCategoryOptions.map((category) {
                  return DropdownMenuItem(
                    value: category.value,
                    child: Text(
                      category.value!.name.characters.first.toUpperCase() +
                          category.value!.name.characters.skip(1).toString(),
                    ),
                  );
                }).toList(),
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
              Consumer(
                builder: (context, ref, child) {
                  final state = ref.watch(eventCreator);
                  return state.when(
                    data: (value) {
                      return submitButton(selectedDate, selectedTime, "Submit");
                    },
                    error: (e, st) => submitButton(
                      selectedDate,
                      selectedTime,
                      "Error: Retry",
                    ),
                    loading: () => const CircularProgressIndicator(
                      constraints: BoxConstraints(maxHeight: 50, maxWidth: 50),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildImagePicker() {
    ref.watch(imagePickerServiceProviders);
    ref.watch(eventControllerProvider);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: _imageFile != null
            ? DecorationImage(image: FileImage(_imageFile!), fit: BoxFit.cover)
            : null,
      ),
      child: Center(
        child: IconButton(
          onPressed: () async {
            _imageFile = await ref
                .read(eventControllerProvider.notifier)
                .pickImage();
          },
          icon: const Icon(Icons.camera_alt_rounded),
        ),
      ),
    );
  }

  Widget submitButton(
    DateTime? selectedDate,
    TimeOfDay? time,
    String buttonText,
  ) {
    return CustomButton(
      onPressed: () async {
        if (_formKey.currentState!.validate()) {
          final user = ref.read(currentUserProvider);

          if (selectedDate == null || time == null) {
            AwesomeDialog(
              context: context,
              animType: AnimType.scale,
              btnOkColor: Colors.red,
              dialogType: DialogType.error,
              title: "Date and Time cannot be null",
              desc: "Please select a future date and time for the event.",
            ).show();
          }
          if (user == null) {
            AwesomeDialog(
              context: context,
              btnOkOnPress: () {
                context.go(LoginScreen.title);
              },
              btnOkColor: Colors.red,
              animType: AnimType.scale,
              title: "Error!",
              desc: "Please Login to Continue..",
            ).show();
            return;
          }
          final imageUrl = await ref
              .read(eventControllerProvider.notifier)
              .uploadImage();
          if (imageUrl == null) {
            AwesomeDialog(
              context: context,
              btnOkOnPress: () {},
              btnOkColor: Colors.red,
              animType: AnimType.scale,
              title: "Error!",
              desc: "Image cannot be empty. Please upload an image",
            ).show();
            return;
          }
          final Event event;
          try {
            event = Event(
              name: _eventTitleController.text,
              type: _eventType!,
              category: _eventCategory!,
              description: _descriptionController.text,
              date: DateTime(
                selectedDate!.year,
                selectedDate.month,
                selectedDate.day,
                time!.hour,
                time.minute,
              ),
              price: double.parse(_priceController.text),
              createdAt: DateTime.now(),
              userId: user.uid,
              location: _pickedLocation!,
            );
            ref.read(eventCreator.notifier).createEvent(event, imageUrl);
          } catch (e) {
            AwesomeDialog(
              context: context,
              btnOkOnPress: () {},
              btnOkColor: Colors.red,
              animType: AnimType.scale,
              title: "Error!",
              desc: "Failed to create event. $e",
            ).show();
          }
        }
      },
      borderRadius: 30,
      backgroundColor: Colors.purple,
      text: "Submit",
    );
  }
}
