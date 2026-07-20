//deklarasi variabel
//defaultnya variabel harus di-inisialisasi nilainya
import 'package:flutter/material.dart';

String nama = "inixindo";
int usia= 35;

//nullable variabel, default nilai null
String? admin;
var nomorTelepon;

//late menginisialisasi variabel
late int rating;

main(){
  print(nama);
  print(usia);
  print(admin);
  nomorTelepon=0812345678;
  print(nomorTelepon.runtimeType);
  nomorTelepon=0812345678;
  print(nomorTelepon.runtimeType);
  print(nomorTelepon);

  rating=5;
  print(rating);

  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("INIXINDO")),
        body: Text("Selamat Datang"),
      ),
    ),
  );

  RuangKelas epic = new RuangKelas("Epic");
  print(epic.jumlahMeja);
  print(epic.jumlahTv);
  print(epic.namaRuangan);

  RuangKelas novela = new RuangKelas("Novela",jumlahMeja: 4);
  print(novela.jumlahMeja);
  print(novela.jumlahTv);
  print(novela.namaRuangan);

}

class RuangKelas{
  int? jumlahMeja;
  int? jumlahTv;
  String? namaRuangan;

  //constructor
  RuangKelas(this.namaRuangan,{this.jumlahMeja=3,this.jumlahTv=1});
}