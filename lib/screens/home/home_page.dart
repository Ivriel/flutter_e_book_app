import 'package:e_book_app/models/book.dart';
import 'package:e_book_app/themes.dart';
import 'package:flutter/material.dart';
import 'components/trending_book.dart';
import 'components/recent_book.dart';

class HomePage extends StatefulWidget {
  static const nameRoute = '/homePage';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> _categories = [
    'All Books',
    'Comic',
    'Novel',
    'Manga',
    'Fairy Tales'
  ];

  int _isSelected = 0;
  @override
  Widget build(BuildContext context) {
    Widget header() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 30),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                      image: AssetImage('assets/images/profile-pic.png'))),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hello Sarah,', style: semiBoldText20),
                Text(
                  'Good Morning',
                  style: regularText14.copyWith(color: greyColor),
                )
              ],
            ),
            const Spacer(),
            Image.asset('assets/icons/icon-menu.png', width: 18)
          ],
        ),
      );
    }

    Widget searchField() {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 30),
        child: TextField(
          decoration: InputDecoration(
              hintText: 'Find Your Favorite Book',
              hintStyle: mediumText12.copyWith(color: greyColor),
              fillColor: greyColorSearchField,
              filled: true,
              border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(12)),
              isCollapsed: true,
              contentPadding: const EdgeInsets.all(16),
              suffixIcon: InkWell(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                      color: greenColor,
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(
                    Icons.search_rounded,
                    color: whiteColor,
                  ),
                ),
              )),
        ),
      );
    }

    Widget recentBook() {
      return const SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Row(
          children: [
            RecentBook(
              image: 'assets/images/recentbook_1.png',
              title: 'The Magic',
              percent: 0.5,
              textCompleted: '50% Completed',
            ),
            SizedBox(width: 20),
            RecentBook(
              image: 'assets/images/recentbook_2.png',
              title: 'The Martian',
              percent: 0.8,
              textCompleted: '80% Completed',
            )
          ],
        ),
      );
    }

    Widget categories(int index) {
      return GestureDetector(
        onTap: () {
          setState(() {
            _isSelected = index;
          });
        },
        child: Container(
          margin: const EdgeInsets.only(top: 30, right: 12),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
              color: _isSelected == index ? greenColor : transparentColor,
              borderRadius: BorderRadius.circular(6)),
          child: Text(_categories[index],
              style: semiBoldText14.copyWith(
                  color: _isSelected == index ? whiteColor : greyColor)),
        ),
      );
    }

    Widget listCategories() {
      return SingleChildScrollView(
        padding: const EdgeInsets.only(left: 30),
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _categories
              .asMap()
              .entries
              .map((MapEntry map) => categories(map.key))
              .toList(),
        ),
      );
    }

    Widget trendingBook() {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Row(
          children: bookLists.asMap().entries.map((MapEntry map)=> TrendingBook(info: bookLists[map.key],)).toList()
        ),
      );
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: ListView(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius:
                      const BorderRadius.only(bottomLeft: Radius.circular(30))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  header(),
                  const SizedBox(height: 30),
                  searchField(),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 33),
                    child: Text('RecentBook',
                        style: semiBoldText16.copyWith(color: blackColor)),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  recentBook()
                ],
              ),
            ),
            listCategories(),
            Padding(
              padding: const EdgeInsets.only(left: 30, top: 30),
              child: Text(
                'Trending Now',
                style: semiBoldText16.copyWith(color: blackColor),
              ),
            ),
            trendingBook(),
            const SizedBox(height: 30)
          ],
        ),
      ),
    );
  }
}

