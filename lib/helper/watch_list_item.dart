import 'package:flutter/material.dart';
import 'package:movie_catalog_app/controller/watch_list_controller.dart';
import 'package:movie_catalog_app/helper/app_colors.dart';
import 'package:movie_catalog_app/models/movie_model.dart';
import 'package:provider/provider.dart';

class WatchListItem extends StatelessWidget {
  final MovieModel movieItem;
  const WatchListItem({super.key, required this.movieItem});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Consumer<WatchListController>(
      builder: (context, watchController, child) {
        final isBookmarked = watchController.movieItems.any(
          (element) => element.title == movieItem.title,
        );

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          title: Text(
            movieItem.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          subtitle: Text(
            "${movieItem.releaseDate.year} , ${movieItem.rating.toString()}",
            style: TextStyle(color: AppColors.secondry),
          ),
          leading: Container(
            height: screenHeight * .1,
            width: screenWidth * .15,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              image: DecorationImage(
                image: AssetImage(movieItem.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          trailing: IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_outline_sharp,
              color: isBookmarked ? Colors.yellow : AppColors.primary,
            ),
            onPressed: () {
              watchController.removeMovieFromList(movieItem);
            },
          ),
        );
      },
    );
  }
}
