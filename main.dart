import 'dart:io';
import 'menu.dart';
import 'function.dart';

void main() {
  while (true) {
    menu();
    print("Enter your choice: ");
    String? choice = stdin.readLineSync();

    if (choice == "1") {
      addBook();
    } else if (choice == "2") {
      viewBooks();
    } else if (choice == "3") {
      searchBook();
    } else if (choice == "4") {
      updateBook();
    } else if (choice == "5") {
      deleteBook();
    } else if (choice == "6") {
      borrowBook();
    } else if (choice == "7") {
      returnBook();
    } else if (choice == "0") {
      print("Goodbye");
      return;
    } else {
      print("Invalid choice, try again\n");
    }
  }
}
