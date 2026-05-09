import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {

  @override
  _FormPageState createState() => _FormPageState();

}

class _FormPageState extends State<FormPage> {

  final _formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();

  String hasil = "";

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.pink[50],

      appBar: AppBar(
        title: Text("🌸 Form Input"),
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding: EdgeInsets.all(20),

          child: Form(

            key: _formKey,

            child: Column(

              children: [

                SizedBox(height: 20),

                Icon(
                  Icons.person,
                  color: Colors.pink,
                  size: 90,
                ),

                SizedBox(height: 20),

                Text(
                  "Input Data Pengguna",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),

                SizedBox(height: 30),

                TextFormField(

                  controller: namaController,

                  decoration: InputDecoration(

                    labelText: "Masukkan Nama",

                    prefixIcon: Icon(
                      Icons.person,
                      color: Colors.pink,
                    ),

                    filled: true,
                    fillColor: Colors.white,

                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(15),
                    ),

                    enabledBorder: OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(15),

                      borderSide: BorderSide(
                        color: Colors.pink,
                      ),

                    ),

                  ),

                  validator: (value) {

                    if (value == null ||
                        value.isEmpty) {

                      return "Nama tidak boleh kosong";

                    }

                    return null;

                  },

                ),

                SizedBox(height: 25),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton.icon(

                    style: ElevatedButton.styleFrom(

                      backgroundColor: Colors.pink,

                      padding: EdgeInsets.symmetric(
                        vertical: 15,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(15),
                      ),

                    ),

                    onPressed: () {

                      if (_formKey.currentState!
                          .validate()) {

                        setState(() {

                          hasil =
                              namaController.text;

                        });

                      }

                    },

                    icon: Icon(Icons.send),

                    label: Text(
                      "Submit",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),

                  ),
                ),

                SizedBox(height: 25),

                GestureDetector(

                  onTap: () {

                    ScaffoldMessenger.of(context)
                        .showSnackBar(

                      SnackBar(

                        content: Text(
                          "Container ditekan 🌸",
                        ),

                      ),

                    );

                  },

                  child: Container(

                    width: double.infinity,

                    padding: EdgeInsets.all(20),

                    decoration: BoxDecoration(

                      color: Colors.pink[200],

                      borderRadius:
                          BorderRadius.circular(20),

                      boxShadow: [

                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),

                      ],

                    ),

                    child: Column(

                      children: [

                        Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 40,
                        ),

                        SizedBox(height: 10),

                        Text(

                          "Klik Saya 💖",

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight:
                                FontWeight.bold,
                          ),

                        ),

                      ],
                    ),
                  ),
                ),

                SizedBox(height: 30),

                if (hasil.isNotEmpty)

                  Container(

                    width: double.infinity,

                    padding: EdgeInsets.all(20),

                    decoration: BoxDecoration(

                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(20),

                    ),

                    child: Column(

                      children: [

                        Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 50,
                        ),

                        SizedBox(height: 10),

                        Text(

                          "Nama: $hasil",

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),

                        ),

                      ],
                    ),
                  ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}