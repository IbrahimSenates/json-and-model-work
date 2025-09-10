import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:template/models/urunler_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UrunlerModel? _veriler;
  List<Urun> _urunler = [];

  void _loadData() async {
    //assets içerisinden okuma yapacaksak rootBundle
    final dataString = await rootBundle.loadString('assets/files/data.json');
    final dataJson = jsonDecode(dataString); //stringi jsona çevirdik
    //print(dataString);
    //print(dataJson['urunler']);

    _veriler = UrunlerModel.fromJson(dataJson);
    _urunler = _veriler!.urunler;

    setState(() {});
  }

  void _filterData(int id) {
    _urunler = _veriler!.urunler
        .where((verilerEleman) => verilerEleman.kategori == id)
        .toList();
    setState(() {});
  }

  void _resetFilter() {
    _urunler = _veriler!.urunler;
    setState(() {});
  }

  //uygulama başlayacağı zaman hangi metodlar çalışsın
  @override
  void initState() {
    _loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: _veriler == null
              ? Text('Loading')
              : Column(
                  children: [
                    Container(
                      margin: EdgeInsets.all(10),
                      child: ElevatedButton(
                        onPressed: () {
                          _resetFilter();
                        },
                        child: Text('Tüm Ürünleri Gör'),
                      ),
                    ),
                    _kategorilerView(),
                    _urunlerView(),
                  ],
                ),
        ),
      ),
    );
  }

  ListView _urunlerView() {
    return ListView.builder(
      shrinkWrap: true, //kendini kısıtla
      itemCount: _urunler.length,
      itemBuilder: (context, index) {
        final Urun urun = _urunler[index];

        return ListTile(
          leading: Image.network(
            urun.resim,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
          title: Text(urun.isim),
        );
      },
    );
  }

  Row _kategorilerView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _veriler!.kategoriler.length,
        (index) => GestureDetector(
          onTap: () {
            _filterData(_veriler!.kategoriler[index].id);
          },
          child: Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(_veriler!.kategoriler[index].isim),
          ),
        ),
      ),
    );
  }
}
