import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../model/poli.dart';
import './poli_detail.dart';


class PoliUbah extends StatefulWidget {
  Poli poli;

  PoliUbah({super.key, required this.poli});

  @override
  State<PoliUbah> createState() => _PoliUbahState();
}

class _PoliUbahState extends State<PoliUbah> {

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final _namaPoliCtrl = TextEditingController();

    setState(() {
      _namaPoliCtrl.text = widget.poli.namaPoli;
    });

    return Scaffold(
      appBar: AppBar(title: Text("Ubah Poli"),),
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
                final response = await dio.put(
                  'https://68dc7ac17cd1948060aa6bfe.mockapi.io/poli' + widget.poli.id,
                  data: inputan
                ).then((Hasil){
                  print(Hasil);
                  print(Hasil.data["id"]);
                  print(Hasil.data["nama_poli"]);
                  String idPoli = Hasil.data["id"];
                  String nama = Hasil.data["nama_poli"];
                  Poli poliModel = Poli(id: idPoli, namaPoli: nama);

                  PoliDetail poliDetail = PoliDetail(poli: poliModel);
                  Navigator.pop(context);
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>poliDetail ));

                
                });
                }, 
                child: Text("Simpan Perubahan")
              )
            ],
          )
          ),
      ),
    );
  }
}