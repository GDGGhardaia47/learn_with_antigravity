// LESSON 11: EXCEPTION HANDLING (TRY-CATCH)
// ==========================================
//
// PROBLEM: Errors happen! 💥
// - Calling a variable that is null.
// - Dividing by zero.
// - Parsing "abc" into a number.
// - Loading a file that doesn't exist.
//
// If you don't handle these, your app will CRASH (Red Screen of Death). 💀
//
// SOLUTION: Exception Handling! 🛡️
// We "wrap" risky code in a safety bubble so we can catch errors gracefully.
//
// KEYWORDS:
// - `try`:     The bubble. Attempt to run risky code here.
// - `catch`:   The net. If an error drops, catch it here.
// - `on`:      Catch SPECIFIC types of errors.
// - `finally`: Code that ALWAYS runs, error or not (Cleanup).
// - `throw`:   Manually trigger an error yourself.

// ---------------------------------------------------------
// EXAMPLE 1: Basic Try-Catch (The Safety Net)
// ---------------------------------------------------------

void riskyMath() {
  try {
    // This is risky!
    int result = 10 ~/ 0; // Integer division by zero throws an error
    print('Result: $result');
  } catch (e) {
    // 'e' is the error object
    print('🚨 Oops! Something went wrong: $e');
  }
}

// ---------------------------------------------------------
// EXAMPLE 2: Catching Specific Errors ('on')
// ---------------------------------------------------------

void parseNumber(String text) {
  try {
    int number = int.parse(text);
    print('✅ Success! The number is $number');
  } on FormatException {
    // Specifically handles "Bad Format" text errors
    print('⚠️ Error: "$text" is not a valid number.');
  } catch (e) {
    // Handles everything else (fallback)
    print('Unknown error: $e');
  }
}

// ---------------------------------------------------------
// EXAMPLE 3: The 'finally' Block (Cleanup)
// ---------------------------------------------------------

void openFileExample() {
  print('📂 Opening file...');
  try {
    // Simulate an error
    throw Exception('File corrupted!');
  } catch (e) {
    print('❌ Error reading file: $e');
  } finally {
    // This runs NO MATTER WHAT happens above.
    // Great for closing files, database connections, stopping loaders.
    print('🔒 Closing file (Cleanup complete).');
  }
}

// ---------------------------------------------------------
// EXAMPLE 4: Creating Custom Exceptions ('throw')
// ---------------------------------------------------------

// You can define your own Error types!
class WeakPasswordException implements Exception {
  String message;
  WeakPasswordException(this.message);

  @override
  String toString() => 'WeakPasswordException: $message';
}

void registerUser(String password) {
  if (password.length < 6) {
    // Simulate a crash manually!
    throw WeakPasswordException('Password is too short (min 6 chars).');
  }
  print('✅ User registered successfully!');
}
