import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiPage extends StatelessWidget {

  Future<List<dynamic>> fetchData() async {

    final response = await http.get(
      Uri.parse(
        'https://69ff0cbf8c70b15fa3cb0402.mockapi.io/posts',
      ),
    );

    if (response.statusCode == 200) {

      return jsonDecode(response.body);

    } else {

      throw Exception(
        'Error Status: ${response.statusCode}',
      );

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Data API"),
        backgroundColor: Colors.pink,
      ),

      body: FutureBuilder<List<dynamic>>(

        future: fetchData(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return Center(
              child: CircularProgressIndicator(
                color: Colors.pink,
              ),
            );

          }

          else if (snapshot.hasError) {

            return Center(
              child: Text(
                snapshot.error.toString(),
                style: TextStyle(fontSize: 16),
              ),
            );

          }

          else {

            final data = snapshot.data!;

            return ListView.builder(

              itemCount: data.length,

              itemBuilder: (context, index) {

                return Card(

                  color: Colors.pink[50],

                  margin: EdgeInsets.all(10),

                  child: ListTile(

                    leading: Icon(
                      Icons.favorite,
                      color: Colors.pink,
                    ),

                    title: Text(
                      data[index]['title'].toString(),
                    ),

                    subtitle: Text(
                      data[index]['body'].toString(),
                    ),

                  ),
                );

              },
            );

          }

        },
      ),
    );
  }
}