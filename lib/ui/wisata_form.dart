import 'package:flutter/material.dart';
import 'package:wisatpong/model/wisata.dart';
import 'package:wisatpong/ui/wisata_page.dart';

import '../bloc/wisata_bloc.dart';
import '../widget/warning_dialog.dart';

class WisataForm extends StatefulWidget {
  Wisata? wisata;

  WisataForm({Key? key, this.wisata}) : super(key: key);

  @override
  _WisataFormState createState() => _WisataFormState();
}

class _WisataFormState extends State<WisataForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String judul = "Tambah Wisata";
  String tombolSubmit = "Simpan";

  final _kodeWisataTextboxController = TextEditingController();
  final _namaWisataTextboxController = TextEditingController();
  final _hargaWisataTextboxController = TextEditingController();
  final _lokasiWisataTextboxController = TextEditingController();
  final _deskripsiWisataTextboxController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isUpdate();
  }

  isUpdate() {
    if (widget.wisata != null) {
      setState(() {
        judul = "Ubah Wisata";
        tombolSubmit = "Ubah";
        _kodeWisataTextboxController.text = widget.wisata!.kodeWisata!;
        _namaWisataTextboxController.text = widget.wisata!.namaWisata!;
        _lokasiWisataTextboxController.text = widget.wisata!.lokasi!;
        _deskripsiWisataTextboxController.text = widget.wisata!.deskripsi!;
        _hargaWisataTextboxController.text =
            widget.wisata!.hargaTiket.toString();
      });
    } else {
      judul = "Tambah Wisata";
      tombolSubmit = "Simpan";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _kodeWisataTextField(),
                _namaWisataTextField(),
                _hargaWisataTextField(),
                _lokasiWisataTextField(),
                _deskripsiWisataTextField(),
                _buttonSubmit()
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _kodeWisataTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Kode Wisata"),
      keyboardType: TextInputType.text,
      controller: _kodeWisataTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Kode Wisata harus diisi";
        }
        return null;
      },
    );
  }

  Widget _namaWisataTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Nama Wisata"),
      keyboardType: TextInputType.text,
      controller: _namaWisataTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Nama Wisata harus diisi";
        }
        return null;
      },
    );
  }

  Widget _lokasiWisataTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Lokasi Wisata"),
      keyboardType: TextInputType.text,
      controller: _lokasiWisataTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Lokasi Wisata harus diisi";
        }
        return null;
      },
    );
  }

  Widget _deskripsiWisataTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Deskripsi"),
      keyboardType: TextInputType.text,
      controller: _deskripsiWisataTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Deskripsi Wisata harus diisi";
        }
        return null;
      },
    );
  }

  Widget _hargaWisataTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Harga"),
      keyboardType: TextInputType.number,
      controller: _hargaWisataTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Harga harus diisi";
        }
        return null;
      },
    );
  }

  Widget _buttonSubmit() {
    return OutlinedButton(
      child: Text(tombolSubmit),
      onPressed: () {
        var validate = _formKey.currentState!.validate();
        if (validate) {
          if (!_isLoading) {
            if (widget.wisata != null) {
              ubah();
            } else {
              simpan();
            }
          }
        }
      },
    );
  }

  simpan() {
    setState(() {
      _isLoading = true;
    });

    Wisata createWisata = Wisata(id: null);
    createWisata.kodeWisata = _kodeWisataTextboxController.text;
    createWisata.namaWisata = _namaWisataTextboxController.text;
    createWisata.lokasi = _lokasiWisataTextboxController.text;
    createWisata.deskripsi = _deskripsiWisataTextboxController.text;
    createWisata.hargaTiket = int.parse(_hargaWisataTextboxController.text);

    print('Submitting wisata: ${createWisata.kodeWisata}, ${createWisata.namaWisata}, ${createWisata.hargaTiket}');

    WisataBloc.addWisata(wisata: createWisata).then((value) {
      print('addWisata returned: $value');
      setState(() {
        _isLoading = false;
      });
      if (value == true || value == 'success' || value == 1) {
        Navigator.of(context).pop(true);
      } else {
        showDialog(
            context: context,
            builder: (BuildContext context) => const WarningDialog(
                  description: "Simpan gagal, silahkan coba lagi",
                ));
      }
    }, onError: (error) {
      setState(() {
        _isLoading = false;
      });
      showDialog(
          context: context,
          builder: (BuildContext context) => const WarningDialog(
                description: "Simpan gagal, silahkan coba lagi",
              ));
    });
  }

  ubah() {
    setState(() {
      _isLoading = true;
    });

    Wisata updateWisata = Wisata(id: null);
    updateWisata.id = widget.wisata!.id;
    updateWisata.kodeWisata = _kodeWisataTextboxController.text;
    updateWisata.namaWisata = _namaWisataTextboxController.text;
    updateWisata.lokasi = _lokasiWisataTextboxController.text;
    updateWisata.deskripsi = _deskripsiWisataTextboxController.text;
    updateWisata.hargaTiket = int.parse(_hargaWisataTextboxController.text);

    WisataBloc.updateWisata(wisata: updateWisata).then((value) {
      Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => const WisataPage()));
    }, onError: (error) {
      showDialog(
          context: context,
          builder: (BuildContext context) => const WarningDialog(
                description: "Permintaan ubah data gagal, silahkan coba lagi",
              ));
    });

    setState(() {
      _isLoading = false;
    });
  }
}
