import 'package:flutter/material.dart';

class RegistrationData {
  RegistrationData({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  final String name;
  final String email;
  final String password;
  final String role;
}

class CarRentalBooking {
  CarRentalBooking({
    required this.customerName,
    required this.email,
    required this.phone,
    required this.licenseNumber,
    required this.carType,
    required this.pickupDate,
    required this.returnDate,
    required this.pickupTime,
    required this.returnTime,
    required this.insurance,
    required this.additionalDriver,
    required this.totalAmount,
    required this.paymentMethod,
  });

  final String customerName;
  final String email;
  final String phone;
  final String licenseNumber;
  final String carType;
  final DateTime pickupDate;
  final DateTime returnDate;
  final TimeOfDay pickupTime;
  final TimeOfDay returnTime;
  final bool insurance;
  final bool additionalDriver;
  final double totalAmount;
  final String paymentMethod;
}


