class Dart {
  String brand;
  int year;

  Dart(this.brand, this.year);

  @override
  String toString() {
    return 'Dart(brand: $brand, year: $year)';
  }
}

void main() {
  // Пример использования класса
  var myCar = Dart('Toyota', 2022);
  print(myCar);
}