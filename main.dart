// Part 1. Functions
// 1) Arrow functions with different return types
int add(int a, int b) => a + b;
bool isEven(int number) => number % 2 == 0;
String greet(String name) => "Hello, $name!";

// 3) Function with named and unnamed (positional) parameters
void describeTask(String taskName, {int priority = 1, String? category}) {
  print(
    "Task: $taskName | Priority: $priority | Category: ${category ?? 'General'}",
  );
}

// Part 2. Classes & Inheritance
// 1) Base class
class ElectronicDevice {
  String brand;
  double price;

  ElectronicDevice(this.brand, this.price);

  String getSummary() {
    return "Device Brand: $brand, Price: \$$price";
  }
}

// 2) Child class using extends
class Smartphone extends ElectronicDevice {
  String os;

  Smartphone(String brand, double price, this.os) : super(brand, price);

  @override
  String getSummary() {
    return "Smartphone: $brand ($os), Price: \$$price";
  }
}

// Part 3. Enums
enum AppStatus { idle, loading, success, error }

String getMessage(AppStatus status) {
  switch (status) {
    case AppStatus.idle:
      return 'System is ready.';
    case AppStatus.loading:
      return 'Loading data... Please wait.';
    case AppStatus.success:
      return 'Operation completed successfully.';
    case AppStatus.error:
      return 'Something went wrong.';
    //default:
    //return 'default';
  }
}

// Part 4. Mixins
mixin Logger {
  void log(String message) {
    print("[LOG - ${DateTime.now()}]: $message");
  }
}

class User with Logger {
  String name;
  User(this.name);
}

class Transaction with Logger {
  double amount;
  Transaction(this.amount);
}

// Part 5. Null Safety Basics
class UserProfile {
  String? nickname;
  int? age;

  UserProfile({this.nickname, this.age});
}

void main() {
  //Part 1. Execution
  print("Part 1. Functions");
  print("Sum: ${add(10, 5)}"); // int
  print("Is 4 even? ${isEven(4)}"); // bool
  print(greet("Gemini")); // String

  // 2) Anonymous function
  var list = ['Dart', 'Flutter', 'AI'];
  list.forEach((item) => print("Item: $item"));

  // 3) Named/Unnamed parameters
  describeTask("Finish Assignment");
  describeTask("Upload Code", priority: 5, category: "School");

  //Part 2. Execution
  print("\nPart 2. Classes & Inheritance");
  var genericDevice = ElectronicDevice("Generic", 99.99);
  var myPhone = Smartphone("Apple", 999.00, "iOS");

  print(genericDevice.getSummary());
  print(myPhone.getSummary());

  //Part 3. Execution
  print("\nPart 3. Enums");
  print(getMessage(AppStatus.loading));
  print(getMessage(AppStatus.success));

  //Part 4. Execution
  print("\n--- Part 4. Mixins ---");
  var user = User("Alice");
  var tx = Transaction(250.50);
  user.log("User Alice logged in.");
  tx.log("Payment of 250.50 processed.");

  //Part 5. Execution
  print("\nPart 5. Null Safety Basics");
  // 1) Non-nullable vs Nullable
  String school = "Tech University"; // Non-nullable
  int studentCount = 500; // Non-nullable
  String? middleName; // Nullable
  int? graduationYear; // Nullable

  // 2) Null safety operators
  print("Middle Name Length: ${middleName?.length}"); // ?.
  print("Graduation: ${graduationYear ?? 2024}"); // ??

  middleName ??= "Jordan"; // ??=
  if (middleName != null) {
    print("Force unwrap: ${middleName!}"); // ! after null check
  }

  // 4) Model behavior
  UserProfile fullProfile = UserProfile(nickname: "Ace", age: 25);
  UserProfile emptyProfile = UserProfile();

  print("Profile 1: ${fullProfile.nickname}, Age: ${fullProfile.age}");
  print(
    "Profile 2: ${emptyProfile.nickname ?? 'N/A'}, Age: ${emptyProfile.age ?? 0}",
  );
}
