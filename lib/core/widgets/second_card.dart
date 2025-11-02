import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

class SecondCard extends StatelessWidget {
   SecondCard({super.key,required this.category,required this.message});
  String category ;
    Function message;
  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.only(top: 26,left: 17,right: 20,bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        /// @todo Change color if under => green , ...
        color:AppColors.greenColor,
      ),
      child: Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(category,style: AppTextStyle.bold22White,),
          Text(message(),style: AppTextStyle.regular16White.copyWith(fontSize: 15),),
          Text("Lorem ipsum dolor sit amet consectetur. Sagittis interdum dui enim imperdiet sapien cursus velit pharetra. Viverra justo tempor dictum odio. Nisl non dui integer orci nulla eget laoreet tellus. Orci nunc a orci convallis ac orci. Urna auctor at elementum sit ante maecenas ullamcorper rhoncus dictum. Morbi venenatis lectus ultrices euismod. Laoreet purus risus amet enim sagittis ut. Consectetur libero orci urnager dignissi est.",
            style: AppTextStyle.regular16White.copyWith(fontSize: 15),
          )
        ],
      ),
    );
  }
}
