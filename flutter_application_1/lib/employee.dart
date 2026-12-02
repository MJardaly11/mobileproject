class Employee {
  String _name = '';
  int _amperes = 0;
  double _rate = 0;
  final double tax = 15; // flat $15 added to the bill

  String get name => _name;

  int get amperes => _amperes;

  double get rate => _rate;

  set name(String name) {
    if (name.trim().isEmpty) {
      throw Exception('invalid name');
    }
    _name = name.trim();
  }

  set amperes(int amperes) {
    if (amperes <= 0) {
      throw Exception('invalid amperes');
    }
    _amperes = amperes;
  }

  set rate(double rate) {
    if (rate <= 0) {
      throw Exception('invalid rate');
    }
    _rate = rate;
  }

  Employee(String name, int amperes, double rate) {
    this.name = name;
    this.amperes = amperes;
    this.rate = rate;
  }

  double total() => (_amperes * _rate) + tax;
}
