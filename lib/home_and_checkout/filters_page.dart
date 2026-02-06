import 'package:event_listing/home_and_checkout/home_screen.dart';
import 'package:event_listing/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FiltersPage extends StatefulWidget {
  const FiltersPage({super.key});
  static const String title = "/filtersPage";

  @override
  State<FiltersPage> createState() => _FiltersPageState();
}

class _FiltersPageState extends State<FiltersPage> {
  final List<String> categories = const [
    'Talks and Seminars',
    'Workshops',
    'Meetups',
    'Conferences',
    'Webinars',
    'Exhibitions',
    'Sports Events',
    'Performances',
    'Festivals',
    'Community Events',
    'Networking Events',
    'Charity Events',
    'Party',
    'Other',
  ];

  final List<String> eventTypes = const ['Free', 'Paid'];
  final List<String> dateAndTime = const [
    'Today',
    'Tomorrow',
    'This Week',
    'Next Week',
    'This Month',
    'Next Month',
    'This Year',
    "Custom",
  ];

  final Set<String> selectedCategories = {};
  String? selectedEventType;
  String? selectedDateFilter;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            context.go(HomeScreen.title);
          },
        ),
        title: const Text('Filter'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Text(
                'Categories:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: categories
                    .map(
                      (category) => FilterChip(
                        label: Text(category),
                        selected: selectedCategories.contains(category),
                        onSelected: (selected) {
                          setState(() {
                            selected
                                ? selectedCategories.add(category)
                                : selectedCategories.remove(category);
                          });
                        },
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 40),
              const Text(
                'Event Type:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: eventTypes
                    .map(
                      (type) => ChoiceChip(
                        label: Text(type),
                        selected: selectedEventType == type,
                        onSelected: (selected) {
                          setState(() {
                            selectedEventType = selected ? type : null;
                          });
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 40),
              const Text(
                'Date and Time:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: dateAndTime
                    .map(
                      (filter) => ChoiceChip(
                        label: Text(filter),
                        selected: selectedDateFilter == filter,
                        onSelected: (selected) {
                          setState(() {
                            selectedDateFilter = selected ? filter : null;
                          });
                        },
                      ),
                    )
                    .toList(),
              ),
              SizedBox(height: 40),
              Center(
                child: CustomButton(
                  onPressed: () {
                    context.pop();
                  },
                  text: "Apply Filters",
                  backgroundColor: Colors.deepPurple,
                  textColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
