import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isdark = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isdark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: Text('SetState with map'),
          centerTitle: true,
          actions: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.light_mode_outlined),
                Switch.adaptive(
                  value: isdark,
                  onChanged: (value) {
                    setState(() {
                      isdark = value;
                    });
                  },
                ),
                Padding(padding: EdgeInsets.only(right: 10),
                child: Icon(Icons.dark_mode),)
              ],
            ),
          ],
        ),
        body: P1(),
      ),
    );
  }
}

class P1 extends StatefulWidget {
  const P1({super.key});

  @override
  State<P1> createState() => _P1State();
}

class _P1State extends State<P1> {
  Map<String, int> producted = {};
  String search = '';
  Map<String, int> get filterproducted {
    if (search.isEmpty) return producted;
    return Map.fromEntries(
      producted.entries.where(
        (e) => e.key.toLowerCase().contains(search.toLowerCase()),
      ),
    );
  }

  final addname = TextEditingController();
  final addprice = TextEditingController();
  @override
  void dispose() {
    addname.dispose();
    addprice.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(height: 8),
          TextField(
            controller: addname,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'enter name',
            ),
          ),
          SizedBox(height: 8),
          TextField(
            controller: addprice,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'enter price',
            ),
          ),
          SizedBox(height: 8),
          TextField(
            onChanged: (value) {
              setState(() {
                search = value;
              });
            },
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Search',
            ),
          ),
          FloatingActionButton(onPressed: (){
            if(addname.text.isNotEmpty&&addprice.text.isNotEmpty){
              setState(() {
                producted[addname.text]=int.parse(addprice.text);
              });
            }
          },
          child:Icon(Icons.add) ,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filterproducted.length,
              itemBuilder: (context, index) {
                final entry = producted.entries.elementAt(index);
                return Card(
                  child: ListTile(
                    title: Text(entry.key),
                    subtitle: Text(entry.value.toString()),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                final editname = TextEditingController(
                                  text: entry.key,
                                );
                                final editprice = TextEditingController(
                                  text: entry.value.toString(),
                                );
                                return AlertDialog(
                                  title: Text('edit'),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextField(
                                        controller: editname,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          labelText: 'edit name',
                                        ),
                                      ),
                                      TextField(
                                        controller: editprice,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          labelText: 'edit price',
                                        ),
                                      ),
                                    ],
                                  ),
                                  
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text('canel'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        producted.remove(entry.key);
                                        if (editname.text.isNotEmpty &&
                                            editprice.text.isNotEmpty) {
                                          setState(() {
                                            producted[editname.text] =
                                                int.parse(editprice.text);
                                          });
                                        }
                                        Navigator.pop(context);
                                      },
                                      child: Text('save'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: Icon(Icons.edit_calendar),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              producted.remove(entry.key);
                            });
                          },
                          icon: Icon(Icons.delete_forever),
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
    );
  }
}
