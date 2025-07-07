import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  @override
  Widget build(BuildContext context) {
    List<Widget> carouselItems = [
      Image.network('<--IMAGE-URL-ONE-->'),
      Image.network('<--IMAGE-URL-TWO-->'),
      Image.network('<--IMAGE-URL-THREE-->'),
    ];

    return BlocBuilder<CountdownCubit, CountdownState>(
      builder: (context, state) {
        Size size = MediaQuery.of(context).size;

        return ScaffoldWidget(
          appBar: AppBarWidget(title: context.strings.countdown),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CarouselSlider(
                    items: [
                      CountdownItemWidget(
                        key: ValueKey(0),
                        cover: AppImages.imgIntro1,
                        title: 'James & Marie',
                        date: DateTime(2025, 07, 30, 12, 30, 00),
                      ),
                      CountdownItemWidget(
                        key: ValueKey(1),
                        cover: AppImages.imgIntro1,
                        title: 'James & Marie',
                        date: DateTime(2025, 07, 30, 12, 30, 00),
                      ),
                      CountdownItemWidget(
                        key: ValueKey(2),
                        cover: AppImages.imgIntro1,
                        title: 'James & Marie',
                        date: DateTime(2025, 07, 30, 12, 30, 00),
                      ),
                    ],
                    options: CarouselOptions(
                      height: size.height * 0.7,
                      autoPlay: true,
                      viewportFraction: 0.85,
                      enlargeFactor: 0.2,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: true,
                      onPageChanged: (index, reason) {},
                    ),
                  ),
                ],
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {},
            child: const Icon(Icons.add, size: 32),
          ),
        );
      },
    );
  }
}
