import 'package:chat_bot/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBar extends StatelessWidget  {
  const CustomAppBar({super.key});



  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      backgroundColor: Colors.white,
      titleSpacing: 0,
      title:  Padding(
        padding: const EdgeInsets.only(top: 30,left: 29,right: 29,bottom: 12),
        child: Row(

          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),

            ),
            SvgPicture.asset('assets/image/chatbot_logo.svg',
            height: 42,
              width: 24,
            ),
            SizedBox(width: 12,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('ChatGPT',style: TextStyle(color: Color(0xff3369FF),
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),),
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: Color(0xff3ABF38),
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Online',
                      style: TextStyle(
                        color: Color(0xff3ABF38),
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Spacer(),
            GestureDetector(
              child: SvgPicture.asset(
                Assets.imageVolumeHigh,
                width: 24,
                height: 24,
              ),
            ),
            SizedBox(width: 18,),
            GestureDetector(
              child: SvgPicture.asset(
                "assets/image/export.svg",
                width: 24,
                height: 24,
              ),
            ),
          ],
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(
            color: Color(0xffECECEC),
            height: 1),
      ),
    );
  }
}