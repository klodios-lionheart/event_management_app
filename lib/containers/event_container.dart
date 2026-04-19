import 'dart:async';
import 'package:appwrite/models.dart' hide Row;
import 'package:event_management_app/containers/format_datetime.dart';
import 'package:event_management_app/views/event_details.dart';

import 'package:flutter/material.dart';
import'../constants/colors.dart';
class EventContainer extends StatefulWidget {
  final Document data;

  const EventContainer({super.key, required this.data});

  @override
  State<EventContainer> createState() => _EventContainerState();
}
class _EventContainerState extends State<EventContainer>{
  Timer? _timer;
  Duration _timeLeft =const Duration();

  @override
  void initState(){
    super.initState();
    _startTimer();
  }
  void _startTimer(){
    _calculateTime();
    _timer = Timer.periodic(const Duration (seconds:1),(timer){
      if (mounted) _calculateTime();
    });
  }
  void _calculateTime(){
    DateTime eventTime =DateTime.parse(widget.data.data["datetime"]);
    setState(() {
      _timeLeft = eventTime.difference(DateTime.now());
    });
  }
  @override
  void dispose(){
    _timer?.cancel();
    super.dispose();
  }
  String _formatDuration(Duration d){
    if(d.isNegative) return "Started";
    return "{d.inDays}d ${d.inHours % 24}h ${d.inMinutes % 60}m ${d.inSeconds % 60}s";
  }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (context) => EventDetails(data:widget.data))),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Stack(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2D3E),
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromARGB(255, 218, 255, 123),
                    blurRadius: 0,
                    offset: Offset(5, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.35),
                    BlendMode.darken,
                  ),
                  child: Image.network(
                    "https://fra.cloud.appwrite.io/v1/storage/buckets/69a9f9f6001e64d96866/files/${widget.data.data["image"]}/view?project=699e246a0037c27a1f36",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // --countdown badge--
            Positioned(
              top: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: kLightGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _formatDuration(_timeLeft),
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 70,
              left: 16,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: Text(
                  widget.data.data["name"],
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    overflow: TextOverflow.ellipsis,
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 45,
              left: 16,
              child: Row(
                children: [
                  const Icon(Icons.calendar_month_outlined, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    formatDate(widget.data.data["datetime"]),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Icon(Icons.access_time_rounded, size: 18,color:Colors.white),
                  const SizedBox(width: 4),
                  Text(
                    formatTime(widget.data.data["datetime"]),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
                bottom: 20,
                left: 16,
                child: Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 18,color:Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      widget.data.data["location"],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ))
          ],
        ),
      ),
    );
  }
}