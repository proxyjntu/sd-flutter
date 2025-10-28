import 'dart:io';

void main() {
  int age;
  String? name, x;
  print('Enter name:');
  name = stdin.readLineSync();
  print("Enter age:");
  x = stdin.readLineSync();
  age = int.parse(x!);
  greet(name);
  if (age >= 18) {
    print("$name is adult");
  } else {
    print("$name is minor");
  }
}

void greet(String? name) {
  print("$name, welcome!");
}
