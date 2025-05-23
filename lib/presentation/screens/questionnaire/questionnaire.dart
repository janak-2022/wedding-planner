

import 'package:flutter/material.dart';

class Questionnaire extends StatefulWidget {
  const Questionnaire({super.key});

  @override
  State<Questionnaire> createState() => _QuestionnaireState();
}

class _QuestionnaireState extends State<Questionnaire> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // PageView.builder(
        //   itemCount: snapshot.length,
        //   controller: cubit.pageController,
        //   physics: ClampingScrollPhysics(),
        //   onPageChanged: (index) => cubit.currentPage.value = index,
        //   itemBuilder: (BuildContext context, int index) {
        //     return Stack(
        //       children: [
        //         _PageBackgroundWidget(
        //           imagePath: snapshot[index].imagePath,
        //         ),
        //         Positioned(
        //           left: 20,
        //           right: 20,
        //           bottom: 180,
        //           child: _PageContentWidget(
        //             title: snapshot[index].title,
        //             message: snapshot[index].message,
        //           ),
        //         ),
        //       ],
        //     );
        //   },
        // ),

      ],
    );
  }
}
