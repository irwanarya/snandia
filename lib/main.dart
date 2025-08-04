import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Beranda(),
    debugShowCheckedModeBanner: false,
  ));
}

List<String> imageUrl = [
  'https://www.astronauts.id/blog/wp-content/uploads/2024/02/Resep-Balado-Telur-Khas-Minang-Cocok-Dijadikan-Menu-Harian.jpg',
  'https://upload.wikimedia.org/wikipedia/commons/2/24/Ayam_geprek.png',
  'https://cdn0-production-images-kly.akamaized.net/vIx_lxR1UfFl79d67T7pjvy1tXw=/800x450/smart/filters:quality(75):strip_icc():format(webp)/kly-media-production/medias/1253731/original/213c98558a7233f0f923c91df2b986f9beef-curry-recipe-stew-beef-in-coconut-curry.jpg',
  'https://www.masakapahariini.com/wp-content/uploads/2023/03/shutterstock_2102970676.jpg',
  'https://asset.kompas.com/crops/0TAYtSARLhrA8bCNnfQyXeXj2N0=/100x67:900x600/1200x800/data/photo/2021/01/01/5fee5925f248d.jpg',
  'https://okuekspres.bacakoran.co/upload/b9a47ba13cce66616b25034be006519d.jpg',
  'https://cdn.yummy.co.id/content-images/images/20240417/c663b713f0a4bb06a70e53d1c1ccb47c.png',
  'https://asset.kompas.com/crops/hCzQp_lseY7WlTf--9jjpbLPCoM=/83x67:940x638/1200x800/data/photo/2022/10/17/634d11c2c0a21.jpg'
];

List<String> nameMenu = [
  'Terlur Balado',
  'Nasi Ayam Geprek',
  'Rendang Daging',
  'Sayur Asem',
  'Capcai Saus Teriaki',
  'Udang Saus Padang',
  'Cappucino Cincau',
  'Chocolate Milkshake'
];

List<String> priceList = [
  '6.000',
  '12.000',
  '12.000',
  '10.000',
  '12.000',
  '18.000',
  '13.000',
  '15.000'
];

class MainPage extends StatelessWidget {
  final String title;
  final Widget body;
  const MainPage({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SNANDIA',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 205, 39, 27),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      drawer: Theme(
        data: Theme.of(context).copyWith(
          drawerTheme: DrawerThemeData(
              backgroundColor: Color.fromARGB(255, 205, 39, 27),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero)),
        ),
        child: Drawer(
          child: ListView(
            children: [
              ListTile(
                leading: Icon(
                  Icons.home,
                  color: Colors.white,
                ),
                title: Text(
                  'Beranda',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Beranda()));
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.person,
                  color: Colors.white,
                ),
                title: Text(
                  'Profil',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Profil()));
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.image,
                  color: Colors.white,
                ),
                title: Text(
                  'Galeri',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (context) => Galeri()));
                },
              )
            ],
          ),
        ),
      ),
      body: body,
    );
  }
}

class Beranda extends StatefulWidget {
  const Beranda({super.key});

  @override
  State<Beranda> createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  @override
  Widget build(BuildContext context) {
    return MainPage(
        title: 'Beranda',
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                child: Image.network(
                    'https://blog.sribu.com/wp-content/uploads/2023/09/sliderweb2-6e0e84613e-8f7dd8a076-1.jpg'),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      child: Column(
                        children: [
                          Icon(Icons.food_bank_outlined),
                          Text('Makanan')
                        ],
                      ),
                    ),
                    Container(
                      child: Column(
                        children: [
                          Icon(Icons.local_drink_outlined),
                          Text('Minuman')
                        ],
                      ),
                    ),
                    Container(
                      child: Column(
                        children: [Icon(Icons.cookie_outlined), Text('Disert')],
                      ),
                    ),
                    Container(
                      child: Column(
                        children: [Icon(Icons.coffee_outlined), Text('Kopi')],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: List.generate(imageUrl.length, (index) {
                    return Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(8)),
                            child: Image.network(
                              imageUrl[index],
                              fit: BoxFit.cover,
                              height: 120,
                              width: double.infinity,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  nameMenu[index],
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: const Color.fromARGB(
                                          255, 45, 45, 45)),
                                ),
                                Text(
                                  priceList[index],
                                  style: TextStyle(
                                      color: Color.fromARGB(255, 254, 98, 26)),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    );
                  }),
                ),
              )
            ],
          ),
        ));
  }
}

class Galeri extends StatelessWidget {
  const Galeri({super.key});

  @override
  Widget build(BuildContext context) {
    return MainPage(title: 'Galeri', body: Text('Halaman Galeri'));
  }
}

class Profil extends StatelessWidget {
  const Profil({super.key});

  @override
  Widget build(BuildContext context) {
    return MainPage(
        title: 'Profil',
        body: Center(
          child: Text('Halaman Profil'),
        ));
  }
}
