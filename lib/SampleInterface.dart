import 'package:flutter/material.dart';

class Interface extends StatelessWidget {
  const Interface({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueGrey),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.tealAccent,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Icon(Icons.grid_view_outlined),
                  ),
                  Column(
                    children: [
                      Text(
                        "Current Location",
                        style: TextStyle(color: Colors.grey),
                      ),
                      Text(
                        "New Austen georgia Italy...",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Badge.count(
                      count: 11,
                      child: Icon(Icons.notifications),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              TextField(
                decoration: InputDecoration(
                  hintText: "Search By",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  prefixIcon: Icon(Icons.search, color: Colors.pinkAccent),
                  suffixIcon: Icon(Icons.list, color: Colors.black),
                ),
              ),

              SizedBox(height: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Location catogeries",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 10,
                      children: [
                        CustomLocation(
                          name: "Nepal",
                          image:
                              "https://upload.wikimedia.org/wikipedia/commons/3/38/Kathmandu_und_Bhaktapur_2013-05-11_16-03-39.jpg",
                          colors: Colors.red,
                        ),
                        CustomLocation(
                          name: "italy",
                          image:
                              "https://www.thoughtco.com/thmb/ZCjLRkg5am4_3-zfnkyI4oGgvoM=/2082x0/filters:no_upscale():max_bytes(150000):strip_icc()/sunrise-at-the-colosseum--rome--italy-175572577-5aa29950c5542e00364d91f9.jpg",
                        ),
                        CustomLocation(
                          name: "London",
                          image:
                              "https://evanevanstours.com/blog/wp-content/uploads/2020/09/London-satue.jpg",
                        ),
                        CustomLocation(
                          name: "India",
                          image:
                              "https://www.holidify.com/images/cmsuploads/compressed/Taj_Mahal_20180814141729.png",
                        ),
                        CustomLocation(
                          name: "China",
                          image:
                              "https://www.topcount.co/wp-content/uploads/2015/07/Temple-of-Heaven.jpg",
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Recommended",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  height: 250,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    image: DecorationImage(
                                      image: NetworkImage(
                                        "http://pooldoctor.com/wp-content/uploads/2013/08/MainImage1.jpg",
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: -20,
                                  right: 10,
                                  child: CircleAvatar(
                                    backgroundColor: const Color.fromARGB(
                                      255,
                                      240,
                                      33,
                                      95,
                                    ),
                                    child: Badge.count(
                                      count: 4,
                                      backgroundColor: const Color.fromARGB(
                                        255,
                                        171,
                                        214,
                                        17,
                                      ),
                                      textColor: const Color.fromARGB(
                                        255,
                                        0,
                                        0,
                                        0,
                                      ),
                                      child: Icon(Icons.favorite),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Kili Beach",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                    Row(
                                      spacing: 5,
                                      children: [
                                        Icon(Icons.location_on_rounded),
                                        Text("Indonesia"),
                                      ],
                                    ),
                                  ],
                                ),
                                Text("Per person"),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container CustomLocation({
    required String name,
    required String image,
    Color colors = Colors.grey,
  }) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        spacing: 10,
        children: [
          CircleAvatar(backgroundImage: NetworkImage(image)),
          Text(name),
        ],
      ),
    );
  }
}
