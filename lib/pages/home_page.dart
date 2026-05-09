import 'package:flutter/material.dart';
import 'form_page.dart';
import 'api_page.dart';

class HomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.pink[50],

      appBar: AppBar(
        title: Text("Halaman Utama"),
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),

      body: Center(

        child: Padding(

          padding: EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Icon(
                Icons.favorite,
                color: Colors.pink,
                size: 90,
              ),

              SizedBox(height: 20),

              Text(

                "Selamat Datang 🌸",

                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink,
                ),

              ),

              SizedBox(height: 10),

              Text(

                "Aplikasi Praktikum Flutter",

                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[700],
                ),

              ),

              SizedBox(height: 50),

              SizedBox(

                width: double.infinity,

                child: ElevatedButton.icon(

                  style: ElevatedButton.styleFrom(

                    backgroundColor: Colors.pink,

                    padding: EdgeInsets.symmetric(
                      vertical: 18,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                  ),

                  onPressed: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(
                        builder: (_) => FormPage(),
                      ),

                    );

                  },

                  icon: Icon(Icons.edit),

                  label: Text(
                    "Ke Form",
                    style: TextStyle(fontSize: 18),
                  ),

                ),

              ),

              SizedBox(height: 20),

              SizedBox(

                width: double.infinity,

                child: OutlinedButton.icon(

                  style: OutlinedButton.styleFrom(

                    padding: EdgeInsets.symmetric(
                      vertical: 18,
                    ),

                    side: BorderSide(
                      color: Colors.pink,
                      width: 2,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                  ),

                  onPressed: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(
                        builder: (_) => ApiPage(),
                      ),

                    );

                  },

                  icon: Icon(
                    Icons.cloud,
                    color: Colors.pink,
                  ),

                  label: Text(

                    "Lihat API",

                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.pink,
                    ),

                  ),

                ),

              ),

            ],
          ),
        ),
      ),
    );
  }
}