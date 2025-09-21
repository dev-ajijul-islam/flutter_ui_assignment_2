import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  final String title, image, batch, seatLeft, daysLeft;

  // "title": "App Development with Flutter",
  // "image": "assets/images/flutter.jpg",
  // "batch": "ব্যাচ ১৩",
  // "seatsLeft": "৩ সিট বাকি",
  // "daysLeft": "৮ দিন বাকি",

  const CourseCard({
    super.key,
    required this.title,
    required this.image,
    required this.batch,
    required this.seatLeft,
    required this.daysLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: <Widget>[
          Expanded(
            child: Column(
              children: [
                Expanded(
                  flex: 3,
                  child: Image.asset(
                    width: double.infinity,
                    height: double.infinity,
                    image,
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            height: 25,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Text(
                                  batch,
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 2),
                          Container(
                            height: 25,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.event_seat,
                                      size: 11,
                                      color: Colors.black87,
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      seatLeft,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 2),
                          Container(
                            height: 25,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.history,
                                      size: 11,
                                      color: Colors.black87,
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      daysLeft,
                                      style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Divider(),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: Colors.grey.shade300,
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "বিস্তারিত দেখি",
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 14
                          ),
                        ),
                        Icon(Icons.arrow_right_alt,size: 18,),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
