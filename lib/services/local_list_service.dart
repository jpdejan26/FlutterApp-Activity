import '../models/list_item.dart';
import '../models/registration_data.dart';

class LocalListService {
  final List<ListItem> _items = <ListItem>[];
  final List<CarRentalBooking> _bookings = <CarRentalBooking>[];

  List<ListItem> get items => List<ListItem>.unmodifiable(_items);
  List<CarRentalBooking> getAllBookings() => List<CarRentalBooking>.unmodifiable(_bookings);

  void add(String text) {
    final String trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _items.add(ListItem(trimmed));
  }

  void addBooking(CarRentalBooking booking) {
    _bookings.add(booking);
  }

  void removeBooking(int index) {
    if (index >= 0 && index < _bookings.length) {
      _bookings.removeAt(index);
    }
  }

  void clearAllBookings() {
    _bookings.clear();
  }
}


