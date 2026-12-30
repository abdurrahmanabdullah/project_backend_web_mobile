class LaundryCustomer {
  final String id;
  final String name;
  final String mobile;
  final String address;
  final String floor;
  final String additionalAddress;

  const LaundryCustomer({
    required this.id,
    required this.name,
    required this.mobile,
    required this.address,
    this.floor = '',
    this.additionalAddress = '',
  });

  String get fullAddress => [
        if (floor.isNotEmpty) 'Floor $floor',
        address,
        if (additionalAddress.isNotEmpty) additionalAddress,
      ].join(', ');
}
