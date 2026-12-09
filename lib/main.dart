import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Dashboard UI',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: ListView(
        children: [
          const _Header(),
          const SizedBox(height: 30),
          const _SectionTitle('Overview'),
          const SizedBox(height: 14),
          const _Statistics(),
          const SizedBox(height: 30),
          const _SectionTitle('Quick Actions'),
          const SizedBox(height: 14),
          const _QuickActions(),
          const SizedBox(height: 30),
          const _SectionTitle('Recent Activity'),
          const SizedBox(height: 14),
          const _RecentActivity(),
          const SizedBox(height: 30),
          const _SectionTitle('My Courses'),
          const SizedBox(height: 14),
          const _Courses()
        ],
      ),
    );
  }
}
class _Header extends StatelessWidget {
  const _Header();

  final name = 'Eyosiyas';  

  @override
  Widget build(BuildContext context){
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning',
                style: TextStyle(fontSize: 17, color: Color.fromARGB(255, 176, 166, 164)),
              ),
              SizedBox(height: 2,),
              Text(
                name,
                style: TextStyle(fontSize: 35)
              )
            ],
          ),
        ),
        CircleAvatar(
          radius: 29,
          backgroundColor: Color(0xFFF4D9B8),
          backgroundImage: AssetImage('assets/images/avatar.png'),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget{
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
      return Text(
        title,
        style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700)
      );    
  }
}

class _Statistics extends StatelessWidget{
  const _Statistics();

  @override
  Widget build(BuildContext context) {
    const data = [
      {
        "label": 'Courses\nEnrolled',
        "value": "4",
        "icon": Icons.menu_book_rounded,
        "color": Color(0xFF5748B5),
        "tint": Color(0xFFEAE6FB)
      },
      {
        "label": 'Assignments\nDue',
        "value": "3",
        "icon": Icons.assignment_outlined,
        "color": Color(0xFFA64E1C),
        "tint": Color(0xFFFFE9DC)
      },
      {
        "label": 'Attendance',
        "value": "90%",
        "icon": Icons.event_available_outlined,
        "color": Color(0xFF286899),
        "tint": Color(0xFFDDEEFF)
      },
      {
        "label": 'GPA',
        "value": "3.5",
        "icon": Icons.star_border_rounded,
        "color": Color(0xFF167457),
        "tint": Color(0xFFDDF3E9)
      },
    ];
    return Row(
      children: [
        for(var i = 0; i < data.length; i++)...[
          Expanded(
            child: Container(
              constraints: const BoxConstraints(minHeight: 142),
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF251B3D).withValues(alpha: 0.30),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
              child: Column(
                children: [
                    Icon(data[i]["icon"] as IconData, color: data[i]["color"] as Color),
                    const SizedBox(height: 10),
                    Text(data[i]["value"] as String),
                    const SizedBox(height: 3),
                    Text(data[i]["label"] as String),
                  ],
                )
            )
          )
        ],
      ],
    );    
  }
}

class _QuickActions extends StatelessWidget{
  const _QuickActions();

  @override
  Widget build(BuildContext context) {

    const actions = [
      {
        "label": "Schedule",
        "icon": Icons.calendar_month_outlined, 
        "color": Color.fromARGB(255, 66, 50, 136)
      },
      {
        "label": "Library",
        "icon": Icons.menu_book_outlined, 
        "color": Color(0xFFA64E1C)
      },
      {
        "label": "Grades",
        "icon": Icons.school_outlined, 
        "color": Color(0xFF167457)
      },
      {
        "label": "Messages",
        "icon": Icons.chat_bubble_outline_rounded,
        "color": Color(0xFF286899)
      },
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1,
      children: [
        for(final action in actions)...[
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF251B3D).withValues(alpha: 0.30),
                  blurRadius: 20,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(action["icon"] as IconData, color: action["color"] as Color,),
                const SizedBox(height: 18),
                Text(action['label'] as String, style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600))
              ],
            )
          )
        ]
      ],
    );
  }
}

class _RecentActivity extends StatelessWidget{
  const _RecentActivity();

  @override
  Widget build(BuildContext context) {

    const activities = [
      {
        "title": "Submitted Mobile Dev Assignment 3",
        "time": "2 hours ago",
        "icon": Icons.upload_rounded,
        "color":  Color(0xFF5748B5),
      },
      {
        "title": 'New Grade Published',
        "time": 'Yesterday',
        "icon": Icons.workspace_premium_outlined,
        "color":  Color(0xFF167457),
      },
      {
        "title": 'New Announcement Available',
        "time":  '2 days ago',
        "icon": Icons.campaign_outlined,
        "color": Color(0xFFA64E1C),
      },
      {
        "title": 'Message Received',
        "time": '3 days ago',
        "icon": Icons.mail_outline_rounded,
        "color": Color(0xFF286899),
      },
    ];
    
    return Column(
      children: [
        for(final activity in activities)...[
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            padding: const EdgeInsets.all(16),
            decoration:  BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF251B3D).withValues(alpha: 0.30),
                  blurRadius: 20,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(activity["icon"] as IconData, color: activity["color"] as Color,),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activity["title"] as String,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activity["time"] as String,
                        style: const TextStyle(fontSize: 14, color: Color(0xFF69656F)),
                      ),
                    ],
                  )
                )
              ],
            )

          )
        ]
      ],
    );
  }
}

class _Courses extends StatelessWidget{
  const _Courses();


  @override
  Widget build(BuildContext context) {

    const courses = [
      {
        "title": 'Mobile App Development',
        "instructor": 'Mr. Abebe',
        "week": 5,
        "color": Color(0xFF5748B5),
        "icon": Icons.phone_android_outlined,
      },
      {
        "title": 'Backend Development',
        "instructor": 'Mr. Eyosiyas',
        "week": 10,
        "color": Color(0xFF5748B5),
        "icon": Icons.phone_android_outlined,
      },
      {
        "title": 'Database Systems',
        "instructor": 'Ms. Hana',
        "week": 7,
        "color": Color(0xFF21806C),
        "icon": Icons.storage_outlined,
      },
    ];

    return SizedBox(
      height: 290,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: courses.length,
        itemBuilder: (context, index){
          final course = courses[index];

          return SizedBox(
            width: 270,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF251B3D).withValues(alpha: 0.30),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ],
              ),
              child: Column(
                children: [
                  Container(
                    height: 138,
                    color: course["color"] as Color,
                    alignment: Alignment.center,
                    child: Icon(course["icon"] as IconData, size: 70, color: Colors.white),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course["title"] as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Instructor: ${course["instructor"] as String}',
                          style: const TextStyle(color: Color(0xFF69656F)),
                        ),
                        const SizedBox(height: 20),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            width: double.infinity,
                            child: LinearProgressIndicator(
                              value: (course["week"] as int) / 12,
                              minHeight: 7,
                              backgroundColor: Color(0xFFE7E4EC),
                            ),
                          )
                        ),
                        const SizedBox(height: 8),
                        Text("week ${course['week']} of 12", style: const TextStyle(color: Color(0xFF69656F))),
                      ],
                    ),
                  )
                ],
              )
            )
          );
        }
      ),
    );
  }
}







// appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: .center,
//           children: [
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ),