import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/network/api_urls.dart';

import 'package:movie_app/core/utils/app_constence.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:movie_app/core/utils/dummy.dart';

import 'package:shimmer/shimmer.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        key: Key(AppConstence.scrollingKey),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeIn(
              duration: Duration(microseconds: 500),
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 400,
                  viewportFraction: 1,
                  onPageChanged: (index, reason) {},
                ),
                items: moviesList.map((item) {
                  return GestureDetector(
                    key: Key(AppConstence.openMenuMinimalDetails),
                    onTap: () {},
                    child: Stack(
                      children: [
                        ShaderMask(
                          shaderCallback: (rect) {
                            return LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black,
                                Colors.black,
                                Colors.transparent,
                              ],
                              stops: [0, 0.3, 0.5, 1],
                            ).createShader(
                              Rect.fromLTRB(0, 0, rect.width, rect.height),
                            );
                          },
                          blendMode: BlendMode.dstIn,
                          child: CachedNetworkImage(
                            height: 560,
                            imageUrl: ApiUrls.imageUrl(item.backdropPath),
                            fit: BoxFit.cover,
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 16),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      color: Colors.redAccent,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      "Now Playing".toUpperCase(),
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: 16),
                                child: Text(
                                  item.title,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 24),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            Container(
              margin: EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular",
                    style: GoogleFonts.poppins(
                      fontSize: 19,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.15,
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Row(
                        children: [
                          Text("See More"),
                          Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            FadeIn(
              duration: Duration(milliseconds: 500),
              child: SizedBox(
                height: 170,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: moviesList.length,
                  itemBuilder: (context, index) {
                    final movie = moviesList[index];
                    return Container(
                      padding: EdgeInsets.only(right: 8),
                      child: InkWell(
                        onTap: (){},
                        child: ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          child: CachedNetworkImage(
                            width: 120,
                            fit: BoxFit.cover,
                              imageUrl: ApiUrls.imageUrl(movie.backdropPath),
                            placeholder: (context,url)=>Shimmer.fromColors(
                               baseColor: Colors.grey[850]!, 
                               highlightColor: Colors.grey[800]!,
                                child: Container(
      height: 170,
      width: 170,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
                                ),
                               ),
                               errorWidget: (context,url,error)=>Icon(Icons.error),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            Container(
              margin: EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Top Rated",style: GoogleFonts.poppins(
                    fontSize: 19,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.15,
                  ),),
                  InkWell(
                    onTap: (){},
                    child: Padding(padding: EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Text("See More"),
                        Icon(Icons.arrow_forward_ios)
                      ],
                    ),
                    ),
                  ),
                ],
              ),
            ),
             FadeIn(
              duration: Duration(milliseconds: 500),
              child: SizedBox(
                height: 170,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: moviesList.length,
                  itemBuilder: (context, index) {
                    final movie = moviesList[index];
                    return Container(
                      padding: EdgeInsets.only(right: 8),
                      child: InkWell(
                        onTap: (){},
                        child: ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          child: CachedNetworkImage(
                            width: 120,
                            fit: BoxFit.cover,
                             imageUrl: ApiUrls.imageUrl(movie.backdropPath),
                            placeholder: (context,url)=>Shimmer.fromColors(
                               baseColor: Colors.grey[850]!, 
                               highlightColor: Colors.grey[800]!,
                                child: Container(
      height: 170,
      width: 170,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
                                ),
                               ),
                               errorWidget: (context,url,error)=>Icon(Icons.error),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 50,)
          ],
        ),
      ),
    );
  }
}
