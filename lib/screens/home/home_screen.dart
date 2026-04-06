import 'package:flutter/material.dart';
import 'package:untitled/core/utils/app_assets.dart';
import 'package:untitled/core/utils/app_colors.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "/HomeScreen ";
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          title: Text(
            "Facebook",

            style: TextStyle(
              color: AppColors.blue,
              fontSize: 34,
              fontWeight: .bold,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Image.asset(AppIcons.add, width: 26),
            ),
            IconButton(
              onPressed: () {},
              icon: Image.asset(AppIcons.search, width: 24),
            ),
            IconButton(
              onPressed: () {},
              icon: Image.asset(AppIcons.messenger, width: 24),
            ),
          ],
          bottom: TabBar(
            labelColor: AppColors.blue,
            indicatorColor: AppColors.blue,
            indicatorSize: TabBarIndicatorSize.tab,
            unselectedLabelColor: AppColors.grey,
            tabs: <Widget>[
              Tab(icon: Image.asset(AppIcons.home)),
              Tab(icon: Image.asset(AppIcons.reels)),
              Tab(icon: Image.asset(AppIcons.profile)),
              Tab(icon: Image.asset(AppIcons.notifications)),
              Tab(
                icon: CircleAvatar(
                  backgroundImage: AssetImage(AppImages.worldCup),
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      spacing: 8,
                      children: [
                        CircleAvatar(
                          backgroundImage: AssetImage(AppImages.worldCup),
                          radius: 24,
                        ),

                        Text(
                          " What’s in Your Mind?",
                          style: TextStyle(color: AppColors.grey),
                        ),
                        Spacer(),
                        Image.asset(AppIcons.gallery),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: Container(height: 2, color: AppColors.grey)),
                SliverToBoxAdapter(
                  child: Container(
                    height: 200,
                    padding: EdgeInsets.all(16),
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return (index == 0)
                            ? Container(
                          width: 124,
                          height: 200,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Stack(
                            children: [
                              Column(
                                children: [
                                  Expanded(
                                    flex: 8,
                                    child: Image.asset(
                                      AppImages.worldCup,
                                      fit: .cover,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      "Create a \n story",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontWeight: .w400,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.stretch,
                                children: [
                                  Spacer(flex: 7),

                                  Center(
                                    child: CircleAvatar(
                                      backgroundColor: AppColors.white,
                                      radius: 18,
                                      child: CircleAvatar(
                                        backgroundColor: AppColors.blue,
                                        radius: 16,
                                        child: InkWell(
                                          child: Icon(
                                            Icons.add,
                                            color: AppColors.white,
                                          ),
                                          onTap: () {},
                                        ),
                                      ),
                                    ),
                                  ),

                                  Spacer(flex: 2),
                                ],
                              ),
                            ],
                          ),
                        )
                            : Container(
                          width: 124,
                          height: 200,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(AppImages.worldCup),
                              fit: .cover,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CircleAvatar(
                                  backgroundColor: AppColors.blue,
                                  radius: 24,
                                  child: CircleAvatar(
                                    backgroundImage: AssetImage(
                                      AppImages.goat,
                                    ),
                                    radius: 22,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(width: 5),
                      itemCount: 10,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: Container(height: 2, color: AppColors.grey)),
                SliverList.separated(
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          spacing: 8,
                          children: [
                            CircleAvatar(child: Image.asset(AppImages.routeLogo)),
                            Column(
                              spacing: 4,
                              children: [
                                Text(
                                  "Route",
                                  style: TextStyle(
                                    fontWeight: .w400,
                                    fontSize: 24,
                                  ),
                                ),
                                Row(
                                  spacing: 4,
                                  children: [
                                    Text(
                                      "8h",
                                      style: TextStyle(
                                        color: AppColors.grey,
                                        fontWeight: .w400,
                                        fontSize: 18,
                                      ),
                                    ),
                                    Icon(
                                      Icons.public,
                                      color: AppColors.grey,
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Spacer(),
                            Icon(Icons.more_horiz),
                          ],
                        ),
                        Image.asset(AppImages.route),
                        Row(
                          spacing: 4,
                          children: [
                            Image.asset(AppIcons.like),
                            Image.asset(AppIcons.comment),
                            Image.asset(AppIcons.share),
                            Spacer(),
                            Image.asset(AppIcons.save),
                          ],
                        ),
                      ],
                    ),
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                  itemCount: 10,
                )
              ],
            ),
            const Center(child: Text('Reels')),
            const Center(child: Text('Market Place')),
            const Center(child: Text('Friends')),
            const Center(child: Text('Notifications')),
            const Center(child: Text('Profile')),
          ],
        ),
      ),
    );
  }
}
