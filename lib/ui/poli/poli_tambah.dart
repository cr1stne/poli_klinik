import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../model/poli.dart';
import './poli_detail.dart';

class PoliTambah extends StatelessWidget {
  const PoliTambah({super.key});

  @override
  Widget build(BuildContext context) {
    final _formkey = GlobalKey<FormState>();
    final _namaPoliCtrl = TextEditingController();

  return Scaffold(
    appBar: AppBar(title: Text("Tambah Poli"),),
    body: SingleChildScrollView(
      child: Form(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(label: Text("Nama Poli")),
              controller: _namaPoliCtrl,
            ),
            ElevatedButton(
              onPressed: () async {
                final dio = Dio();
                Map<String, dynamic> inputan = {"nama_poli": _namaPoliCtrl.text};
                final response = await dio.post(
                  'https://68dc7ac17cd1948060aa6bfe.mockapi.io/',
                  data: inputan
                ).then((Hasil){
                  print(Hasil);
                  print(Hasil.data["id"]);
                  print(Hasil.data["nama_poli"]);
                  String idPoli = Hasil.data["id"];
                  String nama = Hasil.data["nama_poli"];
                  Poli poliModel = Poli(id: idPoli, namaPoli: nama);

                  PoliDetail poliDetail = PoliDetail(poli: poliModel);
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>poliDetail ));

                

                });
              }, 
              child: Text("Simpan")
              )
          ],
        )
        ),
      ),
    );
  }
}