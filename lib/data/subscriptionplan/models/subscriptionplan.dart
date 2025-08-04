class SubScriptionPlanModel {
  final String? name;
  final int? price;
  final int? durationdays;
  final String? subscriptionplanid;
  SubScriptionPlanModel({
    required this.name,
    required this.price,
    required this.durationdays,
    required this.subscriptionplanid,
  });

  factory SubScriptionPlanModel.fromJson(Map<String, dynamic> json) {
    return SubScriptionPlanModel(
      name: json["name"],
      price: json["price"],
      durationdays: json["durationdays"],
      subscriptionplanid: json["subscriptionplanid"],
    );
  }
}
