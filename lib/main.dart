import 'package:flutter/material.dart';

void main() {
  runApp(const MyList());
}

class MyList extends StatefulWidget {
  const MyList({super.key});

  @override
  State<MyList> createState() => _MyListState();
}

class _MyListState extends State<MyList> {
  List<String> items = [];
  String search = '';
  List<String> get filteritems {
    return items
        .where((e) => e.toLowerCase().contains(search.toLowerCase()))
        .toList();
  }

  bool isdark = false;
  final additems = TextEditingController();
  final edititems = TextEditingController();
  @override
  void dispose() {
    additems.dispose();
    edititems.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isdark ? ThemeData.dark() : ThemeData.light(),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text(
            'My List',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontStyle: FontStyle.italic,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: IconButton(
                onPressed: () {
                  setState(() {
                    isdark = !isdark;
                  });
                },
                icon: Icon(
                  isdark ? Icons.dark_mode : Icons.light_mode,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextField(
                controller: additems,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'enter your text ',
                ),
              ),
              SizedBox(height: 7),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Search 🔍🔍',
                ),
                onChanged: (value) {
                  setState(() {
                    search = value;
                  });
                },
              ),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        items.sort();
                      });
                    },
                    child: Icon(Icons.sort_by_alpha),
                  ),
                  FloatingActionButton(
                    onPressed: () {
                      if (additems.text.isNotEmpty) {
                        setState(() {
                          items.add(additems.text);
                          additems.clear();
                        });
                      }
                    },
                    child: Icon(Icons.add),
                  ),
                  FloatingActionButton(
                    onPressed: () {
                      if (additems.text.isNotEmpty) {
                        setState(() {
                          items.clear();
                        });
                      }
                    },
                    child: Icon(Icons.cleaning_services),
                  ),
                ],
              ),
              Divider(indent: 1,),
              Expanded(
                child: ListView.builder(
                  itemCount: filteritems.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        leading: Text('${index + 1}'),
                        title: Text(filteritems[index]),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    edititems.text = filteritems[index];
                                    return AlertDialog(
                                      title: Text('edit'),
                                      content: TextField(
                                        controller: edititems,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                        ),
                                      ),
                                      actions: [
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              onPressed: () {
                                                int id = items.indexOf(
                                                  filteritems[index],
                                                );
                                                setState(() {
                                                  items[id] = edititems.text;
                                                  edititems.clear();
                                                });
                                                Navigator.pop(context);
                                              },
                                              icon: Icon(Icons.save_as),
                                            ),
                                            IconButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              icon: Icon(Icons.cancel),
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              icon: Icon(Icons.edit),
                            ),
                            IconButton(
                              onPressed: () {
                                int id2 = items.indexOf(filteritems[index]);
                                setState(() {
                                  items.removeAt(id2);
                                });
                              },
                              icon: Icon(Icons.delete_forever_outlined),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
