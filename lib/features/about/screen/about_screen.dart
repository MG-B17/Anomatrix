import 'package:anomatrix/core/utils/color/color_manager.dart';

import 'package:anomatrix/features/about/widget/info_list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: ColorManager.secondaryColor.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(17.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '  About Sentinel AI',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Sentinel AI is an advanced security system leveraging AI to provide real-time monitoring, intelligent alerts, and comprehensive surveillance for your home or business. Our mission is to provide peace of mind through cutting-edge technology.',
                      style: TextStyle(
                        color: ColorManager.textColor,
                        fontWeight: FontWeight.bold,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: Text(
                        '© 2025 Sentinel AI. All rights reserved\nVersion 2.1.0',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),

                  ],
                ),

              ),
              SizedBox(height: 20,),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: ColorManager.secondaryColor.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(17.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ' Frequently Asked Questions',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 24),
                    InfoList(
                      icon: Icons.camera_alt_outlined,
                      title: 'How do I set up a new camera?',
                      subtitle:
                      'Step-by-step guide to adding devices and configuring initial settings',
                    ),
                    InfoList(
                      icon: Icons.sensors,
                      title: 'What is motion detection and how does it work?',
                      subtitle:
                      'Learn about AI-powered activity alerts and how to customize them',
                    ),
                    SizedBox(height: 10,),
                    InfoList(
                      icon: Icons.cloud_download_outlined,
                      title:
                      'Can I view recordings offline or access cloud storage?',
                      subtitle:
                      'Details on local backup, cloud backup, and offline access capabilities',
                    ),


                  ],
                ),

              ),
              SizedBox(height: 20,),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: ColorManager.secondaryColor.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(17.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Support & Contact',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10,),
                    InfoList(
                      icon: Icons.email_outlined,
                      title: 'Email Support',
                      subtitle:
                      'Reach out to our dedicated support team for technical assistance or inquiries',
                      ShowArrow: true,
                    ),
                    InfoList(
                      icon: Icons.call_outlined,
                      title: 'Call Us',
                      subtitle:
                      'Speak directly with a customer service representative during business hours',
                      ShowArrow: true,
                    ),
                    InfoList(
                      icon: Icons.shield_outlined,
                      title: 'Privacy Policy',
                      subtitle:
                      'Understand how we collect, use, and protect your personal data',
                      ShowArrow: true,
                    ),



                  ],
                ),

              ),

            ],
          ),
        ),
      ),
    );
  }
}
