class Book {
  Book(this.title, this.author, this.price);

  String title;
  String author;
  double price;

  double discountedPrice(double discountPercent) {
    return price - (price * discountPercent / 100);
  }
}

class Employee {
  Employee(this.name,this.salary);
  String name;
  int salary;
}
class Manager extends Employee {
  Manager(super.name,super.salary,this.department);
  String department;

  void information () {
    print('Name : $name');
    print('Salary : $salary');
    print('Department : $department');
  }
}
class Developer extends Employee {
  Developer(super.name,super.salary,this.programmingLanguage);
  String programmingLanguage;
  void information () {
    print('Name : $name');
    print('Salary : $salary');
    print('Programming Language : $programmingLanguage');
  }
}
abstract class Appliance {
  void turnOn();
  void turnOff();
}

class Fan extends Appliance {
  @override
  void turnOn() {
    print('Fan is now running. Enjoy the cool breeze!');
  }

  @override
  void turnOff() {
    print('Fan has been turned off. The room will get warmer now.');
  }
}
class Light  extends Appliance {
  @override
  void turnOn() {
    print('Light is switched on. The room is now bright.');
  }

  @override
  void turnOff() {
    print('Light is switched off. Darkness prevails now.');
  }
}



main() {
  Book one = Book('The 48 Laws of Power', 'Robert Greene', 700);
  print('');

  print('--- Book Details ---');
  print('Title : ${one.title}');
  print('Author: ${one.author}');
  print('Price : ৳${one.price}');
  print('Price After 25% Discount: ৳${one.discountedPrice(25)}');
  print('--------------------');
  
  Book two = Book('Do It Today', 'Darius Foroux', 500);
  print('');

  print('--- Book Details ---');
  print('Title : ${two.title}');
  print('Author: ${two.author}');
  print('Price : ৳${two.price}');
  print('Price After 30% Discount: ৳${two.discountedPrice(30)}');
  print('--------------------');
  print('');

  Manager kamran = Manager('Al Kamran Khan', 15000, 'Marketing');
  print('--- Manager Details ---');
  kamran.information();
  print('--------------------');
  print('');

  Developer kamranKhan = Developer('Al Kamran Khan', 25000, 'Dart');
  print('--- Developer Details ---');
  kamranKhan.information();
  print('--------------------');
  print('');

  Fan WaltonFan = Fan();
  print('--- Fan Status Updates ---');
  WaltonFan.turnOn();
  WaltonFan.turnOff();
  print('--------------------');
  print('');

  Light orlee = Light();
  print('--- Light Status Updates ---');
  orlee.turnOn();
  orlee.turnOff();
  print('--------------------');
  print('');


}

