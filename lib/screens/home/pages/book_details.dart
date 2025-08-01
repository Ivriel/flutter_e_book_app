import 'package:e_book_app/themes.dart';
import 'package:flutter/material.dart';

class BookDetail extends StatelessWidget {
  static const nameRoute = '/bookDetails';
  const BookDetail({super.key});

  @override
  Widget build(BuildContext context) {

    final Map data = ModalRoute.of(context)?.settings.arguments as Map;

    Widget header() {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        margin: const EdgeInsets.only(top: 30, bottom: 50),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(Icons.chevron_left_rounded, size: 30)),
            Text(
              'Book Details',
              style: semiBoldText14.copyWith(color: blackColor),
            ),
            const Icon(Icons.share_outlined)
          ],
        ),
      );
    }

    Widget bookImage() {
      return Hero(
        tag: data['imageUrl'],
        child: Container(
          height: 267,
          width: 175,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(data['imageUrl']))
                  ),
        ),
      );
    }

    Widget infoDescription() {
      return Container(
        margin: const EdgeInsets.only(top: 20),
        padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 20),
        height: 60,
        decoration: BoxDecoration(
          color: greyColorInfo,
          borderRadius: BorderRadius.circular(9)
      ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Text(
                  'Rating',
                  style: mediumText10.copyWith(color: dividerColor),
                ),
                const SizedBox(height: 2),
                Text(
                  '4.8',
                  style: semiBoldText12.copyWith(color: blackColor2)
                )
              ],
            ),
            VerticalDivider(color: dividerColor,thickness: 1),
             Column(
              children: [
                Text(
                  'Number of Pages',
                  style: mediumText10.copyWith(color: dividerColor),
                ),
                const SizedBox(height: 2),
                Text(
                  '180 Pages',
                  style: semiBoldText12.copyWith(color: blackColor2)
                )
              ],
            ),
            VerticalDivider(color: dividerColor,thickness: 1),
             Column(
              children: [
                Text(
                  'Language',
                  style: mediumText10.copyWith(color: dividerColor),
                ),
                const SizedBox(height: 2),
                Text(
                  'ENG',
                  style: semiBoldText12.copyWith(color: blackColor2)
                )
              ],
            ),
          ],
        ),
      );
    }

    Widget saveButton(){
      return Positioned(
        top: 400,
        right: 30,
        child: Container(
          width: 50,
          height: 50,
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Image.asset('assets/icons/icon-save.png'),
          decoration: BoxDecoration(
            color: greenColor,
            shape: BoxShape.circle
          ),
        ),
      );
    }

    Widget buttonReadNow(){
      return Padding(
        padding: const EdgeInsets.only(top: 30),
        child: SizedBox(
          width: double.infinity,// biar selebar parentnya (column)
          child: ElevatedButton(
            onPressed: (){}, 
            style: ElevatedButton.styleFrom(
              backgroundColor: greenColor,
              padding: const EdgeInsets.symmetric(vertical: 10),
            ),
            child: Text(
              'Read Now',style: semiBoldText20.copyWith(color: whiteColor),
              )
            ),
        ),
      );
    }

    Widget description() {
      return Container(
        margin: const EdgeInsets.only(top: 50),
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
            color: whiteColor,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(30))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  //biar kalau yang section kiri di row itu kepanjangan, dia ga overflow. jadi dia bisa turun ke bawah yang kepanjangan itu tadi
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['title'],
                        style: semiBoldText20.copyWith(color: blackColor2), 
                        overflow: TextOverflow.ellipsis, // biar kalau overflow dia jadi titik titik
                      ),
                      Text(
                        data['writers'],
                        style: mediumText14.copyWith(color: greyColor),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  'Free Access',
                  style: mediumText14.copyWith(color: greenColor),
                )
              ],
            ),
            const SizedBox(height: 30),
            Text(
              'Description',
              style: semiBoldText14.copyWith(color: blackColor2),
            ),
            const SizedBox(height: 6),
            Text(
              'Enchantment, as defined by bestselling business guru Guy Kawasaki, is not about manipulating people. It transforms situations and relationships.',
              style: regularText12.copyWith(color: greyColor),
            ),
            infoDescription(),
            buttonReadNow()
          ],
        ),
      );
    }

    

    return Scaffold(
      backgroundColor: backgroundColor,
      body: ListView(
        children: [
          Stack(
            children: [
              Column(
                children: [
                  header(), bookImage(), description()
                ],
              ),
              saveButton()
            ],
          ),
        ],
      ),
    );
  }
}
