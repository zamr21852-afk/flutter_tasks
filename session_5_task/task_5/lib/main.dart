import 'package:flutter/material.dart';

void main()
{
  runApp
  (
    const MaterialApp
    (
      debugShowCheckedModeBanner: false,
      home: ProfileScreen(),
    ), 
  );
}

class ProfileScreen extends StatelessWidget 
{
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) 
  {
    final screenHeight = MediaQuery.of(context).size.height;
    final headerHeight = screenHeight * 0.25;
    const double avatarRadius = 50;

    return Scaffold
    (
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: headerHeight,
                width: double.infinity,
                color: Colors.blue,
              ),
              Positioned(
              bottom: -avatarRadius,
              child: CircleAvatar(
                radius: avatarRadius,
                child: ClipOval(
                  child: Image.network(
                    'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=500',
                      width: avatarRadius * 2,
                      height: avatarRadius * 2,
                      fit: BoxFit.cover,
                      loadingBuilder: (context,child,loadingProgress)
                      {
                        if(loadingProgress == null)
                          return child;
                        return const CircularProgressIndicator();
                      },
                      errorBuilder: (context,error,stackTrace)
                      {
                        return const Text('Error');
                      },
                  ),
                ),
              ), 
              )
            ],
          ),
          const SizedBox(height: avatarRadius + 16),
          const Text(
          'Amr zaki',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          ),  
        ],
      ),
    ); 
  }
}