import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo/components/utils/glasscontainer.dart';
import 'package:todo/components/utils/todotile.dart';
import 'package:todo/pages/model.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<Model> todolist = [
    Model(task: "the homework", isCompleted: false),
    Model(task: "complete the work", isCompleted: false),
  ];

  final TextEditingController _controller = .new();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    void delete(int index) {
      setState(() {
        todolist.removeAt(index);
      });
    }

    return SafeArea(
      child: Scaffold(
        floatingActionButton: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AlertDialog(
                  backgroundColor: const Color.fromRGBO(255, 255, 255, 0.9),
                  title: Text(
                    "Add Task",
                    textAlign: .center,
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: .w300,
                    ),
                  ),
                  content: TextField(
                    controller: _controller,
                    autocorrect: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  actions: [
                    //save
                    ElevatedButton.icon(
                      style: ButtonStyle(backgroundColor: .all(Colors.black)),
                      onPressed: () {
                        setState(() {
                          todolist.add(
                            Model(task: _controller.text, isCompleted: false),
                          );
                          _controller.clear();
                          Navigator.pop(context);
                        });
                      },
                      label: Text(
                        "Save",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ),

                    //cancel
                    ElevatedButton.icon(
                      style: ButtonStyle(backgroundColor: .all(Colors.black)),
                      onPressed: () {
                        _controller.clear();
                        Navigator.pop(context);
                      },
                      label: Text(
                        "Cancel",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          child: Glasscontainer(
            radius: 8,
            content: Icon(
              Icons.add,
              size: size.width * 0.1,
              color: const Color.fromRGBO(255, 255, 255, 0.9),
            ),
          ),
        ),

        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                "lib/components/images/background (2).png",
                fit: BoxFit.cover,
              ),
            ),

            Column(
              children: [
                /// HEADER
                Glasscontainer(
                  content: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.05,
                      vertical: size.height * 0.015,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Icon(Icons.menu, size: 28, color: Colors.white),
                        CircleAvatar(
                          backgroundColor: Color.fromRGBO(255, 255, 255, 0.2),
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),

                /// TITLE
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.06,
                    vertical: size.height * 0.015,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "All TODOs",
                      style: GoogleFonts.poppins(
                        fontSize: size.width * 0.085,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Glasscontainer(
                    content: ListView.builder(
                      scrollDirection: .vertical,
                      padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.04,
                        vertical: size.height * 0.01,
                      ),
                      itemCount: todolist.length,
                      itemBuilder: (context, index) {
                        return Todotile(
                          delete: () {
                            setState(() {
                              todolist.removeAt(index);
                            });
                          },
                          task: todolist[index].task,
                          isCompleted: todolist[index].isCompleted,
                          onChanged: (value) {
                            setState(() {
                              todolist[index].isCompleted = value!;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
