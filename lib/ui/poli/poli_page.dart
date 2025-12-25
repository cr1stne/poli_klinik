import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../model/poli.dart';
import '../../widget/sidebar.dart';
import './poli_tambah.dart';
import './poli_detail.dart';


class PoliPage extends StatefulWidget {
  const PoliPage({super.key});

  @override
  State<PoliPage> createState() => _PoliPageState();
}

class _PoliPageState extends State<PoliPage> {
  Stream<List<Poli>> getList() async* {
    final dio = Dio();
    final response = await dio.get('https://68dc7ac17cd1948060aa6bfe.mockapi.io/');
    final List data = response.data as List;
    List<Poli> result = data.map((json) => Poli.fromJson(json)).toList();
    yield result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Sidebar(),
      appBar: AppBar(
          title: Text("Data Poli"),
          actions: [
            GestureDetector(
              child: Icon(Icons.add),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>PoliTambah() ));
              },
            )
          ],
      ),
      body: StreamBuilder(
        stream: getList(),
        builder: (context, AsyncSnapshot snapshot){
          if(snapshot.hasError){
            return Text(snapshot.error.toString());
          }
          if (snapshot.connectionState != ConnectionState.done) { 
            return Center(child: CircularProgressIndicator()); 
          } 
          if (!snapshot.hasData && snapshot.connectionState == ConnectionState.done) { 
            return Text('Data Kosong'); 
          }

          return ListView.builder(
            itemCount: snapshot.data.length,
            itemBuilder: (context, index){
              return GestureDetector(
                onTap: () {
                  Poli dataPoli = Poli(id: snapshot.data[index].id, namaPoli: snapshot.data[index].namaPoli);
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PoliDetail(poli: dataPoli) ));
                },
                child: Card(
                  child: ListTile(title: Text(snapshot.data[index].namaPoli)),
                  
                ),
              );
            }
          );
        }
      ),
    ); 
  }
}
