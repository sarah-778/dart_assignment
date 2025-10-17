import 'dart:io'; // Import dart:io so we can read from stdin and write to stdout


//  PART 1: Without using a List + required attributes
//  Attributes are NOT nullable.
//  They must be provided using a constructor (required).
//  This ensures no null errors.
//  Average is calculated using direct formula.


// Class that represents a student with three marks
class StudentA {
  String name;     // Student's name (non-nullable)
  int markOne;     // Mark for subject 1 (non-nullable)
  int markTwo;     // Mark for subject 2 (non-nullable)
  int markThree;   // Mark for subject 3 (non-nullable)

  // Constructor: requires all fields when creating an instance
  StudentA({
    required this.name,
    required this.markOne,
    required this.markTwo,
    required this.markThree,
  });

  // Method to calculate the average of the three marks
  double averageMark() {
    // Adds the three marks and divides by 3. The result is a double.
    return (markOne + markTwo + markThree) / 3;
  }

  // Method to print the grade based on the average provided
  void displayGrade(double average) {
    // Check ranges from highest to lowest and print corresponding grade
    if (average >= 80) {
      print('Grade: A');
    } else if (average >= 70) {
      print('Grade: B');
    } else if (average >= 60) {
      print('Grade: C');
    } else if (average >= 50) {
      print('Grade: D');
    } else {
      print('Grade: F');
    }
  }
}

// Program entry point — where execution starts
void main() {
 
  // Prompt the user for the student name
  stdout.write('Enter student name: ');
  // Read a line from the console. readLineSync() returns String? so we use ! to assert non-null.
  String name = stdin.readLineSync()!;

  // Prompt for first mark and parse it to integer
  stdout.write('Enter mark one: ');
  // int.parse converts the typed string into an int. The trailing ! asserts readLineSync() isn't null.
  int markOne = int.parse(stdin.readLineSync()!);

  // Prompt for second mark and parse to integer
  stdout.write('Enter mark two: ');
  int markTwo = int.parse(stdin.readLineSync()!);

  // Prompt for third mark and parse to integer
  stdout.write('Enter mark three: ');
  int markThree = int.parse(stdin.readLineSync()!);

  // Create a StudentA object using the values provided by the user
  StudentA student = StudentA(
    name: name,
    markOne: markOne,
    markTwo: markTwo,
    markThree: markThree,
  );

  // Calculate the average using the object's method
  double avg = student.averageMark();

  // Print the results
  print('\nStudent Name: ${student.name}');                 // Show the student's name
  print('Average Marks: ${avg.toStringAsFixed(2)}');       // Show average formatted to 2 decimals
  student.displayGrade(avg);                               // Show the letter grade
}
