import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class TVerticalIMAGEtext extends StatelessWidget {
  const TVerticalIMAGEtext({
    super.key,
    this.backgroundcolor,
    required this.image,
    this.textcolor = Colors.white,
    required this.title,
    required this.onTap,
    this.isnetworkImage = true,
  });
  final String image;
  final String title;
  final Color textcolor;
  final Color? backgroundcolor;
  final void Function()? onTap;
  final bool isnetworkImage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(right: TSizes.spaceBottomItems),
        child: Column(
          children: [
            //circular iconnnnnnnnnnnnnnnnnnnnnnn
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: backgroundcolor,
                borderRadius: BorderRadius.circular(100),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child:
                    isnetworkImage
                        ? Image.network(
                          image,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.broken_image, size: 30);
                          },
                        )
                        : Image.asset(image, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 2),
            // productssssssss namesssssssssssssssssssssssssssssssssss//////////////
            SizedBox(
              width: 70,
              child: Center(
                child: Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall!.apply(color: textcolor),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
