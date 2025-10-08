// Defines an immutable data model class to hold product inventory information, including a factory constructor and a toMap() method for data serialization or display.
class ProductData {
  final String name;
  final String serial;
  final String price;
  final String category;

  ProductData({
    required this.name,
    required this.serial,
    required this.price,
    required this.category,
  });

  factory ProductData.fromController({
    required String name,
    required String serial,
    required String price,
    required String category,
  }) {
    return ProductData(
      name: name,
      serial: serial,
      price: price,
      category: category,
    );
  }


  Map<String, String> toMap() {
    return {
      'Name' : name,
      'Serial' : serial,
      'Price' : price,
      'Category' : category,
    };
  }


}