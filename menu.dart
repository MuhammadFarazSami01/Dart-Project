import 'dart:io';

void menu() {
  print("\n=====  Library Management System =====");
  print("1. Add Book");
  print("2. View All Books");
  print("3. Search Book");
  print("4. Update Book ");
  print("5. Delete Book");
  print("6. Borrow Book");
  print("7. Return Book");
  print("0. Exit");
  print("========================================");
}

void subMenu(Function again, String actionName) {
  while (true) {
    print('\n-----------------------------');
    print('1. Repeat ${actionName}');
    print('2. Return to Main Menu');
    print('3. Exit');
    print('-----------------------------');

    print("Choose option: ");
    String? choice = stdin.readLineSync();

    if (choice == "1") {
      again(); 
      break;
    } else if (choice == "2") {
      // print("");
      // menu(); // 
      break;
    } else if (choice == "3") {
      print("Program Closed");
      exit(0);
    } else {
      print("Invalid choice\n");
    }
  }
}
