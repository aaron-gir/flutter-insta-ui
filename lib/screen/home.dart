import 'package:flutter/material.dart';
import 'package:insta_ui/stories.dart';

var user_name = Stories.keys.toList();
var user_image = Stories.values.toList();


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isFavourite = false;
  @override
  Widget build(BuildContext context) {
    void favoriteToggle() {
  setState(() {
    isFavourite = !isFavourite;
  });
}
  return Scaffold(
      backgroundColor: Colors.grey[300],
        appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 180,
        elevation: 20,
        title: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Instagram",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontStyle: FontStyle.normal,
                    fontSize: 30,
                  ),
                ),
                Spacer(),
                Icon(
                        Icons.chat,
                        color: Colors.black),
                SizedBox(width: 12),
                GestureDetector(
                  onDoubleTap: (){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Double tap detected."))
                    );
                  },
                  onTap: () {
                    favoriteToggle();
                  },
                    child: Icon(
                      isFavourite? Icons.favorite : Icons.favorite_outline,
                      color: isFavourite? Colors.red : Colors.black,
                    )
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 120,
                    width: 1000,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: user_image.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 6.0),
                              child: Column(
                                children: [
                                 Stack(
                                      children: [
                                        Container(
                                          width: 80,
                                          height: 80,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.red,
                                              width: 3,
                                            ),
                                            shape: BoxShape.circle,
                                            image: DecorationImage(
                                              image: AssetImage(
                                                user_image[index],
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        if (index == 0)
                                          Positioned(
                                            bottom: 3,
                                            right: 3,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.black,
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: Colors.white,
                                                  width: 3,
                                                )
                                              ),
                                              child: Icon(
                                                Icons.add,
                                                color: Colors.white,
                                                size: 22,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                            SizedBox(height: 1),
                            Text(
                              user_name[index],
                              style: TextStyle(
                                fontStyle: FontStyle.italic,
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                              ),
                            ),
                          ],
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
