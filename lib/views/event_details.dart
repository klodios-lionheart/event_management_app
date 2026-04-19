import 'dart:async'; // NEW: Imported for Timer functionality
import 'package:appwrite/models.dart' hide Row;
import 'package:event_management_app/constants/colors.dart';
import 'package:event_management_app/database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../containers/format_datetime.dart';
import '../saved_data.dart';

class EventDetails extends StatefulWidget {
  final Document data;
  const EventDetails({super.key, required this.data});

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  bool isRSVPedEvent = false;
  String id = "";

  // NEW: Timer variables
  Timer? _timer;
  Duration _timeLeft = const Duration();

  bool isUserPresent(List<dynamic> participants, String userId) {
    return participants.contains(userId);
  }

  @override
  void initState() {
    id = SavedData.getUserId();
    isRSVPedEvent = isUserPresent(widget.data.data["participants"], id);

    // NEW: Initialize the timer logic
    _calculateTimeLeft();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        _calculateTimeLeft();
      }
    });

    super.initState();
  }

  // NEW: Logic to calculate the difference between now and the event date
  void _calculateTimeLeft() {
    DateTime eventDate = DateTime.parse(widget.data.data["datetime"]);
    setState(() {
      _timeLeft = eventDate.difference(DateTime.now());
    });
  }

  // NEW: Clean up the timer when the user leaves the page to prevent memory leaks
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // NEW: Helper to format the duration into a readable string
  String _formatDuration(Duration d) {
    if (d.isNegative) return "Event has started";
    String days = d.inDays > 0 ? "${d.inDays}d " : "";
    return "Starts in: $days${d.inHours % 24}h ${d.inMinutes % 60}m ${d.inSeconds % 60}s";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 300,
                  width: double.infinity,
                  child: ColorFiltered(
                    colorFilter: ColorFilter.mode(
                        Colors.black.withOpacity(0.3), BlendMode.darken),
                    child: Image.network(
                      "https://fra.cloud.appwrite.io/v1/storage/buckets/69a9f9f6001e64d96866/files/${widget.data.data["image"]}/view?project=699e246a0037c27a1f36",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 25,
                  child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back,
                          size: 28, color: Colors.white)),
                ),
                Positioned(
                  bottom: 45,
                  left: 8,
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_month_outlined, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        formatDate(widget.data.data["datetime"]),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w400),
                      ),
                      const SizedBox(width: 14),
                      const Icon(Icons.access_time_outlined, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        formatTime(widget.data.data["datetime"]),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 8,
                  right: 8,
                  child: Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 18),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          "${widget.data.data["location"]}",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.data.data["name"],
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                      const Icon(Icons.share)
                    ],
                  ),
                  const SizedBox(height: 8),

                  // NEW: DISPLAY THE COUNTDOWN TIMER HERE
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: kLightGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _formatDuration(_timeLeft),
                      style: const TextStyle(
                          color: kLightGreen,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),

                  const SizedBox(height: 8),
                  Text(
                    widget.data.data["description"],
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${widget.data.data["participants"].length} people are attending.",
                    style: const TextStyle(
                        color: kLightGreen,
                        fontWeight: FontWeight.w500,
                        fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Special Guests",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${widget.data.data["guests"] == "" ? "None" : widget.data.data["guests"]}",
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Sponsers",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${widget.data.data["sponsers"] == "" ? "None" : widget.data.data["sponsers"]}",
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "More Info",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Event Type : ${widget.data.data["isInPerson"] == true ? "In Person" : "Virtual"}",
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Time : ${formatTime(widget.data.data["datetime"])}",
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Location : ${widget.data.data["location"]}",
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.map),
                      label: const Text("Open with Google Maps")),
                  const SizedBox(height: 8),
                  isRSVPedEvent
                      ? SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: MaterialButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      color: kLightGreen,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    "You are attending this event.")));
                      },
                      child: const Text(
                        "Attending Event",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  )
                      : SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: MaterialButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      color: kLightGreen,
                      onPressed: () {
                        rsvpEvent(widget.data.data["participants"],
                            widget.data.$id)
                            .then((value) {
                          if (value) {
                            setState(() {
                              isRSVPedEvent = true;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                    Text("RSVP Successful !!!.")));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        "Something went worng .try again.")));
                          }
                        });
                      },
                      child: const Text(
                        "RSVP Event",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}