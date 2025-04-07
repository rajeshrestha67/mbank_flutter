class ContactPersonPojo {
  final String name;
  final String mobileNumber;
  final String? email;

  ContactPersonPojo({
    required this.name,
    required this.mobileNumber,
    this.email,
  });
}
