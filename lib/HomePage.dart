import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> Chats = [
      {"name": "Kerry Lakin", "msg": "Love it! · now", "img": "assets/p1.jpg", "status": "read", "isGroup": false},
      {"name": "SHEIN", "msg": "This dress? 👗 or 👘 · 9m", "img": "assets/shein.png", "status": "unread", "isGroup": false},
      {"name": "Corey Ponder", "msg": "👊💥🏾🤛 · 37m", "img": "assets/p3.jpg", "status": "active", "isGroup": false},
      {"name": "Jessie Kim", "msg": "Sent a sticker · 8:24am", "img": "assets/p4.jpg", "status": "none", "isGroup": false},
      {"name": "Taylor Ward", "msg": "Your call! · Mon", "img": "assets/p6.jpg", "status": "none", "isGroup": false},
      {"name": "Amy & Leon", "msg": "I vote for skiing! · Mon", "img": ["assets/p1.jpg", "assets/p2.jpg"], "status": "unread", "isGroup": true},
      {"name": "Mia Reynolds", "msg": "See you there! · Sun", "img": "assets/p8.jpg", "status": "none", "isGroup": false},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        leadingWidth: 80,
        leading: Padding(
          padding: EdgeInsets.only(left: 16),
          child: CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage("assets/me.jpg"),
          ),
        ),
        title: Text(
          "Chats",
          style: TextStyle(color: Colors.black, fontSize: 32, fontWeight: FontWeight.bold),
        ),
        actions: [
          Icon(Icons.camera_alt, size: 28, color: Colors.black),
          SizedBox(width: 20),
          Icon(Icons.edit, size: 28, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Container(
              height: 45,
              decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(15)),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 18),
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: Chats.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Stack(
                      children: [
                        CircleAvatar(
                            radius: 36,
                            backgroundColor: Colors.grey,
                            child: CircleAvatar(
                                radius: 33,
                                backgroundColor: Colors.white,
                                child: CircleAvatar(radius: 30, backgroundImage: AssetImage("assets/me.jpg")))),
                        Positioned(
                            bottom: 10,
                            right: 2,
                            child: CircleAvatar(
                                radius: 14,
                                backgroundColor: Colors.white,
                                backgroundImage: AssetImage("assets/add.jpg"))),
                      ],
                    ),
                  );
                }
                final chat = Chats[index - 1];
                String displayImg = chat['isGroup'] == true ? chat['img'][0] : chat['img'];
                return Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: CircleAvatar(
                    radius: 36,
                    backgroundColor: (index == 2 || index == 3) ? Colors.blue : Colors.transparent,
                    child: CircleAvatar(
                        radius: 33,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(radius: 30, backgroundImage: AssetImage(displayImg))),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: Chats.length,
              separatorBuilder: (context, index) => SizedBox(height: 25),
              itemBuilder: (context, index) {
                final chat = Chats[index];
                return Row(
                  children: [
                    if (chat['isGroup'] == true)
                      SizedBox(
                        width: 70,
                        height: 70,
                        child: Stack(
                          children: [
                            Positioned(
                                right: 0,
                                top: 0,
                                child: CircleAvatar(radius: 26, backgroundImage: AssetImage(chat['img'][0]))),
                            Positioned(
                                left: 0,
                                bottom: 0,
                                child: CircleAvatar(
                                    radius: 26,
                                    backgroundImage: AssetImage(chat['img'][1]),
                                    child: Container(
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(color: Colors.white, width: 3))))),
                          ],
                        ),
                      )
                    else
                      Stack(
                        children: [
                          CircleAvatar(radius: 35, backgroundImage: AssetImage(chat['img'])),
                          if (chat["status"] == "active")
                            Positioned(
                                bottom: 2,
                                right: 2,
                                child: Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                        border: Border.all(color: Colors.white, width: 3)))),
                        ],
                      ),
                    SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(chat["name"], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                          SizedBox(height: 4),
                          Text(
                              chat["msg"],
                              style: TextStyle(
                                  color: chat["status"] == "unread" ? Colors.black : Colors.grey[600],
                                  fontSize: 15,
                                  fontWeight: chat["status"] == "unread" ? FontWeight.w600 : FontWeight.normal),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    if (chat["status"] == "unread")
                      CircleAvatar(radius: 7, backgroundColor: Colors.blue)
                    else if (chat["status"] == "read")
                      Icon(Icons.check_circle_outline, color: Colors.grey, size: 22),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.white,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(Icons.chat_bubble, size: 36, color: Colors.black),
                Positioned(
                  right: -4,
                  top: -4,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)),
                    constraints: BoxConstraints(minWidth: 20, minHeight: 20),
                    child: Text('2',
                        style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center),
                  ),
                ),
              ],
            ),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(Icons.people, size: 36, color: Colors.grey),
                Positioned(
                  right: -8,
                  top: -4,
                  child: Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(color: Color(0xFFC8E6C9), borderRadius: BorderRadius.circular(12)),
                    constraints: BoxConstraints(minWidth: 24, minHeight: 18),
                    child: Text('33',
                        style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center),
                  ),
                ),
              ],
            ),
            label: 'People',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore, size: 36, color: Colors.grey),
            label: 'Discover',
          ),
        ],
      ),
    );
  }
}