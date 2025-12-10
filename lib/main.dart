import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tp/calendar_page.dart';
const facon = Colors.greenAccent;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hotel Booking',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: MyAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SearchSection(),
            HotelSection(),
          ],
        ),
      ),
    );
  }
}

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  MyAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: Colors.grey[800],
          size: 24,
        ),
        onPressed: () {
          // Navigator.pop(context); // à activer si tu viens d'une autre page
        },
      ),
      title: Text(
        'Explore',
        style: GoogleFonts.nunito(
          color: Colors.black,
          fontSize: 22,
          fontWeight: FontWeight.w800,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(
            Icons.favorite_outline_rounded,
            size: 24,
          ),
          color: Colors.grey[800],
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(
            Icons.place_outlined,
            size: 24,
          ),
          color: Colors.grey[800],
          onPressed: () {},
        ),
      ],
    );
  }
}

class SearchSection extends StatelessWidget {
  SearchSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      color: Colors.grey[100],
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Column(
        children: [
          Row(
            children: [
              // Champ de recherche
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(left: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Search...',
                      contentPadding: EdgeInsets.all(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Bouton Calendrier
              Container(
                height: 50,
                width: 50,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(25),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CalendarPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor: facon,
                    padding: const EdgeInsets.all(10),
                    elevation: 0,
                  ),
                  child: const Icon(
                    Icons.search,
                    size: 24,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Infos date + rooms
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // LEFT
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Choose date',
                    style: GoogleFonts.nunito(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '12 DEC - 22 DEC',
                    style: GoogleFonts.nunito(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              // RIGHT
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Number of room',
                    style: GoogleFonts.nunito(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '1 Room - 2 Adults',
                    style: GoogleFonts.nunito(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}

class HotelSection extends StatelessWidget {
  HotelSection({super.key});

  final List<Map<String, String>> hotelList = const [
    {
      'title': 'Grand Royal Hotel',
      'place': 'Wembley, London',
      'distance': '2',
      'picture': 'images/image4.jpg',
      'reviews': '80',
      'price': '180',
    },
    {
      'title': 'Queen Hotel',
      'place': 'Wembley, London',
      'distance': '2',
      'picture': 'images/image3.jpg',
      'reviews': '80',
      'price': '220',
    },
    {
      'title': 'Radisson',
      'place': 'Senegal, Dakar',
      'distance': '2',
      'picture': 'images/image1.jpg',
      'reviews': '120',
      'price': '200',
    },
    {
      'title': 'Riu Baobab',
      'place': 'Senegal, Dakar',
      'distance': '2',
      'picture': 'images/image2.jpg',
      'reviews': '70',
      'price': '250',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${hotelList.length} hotels found',
                style: GoogleFonts.nunito(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                children: [
                  Text(
                    'Filters',
                    style: GoogleFonts.nunito(
                      color: Colors.black,
                      fontSize: 15,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.filter_list_outlined,
                      color: facon,
                    ),
                    onPressed: () {},
                  )
                ],
              )
            ],
          ),

          // LISTE HÔTELS
          Column(
            children: hotelList.map((hotel) {
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    // IMAGE
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                          child: SizedBox(
                            height: 200,
                            width: double.infinity,
                            child: Image.asset(
                              hotel['picture']!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        // LIKE BUTTON
                        Positioned(
                          top: 10,
                          right: 10,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 6,
                                )
                              ],
                            ),
                            child: const Icon(
                              Icons.favorite_border,
                              color: Colors.teal,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // INFO
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // LEFT
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hotel['title']!,
                                  style: GoogleFonts.nunito(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Text(
                                      hotel['place']!,
                                      style: GoogleFonts.nunito(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    const Icon(
                                      Icons.location_on,
                                      size: 16,
                                      color: Colors.teal,
                                    ),
                                    Text(
                                      "${hotel['distance']} km to city",
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 13,
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.star,
                                        color: Colors.orange, size: 18),
                                    const Icon(Icons.star,
                                        color: Colors.orange, size: 18),
                                    const Icon(Icons.star,
                                        color: Colors.orange, size: 18),
                                    const Icon(Icons.star,
                                        color: Colors.orange, size: 18),
                                    const Icon(Icons.star_half,
                                        color: Colors.orange, size: 18),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${hotel['reviews']} Reviews',
                                      style: GoogleFonts.nunito(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),

                          // PRICE
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '\$${hotel['price']}',
                                style: GoogleFonts.nunito(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                '/per night',
                                style: GoogleFonts.nunito(
                                  fontSize: 13,
                                  color: Colors.grey,
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              );
            }).toList(),
          )
        ],
      ),
    );
  }
}