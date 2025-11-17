import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/api_colors.dart';
import 'package:hungry1/features/auth/widgets/custom_user_text.dart';

import '../../../shared/custom_text.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _address = TextEditingController();
  @override
  void initState() {
    _name.text = "tutanji";
    _email.text = "m.tutanji@gmail.com";
    _address.text = "Amman-Jordan";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
            )),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              Icons.settings,
              color: Colors.white,
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
        child: Column(
          children: [
            Center(
              child: Container(
                height: 120,
                width: 120,
                child: Image.network(
                    "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAJ0AAACUCAMAAAC+99ssAAAAYFBMVEXZ3OFwd3/c3+Rxd31ydn/f4udvdHhweH3Z3eByd3vS1dpweHvIy9BtdHtsdHfi5em8wMShpamEipFobXF+g4d4fYGzuLyRlpqZnaHBxsqlq65ob3hlb3GKj5R/h4mprbO2+uY9AAAEn0lEQVR4nO2c7ZKrKBBAtREcEYgfQTRR8/5vuWhmdrJ3YyIqkNrlVM1U5d8psJu26SSKAoFAIBAIBAKBQCAQCAQCgcB/H8Ca+z/fKn8CESvKKu77GlVlwaJPEgRolLxeeTzBr1epigj7lvoGokYSEj+ASC0b+hHrh1klEEL/sNPwqvO/fF9wiXn8DJ7dwPPyAVV9+lQuRlmt/O4ufA18QW7aX159edQDKsmS20RGpM/VG0j2yg5lZPDmhtXzeHiEKE+Ri5ulgHjc3LrxsrfA3qrN5MyHHgzXVXZi8GCHi3rl2tWF+0ePnl+G6y8oH6lrOWheJ5NHO+E8MPQhgd6b3fW466QHTKx0m+gdhy0u3yfiB7vSbVxg+T4R/5JJp3bA8tzELnO6tbgRJmuHiNOohZKsjdgZXjoNC2Vop1zK6cLOzK6iX+7k6PjRdmczu/j8wXZJEuy22sXazp1cRCvjqHBoZ5xR3NZQZtk4F06zseFJlovWaRVwMaoCEn5zWUJBYWhXOK1RqFF9lyRuS3ez2jh3WxtHuDV460lF69YO1nYCZnqnj52GyvVy3Ok5NtOu6/HMdq3DEmAGWLa2U+H4jeyuN7xsGT/YEeW+RQZsZVyg2kd7EZciX3PYcsdtim/ouCbneQjYGX2cvW/15NzXjQUuFq7IHlZOeGjLfgNd/LrHyOPO410P7s51tuCn81w9+r0FhaglC7uLCGm93yDjTnGepin6QYvpj6kgqvuA+QWIujLve5H/EPO07/Oy+5DRBTgBu6nhLKV2k/JcqRuLTp/hNgMAEWWdhjEawQds6b+AO741Av87viZ8SyzyqXYAGJ/uYPxJcTulOsqaS6uqiaG9NIzqpAf+VxEDLS5qFH3f8ySJ9R8ndd2LUV0KCn4rFKDNINFcBaR/N1Z0IaA/cV35DQ31tsmYNkr0iV6x5yQJqYlqqI8FxFE5Cl2YvLLLskyIsXQ+xwis7MW6620kRMlc+uHoIut8ZQcP5XktL86KPYBCTrXm2v7iVJEKWbhJ05gaXs7OC5gJ5SI8oDiTte2nR7tMnK33GCEqrxwZL53WmwaRS7tPH0SKLGaQ94ZC2dQDmosXCe4dqQ4Oe2+4mEmTCZ5nkLOtZh4wsrLduUxGiB096LJ4Qzj8CZI29PQzd4Db1F6x8OwBlUYXd8tYGZEe9gbEL+Lom26s+sPk4rw+dkQaN8TkxvMNKeJHzpQBy82P1pccOSIN44aD/yViPMwON/UhyeSR61GTAtOF3eF2MTpob6E1rzbfQ44ZAoHO5Bp7NXl/yFXG6qtOQ7tDvjsAzfZy8yVJckQlP1iz23+gQcet2YndTx4eTMbtzSDDaefS0YPqpmdkZGcphS/CQq77gd92bq3hkKKhXbXLzc4h9gtie5or+LZ+YmcL9WVPLXA6H1evPyMdd0WtlSP2wa7f0bqA7sC3iWegekdCxqVtO7Jj0AeUvYPi227HIDIdD3wTe263fQ4JmLRst6erAp3VVHxnc5G3/puU27lufu+G29X62l03FwJQ2j3HZrvN3zSDdvmnCo6Cb35x1OnOdszGfPPIKgwO7Da/N/q3+wslWEXYmHKsaQAAAABJRU5ErkJggg=="),
                decoration: BoxDecoration(
                    border: Border.all(width: 5, color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade500),
              ),
            ),
            Gap(20),
            CustomUserText(Text: "Name", controller: _name),
            Gap(20),
            CustomUserText(Text: "Email", controller: _email),
            Gap(20),
            CustomUserText(Text: "Address", controller: _address),
            Gap(20),
            Divider(),
            ListTile(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 16),
              tileColor: Colors.white,
              leading: Image.asset("assets/icons/visa1.png", width: 50),
              title: CustomText(
                text: "Debit card",
                color: Colors.black,
              ),
              subtitle: CustomText(
                text: "3566 **** **** 0505",
                color: Colors.black,
              ),
              trailing: CustomText(text: "Defualt",color: Colors.black,)
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade800,
              blurRadius: 3,

            ),
          ]
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              Container(
                padding: EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    CustomText(text: "Edit",color: Colors.white,),
                    Gap(5),
                    Icon(Icons.mode_edit_outlined,color: Colors.white,)
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary ),
                ),
                child: Row(
                  children: [
                    CustomText(text: "Logout",color: AppColors.primary,),
                    Gap(5),
                    Icon(Icons.logout,color: AppColors.primary,)
                  ],
                )
              ),




            ],
          ),
        ),
      ),
    );
  }
}
