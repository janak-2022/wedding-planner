import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CategoryIconWidget extends StatelessWidget {
  const CategoryIconWidget({super.key, required this.icon, this.size = 26});

  final CategoryIcon icon;
  final double size;

  Future<Widget> recolorSvg(BuildContext context, String assetPath) async {
    String rawSvg = await rootBundle.loadString(assetPath);

    final color = Theme.of(context).primaryColor;

    rawSvg = rawSvg.replaceAll("#7DA89B", color.toHex());

    return SvgPicture.string(
      rawSvg,
      height: size,
      width: size,
    ); // Use size parameter
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: recolorSvg(context, icon.path),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(
            height: size,
            width: size,
            child: const CircularProgressIndicator(strokeWidth: 2),
          );
        } else if (snapshot.hasError) {
          return const Icon(Icons.error, size: 24);
        } else {
          return snapshot.data!;
        }
      },
    );
  }
}

enum IconsCategory {
  makeupArtistBeauty('Makeup Artist/Beauty'),
  catering('Catering'),
  venue('Venue'),
  cakes('Cakes'),
  videographer('Videographer'),
  weddingPlannerCelebrants('Wedding Planner/Celebrants'),
  jeweler('Jeweler'),
  photographer('Photographer'),
  transportation('Transportation'),
  rentalCompany('Rental Company'),
  officiant('Officiant'),
  entertainment('Entertainment'),
  musicDj('Music/DJ'),
  band('Band'),
  flowersFlorist('Flowers/Florist'),
  attire('Attire'),
  stationer('Stationer'),
  weddingAttireDress('Wedding Attire/Dress'),
  barServices('Bar Services'),
  favours('Favours'),
  invitations('Invitations'),
  decor('Decor');

  final String displayName;

  const IconsCategory(this.displayName);
}

enum CategoryIcon {
  attire1('assets/icons/category/ic_attire_1.svg', IconsCategory.attire),
  attire2('assets/icons/category/ic_attire_2.svg', IconsCategory.attire),
  attire3('assets/icons/category/ic_attire_3.svg', IconsCategory.attire),
  attire4('assets/icons/category/ic_attire_4.svg', IconsCategory.attire),
  attire5('assets/icons/category/ic_attire_5.svg', IconsCategory.attire),
  attire6('assets/icons/category/ic_attire_6.svg', IconsCategory.attire),
  attire7('assets/icons/category/ic_attire_7.svg', IconsCategory.attire),
  band1('assets/icons/category/ic_band_1.svg', IconsCategory.band),
  band2('assets/icons/category/ic_band_2.svg', IconsCategory.band),
  band3('assets/icons/category/ic_band_3.svg', IconsCategory.band),
  bar1('assets/icons/category/ic_bar_1.svg', IconsCategory.barServices),
  bar2('assets/icons/category/ic_bar_2.svg', IconsCategory.barServices),
  bar3('assets/icons/category/ic_bar_3.svg', IconsCategory.barServices),
  building1('assets/icons/category/ic_building_1.svg', IconsCategory.venue),
  building2('assets/icons/category/ic_building_2.svg', IconsCategory.venue),
  building3('assets/icons/category/ic_building_3.svg', IconsCategory.venue),
  building4('assets/icons/category/ic_building_4.svg', IconsCategory.venue),
  cake1('assets/icons/category/ic_cake_1.svg', IconsCategory.cakes),
  cake2('assets/icons/category/ic_cake_2.svg', IconsCategory.cakes),
  cake3('assets/icons/category/ic_cake_3.svg', IconsCategory.cakes),
  catering1('assets/icons/category/ic_catering_1.svg', IconsCategory.catering),
  catering2('assets/icons/category/ic_catering_2.svg', IconsCategory.catering),
  catering3('assets/icons/category/ic_catering_3.svg', IconsCategory.catering),
  decor1('assets/icons/category/ic_decor_1.svg', IconsCategory.decor),
  decor2('assets/icons/category/ic_decor_2.svg', IconsCategory.decor),
  decor3('assets/icons/category/ic_decor_3.svg', IconsCategory.decor),
  entertainment1(
    'assets/icons/category/ic_entertainment_1.svg',
    IconsCategory.entertainment,
  ),
  entertainment2(
    'assets/icons/category/ic_entertainment_2.svg',
    IconsCategory.entertainment,
  ),
  entertainment3(
    'assets/icons/category/ic_entertainment_3.svg',
    IconsCategory.entertainment,
  ),
  flower1(
    'assets/icons/category/ic_flower_1.svg',
    IconsCategory.flowersFlorist,
  ),
  flower2(
    'assets/icons/category/ic_flower_2.svg',
    IconsCategory.flowersFlorist,
  ),
  flower3(
    'assets/icons/category/ic_flower_3.svg',
    IconsCategory.flowersFlorist,
  ),
  invitation1(
    'assets/icons/category/ic_invitation_1.svg',
    IconsCategory.invitations,
  ),
  invitation2(
    'assets/icons/category/ic_invitation_2.svg',
    IconsCategory.invitations,
  ),
  invitation3(
    'assets/icons/category/ic_invitation_3.svg',
    IconsCategory.invitations,
  ),
  invitation4(
    'assets/icons/category/ic_invitation_4.svg',
    IconsCategory.invitations,
  ),
  invitation5(
    'assets/icons/category/ic_invitation_5.svg',
    IconsCategory.invitations,
  ),
  jewelery1('assets/icons/category/ic_jewelery_1.svg', IconsCategory.jeweler),
  jewelery2('assets/icons/category/ic_jewelery_2.svg', IconsCategory.jeweler),
  jewelery3('assets/icons/category/ic_jewelery_3.svg', IconsCategory.jeweler),
  jewelery4('assets/icons/category/ic_jewelery_4.svg', IconsCategory.jeweler),
  jewelery5('assets/icons/category/ic_jewelery_5.svg', IconsCategory.jeweler),
  makeup1(
    'assets/icons/category/ic_makeup_1.svg',
    IconsCategory.makeupArtistBeauty,
  ),
  makeup2(
    'assets/icons/category/ic_makeup_2.svg',
    IconsCategory.makeupArtistBeauty,
  ),
  makeup3(
    'assets/icons/category/ic_makeup_3.svg',
    IconsCategory.makeupArtistBeauty,
  ),
  music1('assets/icons/category/ic_music_1.svg', IconsCategory.musicDj),
  music2('assets/icons/category/ic_music_2.svg', IconsCategory.musicDj),
  music3('assets/icons/category/ic_music_3.svg', IconsCategory.musicDj),
  officiant1(
    'assets/icons/category/ic_officiant_1.svg',
    IconsCategory.officiant,
  ),
  officiant2(
    'assets/icons/category/ic_officiant_2.svg',
    IconsCategory.officiant,
  ),
  officiant3(
    'assets/icons/category/ic_officiant_3.svg',
    IconsCategory.officiant,
  ),
  photographer1(
    'assets/icons/category/ic_photographer_1.svg',
    IconsCategory.photographer,
  ),
  photographer2(
    'assets/icons/category/ic_photographer_2.svg',
    IconsCategory.photographer,
  ),
  photographer3(
    'assets/icons/category/ic_photographer_3.svg',
    IconsCategory.photographer,
  ),
  stationer1(
    'assets/icons/category/ic_stationer_1.svg',
    IconsCategory.stationer,
  ),
  stationer2(
    'assets/icons/category/ic_stationer_2.svg',
    IconsCategory.stationer,
  ),
  stationer3(
    'assets/icons/category/ic_stationer_3.svg',
    IconsCategory.stationer,
  ),
  transportation1(
    'assets/icons/category/ic_transportation_1.svg',
    IconsCategory.transportation,
  ),
  transportation2(
    'assets/icons/category/ic_transportation_2.svg',
    IconsCategory.transportation,
  ),
  transportation3(
    'assets/icons/category/ic_transportation_3.svg',
    IconsCategory.transportation,
  ),
  videographer1(
    'assets/icons/category/ic_videographer_1.svg',
    IconsCategory.videographer,
  ),
  videographer2(
    'assets/icons/category/ic_videographer_2.svg',
    IconsCategory.videographer,
  ),
  videographer3(
    'assets/icons/category/ic_videographer_3.svg',
    IconsCategory.videographer,
  );

  final String path;
  final IconsCategory category;

  const CategoryIcon(this.path, this.category);
}
