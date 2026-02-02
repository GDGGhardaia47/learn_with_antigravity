// ---------------------------------------------------------
// LESSON 12 DEMO: Extensions
// ---------------------------------------------------------
import 'lessons/12_extensions.dart';

void main() {
  print('=== LESSON 12: Extensions ===\n');

  print('--- Example 1: String Extensions ---');
  String name = "saoudi";
  print('Original: $name');
  print('Capitalized: ${name.capitalize()}'); // Magic method! ✨

  String email = "test@example.com";
  print('Is "$email" valid? ${email.isEmail}');
  print('Is "hello" valid? ${"hello".isEmail}');

  print('\n--- Example 2: Integer Extensions ---');
  int number = 5;
  print('$number squared is ${number.squared}');
  print('Repeat "Hi" $number times: ${number.repeat("Hi ")}');

  int minutes = 125;
  print('$minutes minutes = ${minutes.toDurationString()}');

  print('\n--- Example 3: List Extensions ---');
  List<int> numbers = [10, 20, 30, 40, 50];
  print('List: $numbers');
  print('Middle Item: ${numbers.middleItem}');

  numbers.swapEnds();
  print('Swapped Ends: $numbers');

  print('\n=== Key Takeaways ===');
  print(
    '✅ Use Extensions to add features to classes you do NOT own (String, int, Widget).',
  );
  print('✅ "this" refers to the value you are calling the method on.');
  print('✅ Makes code much cleaner and readable (Fluent API).');
}
