import 'dart:io';
import 'dart:math';

void calculadorapoligono() {
  print("calculadora de area y perimetro de un triangulo");
  int n = 3;

  List<double> x = [];
  List<double> y = [];

  for (int i = 0; i < n; i++) {
    print("ingresa el punto ${i + 1} en formato: x y");

    String entrada = stdin.readLineSync()!;
    List<String> partes = entrada.trim().split(RegExp(r"\s+"));

    double px = double.parse(partes[0]);
    double py = double.parse(partes[1]);
    x.add(px);
    x.add(py);
  }
  //calculamos perimetro usando la distancia euclidiana.
  double perimetro = 0;

  for (int i = 0; i < n; i++) {
    int sig = (i + 1) % n;

    double dx = x[sig] - x[i];
    double dy = y[sig] - y[i];
    double distancia = sqrt(dx * dx + dy * dy);
    perimetro += distancia;
  }
  //calculando area usando la regla de sarrus
  double determinante =
      (x[0] * y[1] + x[1] * y[2] + x[2] + y[0]) -
      (y[0] * x[1] + y[1] * x[2] + y[2] * x[0]);

  double area = determinante.abs() / 2;

  print("el area del perimetro es: $perimetro");
  print("el area del triangulo es: area");
}
