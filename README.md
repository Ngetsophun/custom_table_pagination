# custom_table_pagination

A **customizable table widget** for Flutter with **responsive design**, **pagination**, **scrollbars**, and **column sorting**. It allows you to display data in a table layout while providing flexibility for column widths, sorting, and pagination.

---
## Features

- Responsive table layout
- Horizontal and vertical scrollbars
- Column sorting with customizable sort icon
- Pagination support
- Customizable row height, column spacing, and border radius
- Supports dynamic data with generic type `<T>`

---

## Example Screenshot

![Custom Table Example](https://raw.githubusercontent.com/Ngetsophun/custom_table_pagination/main/example/assets/table.png)

---

Add to your `pubspec.yaml`:

```yaml
dependencies:
  custom_table_pagination: ^1.0.2
  
## Usage
import 'package:flutter/material.dart';
import 'package:custom_table_pagination/custom_table_pagination.dart';

void main() {
  runApp(const MyApp());
}

class Customer {
  final String id, firstName, lastName, nid;
  Customer(this.id, this.firstName, this.lastName, this.nid);
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String? selectedValue = '10';
  final List<String> items = ['10', '20', '30']; 
  int _currentPage = 1;

  @override
  Widget build(BuildContext context) {
    final customers = List.generate(
      20,
          (i) => Customer("ID-$i", "First$i", "Last$i", "NID-$i"),
    );

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Custom Table Pagination Example")),
        body: Container(
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          child: CustomTablePaginationScrollbar<Customer>(
            titleHeader: ["ID", "First Name", "Last Name", "NID", "Action"],
            data: customers,
            page: 1,
            perPages: 15,
            borderRadius: 16,
            columnFlex: [
              0,1,1,1,0
            ],
            listItem: (c) => [
              Text(c.id),
              Text(c.firstName),
              Text(c.lastName),
              Text(c.nid),
              Row(
               mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(icon: const Icon(Icons.visibility), onPressed: () {}),
                  IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
                  IconButton(icon: const Icon(Icons.delete), onPressed: () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


