import 'dart:io';
import 'menu.dart';

List<Map<String, dynamic>> books = [];

void addBook() {
  print("Enter book title: ");
  String? title = stdin.readLineSync();

  print("Enter book author: ");
  String? author = stdin.readLineSync();

  print("Enter book quantity: ");
  int? quantity = int.tryParse(stdin.readLineSync() ?? "1");

  if (title != null &&
      title.isNotEmpty &&
      author != null &&
      author.isNotEmpty &&
      quantity != null) {
    books.add({"title": title, "author": author, "quantity": quantity});
    print("Book added successfully\n");
  } else {
    print("Invalid input book not added\n");
  }

  subMenu(addBook, "Add Book");
}

void viewBooks() {
  if (books.isEmpty) {
    print("No books available\n");
  } else {
    print("===== All Books =====\n");
    for (var book in books) {
      print(
        "Title: ${book["title"]}, Author: ${book["author"]}, Quantity: ${book["quantity"]}",
      );
    }
  }
  print("");
}

void searchBook() {
  print("Enter title/author to search: ");
  String? searchWord = stdin.readLineSync() ?? "".toLowerCase();

  var results = books.where(
    (book) =>
        book["title"].toLowerCase().contains(searchWord) ||
        book["author"].toLowerCase().contains(searchWord),
  );

  if (results.isEmpty) {
    print("No books found\n");
  } else {
    print("===== Search Results =====\n");
    for (var book in results) {
      print(
        "Title: ${book["title"]}, Author: ${book["author"]}, Quantity: ${book["quantity"]}",
      );
    }
    print("");

    subMenu(searchBook, "Search Book");
  }
}

void updateBook() {
  print("Enter book title to update: ");
  String? title = stdin.readLineSync();

  int index = -1;

  for (int i = 0; i < books.length; i++) {
    if (books[i]["title"].toLowerCase() == title?.toLowerCase()) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print("Book not found.\n");
    return;
  }

  print("\nCurrent details:");
  print(
    "Title: ${books[index]["title"]}, Author: ${books[index]["author"]}, Quantity: ${books[index]["quantity"]}\n",
  );

  print("Enter new title (leave blank to keep same): ");
  String? newTitle = stdin.readLineSync();
  if (newTitle != null && newTitle.isNotEmpty) {
    books[index]["title"] = newTitle;
  }

  print("Enter new author (leave blank to keep same): ");
  String? newAuthor = stdin.readLineSync();
  if (newAuthor != null && newAuthor.isNotEmpty) {
    books[index]["author"] = newAuthor;
  }

  print("Enter new quantity (leave blank to keep same): ");
  int? newQty = int.tryParse(stdin.readLineSync() ?? "");
  if (newQty != null) {
    books[index]["quantity"] = newQty;
  }

  print("\nBook updated successfully\n");

  subMenu(updateBook, "Update Book");
}

void deleteBook() {
  print("Enter book title to delete: ");
  String? title = stdin.readLineSync();

  var results = books.where(
    (book) => book["title"].toLowerCase() == title!.toLowerCase(),
    // || book["title"].toLowerCase().contains(title),
  );

  if (results.isEmpty) {
    print("Please enter a valid title\n");
  } else {
    books.removeWhere((b) => b["title"].toLowerCase() == title?.toLowerCase());
    print("\nBook deleted\n");
  }
  subMenu(deleteBook, "Delete Book");
}

void borrowBook() {
  print("Enter book title to borrow: ");
  String? title = stdin.readLineSync() ?? "".toLowerCase();

  int index = -1;

  for (int i = 0; i < books.length; i++) {
    if (books[i]["title"].toLowerCase() == title) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print("Book not found\n");
    return;
  }

  print("Enter quantity to borrow: ");
  int? qty = int.tryParse(stdin.readLineSync() ?? "");

  if (qty == null || qty <= 0) {
    print("Invalid quantity.\n");
    return;
  }

  if (qty > books[index]["quantity"]) {
    print(
      "Requested quantity is not available. Only ${books[index]["quantity"]} left in stock.\n",
    );
  } else {
    books[index]["quantity"] -= qty;
    print("Borrowed $qty book successfully\n");
  }

  subMenu(borrowBook, "Borrow Book");
}

void returnBook() {
  print("Enter book title to return: ");
  String? title = stdin.readLineSync();

  int index = -1;
  for (int i = 0; i < books.length; i++) {
    if (books[i]["title"].toLowerCase() == title?.toLowerCase()) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print("Book not found.\n");
    return;
  }

  print("Enter quantity to return: ");
  int? qty = int.tryParse(stdin.readLineSync() ?? "");

  if (qty == null || qty <= 0) {
    print("Invalid quantity.\n");
    return;
  }

  books[index]["quantity"] += qty;
  print("Returned $qty book successfully\n");
}
