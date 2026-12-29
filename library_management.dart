import 'dart:convert';
import 'dart:io';

class Book {
  int id;
  String title;
  bool isIssued = false;
  Book(this.id, this.title);

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'isIssued': isIssued};
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    var b = Book(map['id'], map['title']);
    b.isIssued = map['isIssued'];
    return b;
  }
}

class Member {
  String name;
  List<Book> books = [];
  Member(this.name);
}

class Library {
  Map<int, Book> books = {};
  var file = File('library.json');

  void addBook(Book b) {
    books[b.id] = b;
  }

  void showall() {
    for (var b in books.values) {
      print('${b.id} ${b.title} ${b.isIssued}');
    }
  }

  void issue(int id, Member m) {
    var b = books[id];
    if (b == null) {
      print('kitab mojod nahi');
    } else if (b.isIssued) {
      print('phla sa di hoi ha');
    } else if (m.books.length > 3) {
      print('3 sa zada allow ni ha');
    } else {
      b.isIssued = true;
      m.books.add(b);
      print('${m.name} ko ${b.title} da di hai');
    }
  }

  void giveback(int id, Member m) {
    var b = books[id];
    if (b == null || !m.books.contains(b)) {
      print('ya kitab is member ke pas nahi');
    } else {
      b.isIssued = false;
      m.books.remove(b);
      print('${m.name} ne ${b.title} wapis kr di');
    }
  }

  Future<void> saveBook() async {
    var list = books.values.map((d) => d.toMap()).toList();
    await file.writeAsString(jsonEncode(list));
  }

  Future<void> loadBook() async {
    if (!await file.exists()) return;
    try {
      var list = jsonDecode(await file.readAsString());
      for (var m in list) {
        addBook(Book.fromMap(m));
      }
    } catch (e) {
      print('file khrab hai');
    }
  }
}

Future<void> main() async {
  var lib = Library();
  await lib.loadBook();
  lib.addBook(Book(1, 'dart'));
  lib.addBook(Book(2, 'programming'));

  var ali = Member('Ali');
  var sara = Member('Sara');

  lib.issue(1, ali);
  lib.issue(1, sara);
  lib.giveback(1, ali);
  lib.issue(1, sara);
  lib.showall();
  await lib.saveBook();
}
