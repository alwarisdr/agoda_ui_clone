import 'package:agoda_ui_clone/widgets/buildbottomnavbar.dart';
import 'package:agoda_ui_clone/widgets/buildpromotions.dart';
import 'package:agoda_ui_clone/widgets/buildsearchsection.dart';
import 'package:flutter/material.dart';
import 'package:agoda_ui_clone/widgets/widgets.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    buildCategoryCards(),
                    buildQuickLinks(),
                    buildInfoBanner(),
                    BuildPromotionsSection(),
                    buildCategoryPromotions(),
                    Buildsearchsection(),
                  ]
                ),
              ),
            ),
          ],
        ),
      ),
    bottomNavigationBar: Buildbottomnavbar(),
    );
  }
}
