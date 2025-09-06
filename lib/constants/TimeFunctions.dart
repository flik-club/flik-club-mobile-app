import 'package:intl/intl.dart';

class TimeFunction{
  String addAMPM(String time) {
    // Split the time into hours and minutes
    List<String> parts = time.split(':');
    if (parts.length != 2) {
      throw FormatException("Invalid time format");
    }

    int hour = int.parse(parts[0]);
    String minutes = parts[1];

    // Determine AM or PM
    String suffix = hour >= 12 ? "PM" : "AM";

    // Convert hour from 24-hour to 12-hour format
    if (hour > 12) {
      hour -= 12;
    } else if (hour == 0) {
      hour = 12; // Handle midnight case
    }

    // Return formatted time
    return "${hour.toString().padLeft(2, '0')}:${minutes} $suffix";
  }

  String formatDateTime(String isoDate) {
    // Parse the ISO date string
    DateTime dateTime = DateTime.parse(isoDate);

    // Format the date and time with AM/PM
    String formattedDate = DateFormat('MMMM dd, yyyy, hh:mm a').format(dateTime);

    return formattedDate;
  }

}