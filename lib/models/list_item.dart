import 'registration_data.dart';

class ListItem {
  ListItem(this.text);

  final String text;
}

class BookingListItem {
  BookingListItem({
    required this.booking,
    required this.bookingId,
  });

  final CarRentalBooking booking;
  final String bookingId;
}


