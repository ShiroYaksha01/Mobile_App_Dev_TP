abstract class Shape {
  double area();
  String describe();
}

class Circle implements Shape {
  final double radius;

  Circle(this.radius);

  @override
  double area() => 3.141592653589793 * radius * radius;

  @override
  String describe() => 'Circle (r=$radius): area = ${area().toStringAsFixed(2)}';
}

class Rectangle implements Shape {
  final double width;
  final double height;

  Rectangle(this.width, this.height);

  @override
  double area() => width * height;

  @override
  String describe() => 'Rectangle (${width.toInt()}x${height.toInt()}): area = ${area().toStringAsFixed(1)}';
}

class Triangle implements Shape {
  final double base;
  final double height;

  Triangle(this.base, this.height);

  @override
  double area() => 0.5 * base * height;

  @override
  String describe() => 'Triangle (b=${base.toInt()}, h=${height.toInt()}): area = ${area().toStringAsFixed(1)}';
}

void main() {
  final shapes = <Shape>[
    Circle(5),
    Rectangle(4, 6),
    Triangle(3, 8),
  ];

  for (final shape in shapes) {
    print(shape.describe());
  }
}