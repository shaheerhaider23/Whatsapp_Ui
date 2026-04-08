import 'package:flutter/material.dart';

class Myhomepage extends StatefulWidget {
  const Myhomepage({super.key});

  @override
  State<Myhomepage> createState() => _MyhomepageState();
}

class _MyhomepageState extends State<Myhomepage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.teal,
            title: const Text("Whatsapp"),
            bottom: const TabBar(tabs: [
              Tab(
                child: Text("Status"),
              ),
              Tab(
                child: Text("Chats"),
              ),
              Tab(
                child: Text("Call"),
              )
            ]),
            actions: [
              const Icon(Icons.search),
              const SizedBox(
                width: 10,
              ),
              PopupMenuButton(
                  icon: const Icon(Icons.more_vert_outlined),
                  itemBuilder: (
                    context,
                  ) =>
                      [
                        const PopupMenuItem(
                            value: '1', child: Text("new group")),
                        const PopupMenuItem(
                            value: '2', child: Text("settings ")),
                        const PopupMenuItem(value: '3', child: Text("Log out"))
                      ])
            ],
          ),
          body: TabBarView(
            children: [
              ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) {
                  return const ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://images.pexels.com/photos/26937707/pexels-photo-26937707/free-photo-of-washoe-lake-wild-horses.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load'),
                    ),
                    title: Text("MOM"),
                    subtitle: Text("35 min ago"),
                    trailing: Text(""),
                  );
                },
              ),
              ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) {
                  return const ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://images.pexels.com/photos/26937707/pexels-photo-26937707/free-photo-of-washoe-lake-wild-horses.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load'),
                    ),
                    title: Text("MOM"),
                    subtitle: Text("Where are you?"),
                    trailing: Text("6:40pm"),
                  );
                },
              ),
              ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://images.pexels.com/photos/26937707/pexels-photo-26937707/free-photo-of-washoe-lake-wild-horses.jpeg?auto=compress&cs=tinysrgb&w=600&lazy=load'),
                    ),
                    title: const Text("MOM"),
                    subtitle: Text(index / 2 == 0
                        ? "you missed call"
                        : "you missed video call"),
                    trailing:
                        Icon(index / 2 == 0 ? Icons.phone : Icons.video_call),
                  );
                },
              ),
            ],
          ),
        ));
  }
}
