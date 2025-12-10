import 'package:flutter/material.dart';
import 'package:wisatpong/model/wisata.dart';
import 'package:wisatpong/ui/login_page.dart';
import 'package:wisatpong/ui/wisata_detail.dart';
import 'package:wisatpong/ui/wisata_form.dart';

import 'package:wisatpong/bloc/logout_bloc.dart';
import 'package:wisatpong/bloc/wisata_bloc.dart';

class WisataPage extends StatefulWidget {
  const WisataPage({Key? key}) : super(key: key);

  @override
  _WisataPageState createState() => _WisataPageState();
}

class _WisataPageState extends State<WisataPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('List Wisata'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: GestureDetector(
                child: const Icon(Icons.add, size: 26.0),
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WisataForm()),
                  );
                  if (result == true) {
                    (context as Element).markNeedsBuild();
                  }
                },
              ),
            )
          ],
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              ListTile(
                title: const Text('Logout'),
                trailing: const Icon(Icons.logout),
                onTap: () async {
                  await LogoutBloc.logout().then((value) => {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginPage()))
                      });
                },
              )
            ],
          ),
        ),
        body: FutureBuilder<List>(
            future: WisataBloc.getWisata(),
            builder: (context, snapshot) {
              if (snapshot.hasError) print(snapshot.error);
              return snapshot.hasData
                  ? ListWisata(
                      list: snapshot.data,
                    )
                  : const Center(
                      child: CircularProgressIndicator(),
                    );
            }));
  }
}

class ListWisata extends StatelessWidget {
  final List? list;
  const ListWisata({Key? key, this.list}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: list == null ? 0 : list!.length,
        itemBuilder: (context, i) {
          return ItemWisata(
            wisata: list![i],
          );
        });
  }
}

class ItemWisata extends StatelessWidget {
  final Wisata wisata;

  const ItemWisata({Key? key, required this.wisata}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WisataDetail(
              wisata: wisata,
            ),
          ),
        );
      },
      child: Card(
        child: ListTile(
          title: Text(wisata.namaWisata!),
          subtitle: Text(wisata.hargaTiket.toString()),
        ),
      ),
    );
  }
}
