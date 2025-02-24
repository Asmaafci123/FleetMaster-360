import 'package:flutter/material.dart';

import 'home/Widgets/trip_card.dart';

class TripTimelineScreen extends StatelessWidget {
  static const routeName = 'TripTimelineScreen';
  final List<Trip> trips = [
    Trip(
      destination: "القاهرة → الإسكندرية",
      time: "10:00 AM - 2:00 PM",
      status: "مكتملة",
      subTrips: [
        SubTrip(location: "نقطة البداية", time: "10:00 AM"),
        SubTrip(location: "التوقف في طنطا", time: "11:30 AM"),
        SubTrip(location: "الوصول إلى الإسكندرية", time: "2:00 PM"),
      ],
    ),
    Trip(
      destination: "الإسكندرية → بورسعيد",
      time: "3:00 PM - 6:00 PM",
      status: "قيد التنفيذ",
      subTrips: [
        SubTrip(location: "المغادرة من الإسكندرية", time: "3:00 PM"),
        SubTrip(location: "محطة استراحة", time: "4:30 PM"),
        SubTrip(location: "الوصول إلى بورسعيد", time: "6:00 PM"),
      ],
    ),
  ];

   TripTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الرحلات")),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: trips.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(trips[index].destination, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(trips[index].time, style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 8),
                  Timeline(subTrips: trips[index].subTrips),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}


class Timeline extends StatelessWidget {
  final List<SubTrip> subTrips;

  const Timeline({required this.subTrips});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(subTrips.length, (index) {
        final isLast = index == subTrips.length - 1;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue,
                  ),
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: 50,
                    color: Colors.blue,
                  ),
              ],
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TripCard(),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}

class Trip {
  final String destination;
  final String time;
  final String status;
  final List<SubTrip> subTrips;

  Trip({required this.destination, required this.time, required this.status, required this.subTrips});
}

class SubTrip {
  final String location;
  final String time;

  SubTrip({required this.location, required this.time});
}