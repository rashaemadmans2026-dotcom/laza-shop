import 'package:flutter/material.dart';

class BannerPageView extends StatelessWidget {
  const BannerPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> banners = [
      'https://fakestoreapi.com/img/71li-ujtlUL._AC_UX679_.jpg',
      'https://fakestoreapi.com/img/71YXzeWusdL._AC_UY879_.jpg',
      'https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_.jpg',
    ];

    return SizedBox(
      height: 200,
      child: PageView.builder(
        itemCount: banners.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage(banners[index]),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.3), Colors.transparent],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}