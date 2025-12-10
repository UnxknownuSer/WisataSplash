import 'package:flutter/material.dart';
import 'package:wisatpong/model/wisata.dart';
import 'package:wisatpong/ui/wisata_form.dart';
import 'package:wisatpong/bloc/wisata_bloc.dart';

class WisataDetail extends StatefulWidget {
  Wisata? wisata;

  WisataDetail({Key? key, this.wisata}) : super(key: key);

  @override
  _WisataDetailState createState() => _WisataDetailState();
}

class _WisataDetailState extends State<WisataDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Wisata'),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              "Kode : ${widget.wisata!.kodeWisata}",
              style: const TextStyle(fontSize: 20.0),
            ),
            Text(
              "Nama : ${widget.wisata!.namaWisata}",
              style: const TextStyle(fontSize: 18.0),
            ),
            Text(
              "Lokasi : ${widget.wisata!.lokasi}",
              style: const TextStyle(fontSize: 18.0),
            ),
            Text(
              "deskripsi : ${widget.wisata!.deskripsi}",
              style: const TextStyle(fontSize: 18.0),
            ),
            Text(
              "Harga : Rp. ${widget.wisata!.hargaTiket.toString()}",
              style: const TextStyle(fontSize: 18.0),
            ),
            _tombolHapusEdit()
          ],
        ),
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        OutlinedButton(
          child: const Text("EDIT"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => WisataForm(
                  wisata: widget.wisata!,
                ),
              ),
            );
          },
        ),
        OutlinedButton(
          child: const Text("DELETE"),
          onPressed: () => confirmHapus(),
        ),
      ],
    );
  }

  void confirmHapus() {
    AlertDialog alertDialog = AlertDialog(
      content: const Text("Yakin ingin menghapus data ini?"),
      actions: [
        OutlinedButton(
          child: const Text("Ya"),
          onPressed: () async {
            bool success = await WisataBloc.deleteWisata(id: widget.wisata!.id);
            Navigator.pop(context);
            if (success) {
              Navigator.pop(context, true);
            } else {
              showDialog(
                context: context,
                builder: (context) => const AlertDialog(
                  content: Text("Gagal menghapus data."),
                ),
              );
            }
          },
        ),
        OutlinedButton(
          child: const Text("Batal"),
          onPressed: () => Navigator.pop(context),
        )
      ],
    );

    showDialog(
      context: context,
      builder: (context) => alertDialog,
    );
  }
}
