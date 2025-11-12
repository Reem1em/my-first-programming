import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // الدالة الي تشيل العلامة الحمرا
      home: Scaffold( // الهيكل الاساسي للتطبيق 
        appBar: AppBar( // الجزء العلوي
          backgroundColor: const Color.fromARGB(255, 255, 201, 201),
          title: Column( // سطرين فوق بعض
            crossAxisAlignment: CrossAxisAlignment.start, // عشان السطور تكون محاذية لليسار 
            children: [
              Text(
                'Hello Reem',
                style: TextStyle(
                  fontSize: 20,
                  color: const Color.fromARGB(255, 0, 0, 0),
                
                ),

              ),
              Text(
                'You have work to do!',
                style: TextStyle(
                  color: const Color.fromARGB(255, 0, 0, 0),
                  fontSize: 15,
                ),
              ),
            ],
          ),
          actions: [ // اشياء تجي بالجهة الثانية من الاب بار مثل الايقونات وغيرها
            Icon(Icons.notification_add),
            SizedBox(width: 20),
            Icon(Icons.menu),
            SizedBox(width: 10),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(30), //  يضيف مسافة من كل الجهات
          child: SingleChildScrollView( // سكرولينق
            child: Column( // عشان كل العناصر تجي تحت بعض
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cards Row 1
                Row( // يصفهم جنب بعض الكرتين 
                  children: [
                    Expanded( // عشان كل كرت ياخذ نصف الشاشة
                      child: MyCard(
                        text1: 'Today',
                        text2: '6',
                        iconData: Icons.notifications_active,
                        backgroundColor: const Color.fromARGB(255, 182, 255, 98),
                      ),
                    ),
                    SizedBox(width: 10), // مسافة بين الكروت 
                    Expanded(
                      child: MyCard(
                        text1: 'Next Day',
                        text2: '7',
                        iconData: Icons.navigate_next,
                        backgroundColor: Colors.yellowAccent,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),

                // Cards Row 2
                Row(
                  children: [
                    Expanded(
                      child: MyCard(
                        text1: 'Must Do',
                        text2: '4',
                        iconData: Icons.star,
                        backgroundColor: Colors.purpleAccent,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: MyCard(
                        text1: 'All',
                        text2: '15',
                        iconData: Icons.apps,
                        backgroundColor: Colors.pinkAccent.shade100,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Tasks Section
                Text(
                  'Tasks of the days',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 10),

                // Task 1
                Text(
                  'Learn Networking',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 180, 205, 247),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Icon(Icons.network_check),
                        SizedBox(width: 10),
                        Expanded(child: Text('Attend  a Cisco networking course ')),
                        Icon(Icons.check_box_outline_blank),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Task 2
                Text(
                  'Attend Bootcamp',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 179, 252, 201),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Icon(Icons.school),
                        SizedBox(width: 10),
                        Expanded(child: Text('Attend Hash Plus Camp')),
                        Icon(Icons.check_box_outline_blank),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Task 3
                Text(
                  'Exercise',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600, //اتحكم بسمك الخط
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.purple.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Icon(Icons.fitness_center),
                        SizedBox(width: 10),
                        Expanded(child: Text('30 mins home workout')),
                        Icon(Icons.check_box_outline_blank),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Task 4
                Text(
                  'Quran Reading',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),// يعطي مسافة متماثلة من جهة اليمين و اليسار
                    child: Row(
                      children: [
                        Icon(Icons.menu_book),
                        SizedBox(width: 10),
                        Expanded(child: Text('Read daily Quran pages')),
                        Icon(Icons.check_box_outline_blank),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Task Card Widget
class MyCard extends StatelessWidget {
  final String text1;
  final String text2;
  final IconData iconData;
  final Color backgroundColor;

  const MyCard({
    super.key,
    required this.text1,
    required this.text2,
    required this.iconData,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Icon(iconData),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text1,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                text2,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}