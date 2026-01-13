class Order {
  final String name;
  final String address;

  Order({
    required this.name,
    required this.address,
  });

  Map<String, dynamic> toJson() {
    return {
      "title": name,     // using title as name
      "body": address,   // using body as address
      "userId": 1,
    };
  }
}
