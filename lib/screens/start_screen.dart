import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Write it',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),  const Text(
                        'Save it',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ), const Text(
                        'Share it',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ), const Text(
                        'Live it',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: const Text(
                          'Quotes. Thoughts. Ideas.\n Wisdom. Moments.\n Memories. Future.',
                          style: TextStyle(
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Image.asset(
                    'assets/images/book.png',
                    height: 700,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
           GestureDetector(
             onTap: (){
           Navigator.pushNamed(context, '/qoutt_home');
             },
             child: Container(
               height: 60,
               width: 230,
               decoration: BoxDecoration(
                 color: Colors.black87,
                 borderRadius: BorderRadius.all(Radius.circular(20))
               ),
               child: Center(
                 child: Text('Start now',style: TextStyle(
                   color: Colors.yellow,
                   fontSize: 24,
                   fontWeight: FontWeight.bold,


                 ),),
               ),
             ),
           )
          ],
        ),
      ),

    );
  }
}
