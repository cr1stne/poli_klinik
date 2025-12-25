import 'package:flutter/material.dart';
import '../../model/poli.dart';
import 'package:dio/dio.dart';
import './poli_page.dart';
import './poli_ubah.dart';


class PoliDetail extends StatelessWidget {
  Poli poli;

  PoliDetail({super.key, required this.poli});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Poli"),),
      body: Column(
        children: [
          Text("Nama Poli : ${poli.namaPoli}"),
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
               ElevatedButton(onPressed: () async {
                final dio = new Dio();
                await dio.delete("https://68dc7ac17cd1948060aa6bfe.mockapi.io/${poli.id}");
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>PoliPage() ));
               }, child: Text("Hapus")),
               ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PoliUbah(poli: poli) ));
                }, 
                child: Text("Ubah")),
            ],
          )
        ],
      ),
    );
  }
}