// Car class
class Car {
  String brand;
  String model;
  double price;
  Person? owner;

  Car(this.brand, this.model, this.price);

  void showDetails() {
    print(" $brand $model | Price: ₹$price | Owner: ${owner?.name ?? "None"}");
  }
}

// Person class
class Person {
  String name;
  double balance;
  List<Car> ownedCars = [];

  Person(this.name, this.balance);

  void showStatus() {
    print("\n $name");
    print(" Balance: ₹$balance");
    print(" Owned Cars:");
    if (ownedCars.isEmpty) {
      print("   None");
    } else {
      for (var car in ownedCars) {
        print("   - ${car.brand} ${car.model}");
      }
    }
  }

  // Buy a car
  void buyCar(Car car) {
    if (car.owner != null) {
      print("❌ ${car.brand} ${car.model} is already owned by ${car.owner!.name}");
      return;
    }

    if (balance >= car.price) {
      balance -= car.price;
      car.owner = this;
      ownedCars.add(car);
      print("✅ $name bought ${car.brand} ${car.model}");
    } else {
      print("❌ $name does not have enough money to buy ${car.brand} ${car.model}");
    }
  }

  // Sell a car
  void sellCar(Car car, Person buyer) {
    if (!ownedCars.contains(car)) {
      print("❌ $name does not own ${car.brand} ${car.model}");
      return;
    }

    if (buyer.balance < car.price) {
      print("❌ ${buyer.name} does not have enough money");
      return;
    }

    // Transaction
    buyer.balance -= car.price;
    balance += car.price;

    ownedCars.remove(car);
    buyer.ownedCars.add(car);
    car.owner = buyer;

    print("💱 $name sold ${car.brand} ${car.model} to ${buyer.name}");
  }
}

// Main function
void main() {
  // Persons
  Person alice = Person("Alice", 500000);
  Person bob = Person("Bob", 300000);

  // Cars
  Car car1 = Car("Tesla", "Model 3", 350000);
  Car car2 = Car("BMW", "X1", 450000);

  // Initial details
  car1.showDetails();
  car2.showDetails();

  // Alice buys Tesla
  alice.buyCar(car1);

  // Bob tries to buy BMW
  bob.buyCar(car2);

  // Alice sells Tesla to Bob
  alice.sellCar(car1, bob);

  // Final status
  alice.showStatus();
  bob.showStatus();

  car1.showDetails();
  car2.showDetails();
}
