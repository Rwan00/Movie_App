import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/core/services/service_locator.dart';

import 'package:movie_app/core/utils/app_constence.dart';
import 'package:movie_app/movies/presentation/controllers/movie_bloc.dart';
import 'package:movie_app/movies/presentation/controllers/movie_events.dart';

import 'package:movie_app/movies/presentation/widgets/now_playing_widget.dart';
import 'package:movie_app/movies/presentation/widgets/popular_items_widget.dart';
import 'package:movie_app/movies/presentation/widgets/top_rated_widget.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MovieBloc>()..add(GetNowPlayingMoviesEvent()),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SingleChildScrollView(
          key: Key(AppConstence.scrollingKey),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NowPlayingWidget(),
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
                        color: Colors.white,
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Row(
                          children: [
                            Text(
                              "See More",
                              style: TextStyle(color: Colors.white),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              PopularItemsWidget(),
              Container(
                margin: EdgeInsets.fromLTRB(16, 24, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Top Rated",
                      style: GoogleFonts.poppins(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.15,
                        color: Colors.white,
                      ),
                    ),
                    InkWell(
                      onTap: () {},
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Row(
                          children: [
                            Text(
                              "See More",
                              style: TextStyle(color: Colors.white),
                            ),
                            Icon(Icons.arrow_forward_ios, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              TopRatedWidget(),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
