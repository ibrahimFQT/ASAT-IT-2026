class CarModel {
  final int id;
  final String car;
  final String carModel;
  final String carColor;
  final int carModelYear;
  final String price;

  CarModel({
    required this.id,
    required this.car,
    required this.carModel,
    required this.carColor,
    required this.carModelYear,
    required this.price,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'],
      car: json['car'],
      carModel: json['car_model'],
      carColor: json['car_color'],
      carModelYear: json['car_model_year'],
      price: json['price'],
    );
  }
}