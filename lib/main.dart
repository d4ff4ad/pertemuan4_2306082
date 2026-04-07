import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyApp(year: 2026, name: 'Teknik Informatika')));
}

class MyApp extends StatelessWidget {
  //Inisialisasi
  final int year;
  final String name;

  //Constructor
  MyApp({required this.year, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 43, 41, 43),
        title: Text('Pertemuan 5', style: TextStyle(color: Colors.white)),
      ),
      body: NumberScreen(),
    );
  }
}

class NumberScreen extends StatefulWidget {
  @override
  //Membuat State
  _NumberScreenState createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
  String name = 'Nasi Goreng Spesial';
  String description = 'Nasi goreng khas Nusantara dengan tambahan telur mata sapi, ayam suwir, dan kerupuk renyah.';
  String photo = 'https://assets.unileversolutions.com/recipes-v2/258052.jpg';
  int qty = 0;
  int price = 25000;
  int total = 25000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            elevation: 2,
            shadowColor: Colors.black26, // Bayangan lebih halus
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: Colors.white, // Menghilangkan efek ungu bawaan Material 3
            surfaceTintColor: Colors.transparent,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Sisi Kiri: Gambar Produk
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          photo,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 100,
                              height: 100,
                              color: Colors.grey[200],
                              child: Icon(Icons.broken_image, color: Colors.grey[400]),
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 16),
                      // Sisi Kanan: Detail Produk
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    name,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800, // Lebih tebal
                                      letterSpacing: -0.2, // Jarak huruf lebih rapat ala design modern
                                    ),
                                  ),
                                ),
                                Icon(Icons.favorite_border, color: Colors.grey[400], size: 22),
                              ],
                            ),
                            SizedBox(height: 6),
                            Text(
                              description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                                height: 1.4, // Spasi baris lebih enak dibaca
                              ),
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Icon(Icons.star_rounded, color: Colors.amber[600], size: 18),
                                SizedBox(width: 4),
                                Text(
                                  '4.8',
                                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                                ),
                                Text(
                                  ' (1.2k+)',
                                  style: TextStyle(color: Colors.grey[500], fontSize: 12),
                                ),
                                Spacer(),
                                Text(
                                  'Rp. $price',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.orange[800], // Menarik perhatian
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  
                  // Garis Pemisah (Divider) sangat bagus untuk memisahkan bagian pesan
                  Divider(height: 1, color: Colors.grey[200], thickness: 1),
                  SizedBox(height: 16),
                  
                  // Bagian Bawah: Total & Tombol Tambah/Kurang
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Pembayaran', 
                            style: TextStyle(
                              fontSize: 12, 
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Rp. $total',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.green[700],
                              fontWeight: FontWeight.w900, // Paling tebal untuk subtotal
                            ),
                          ),
                        ],
                      ),
                      
                      // Tombol Qty seperti "Pill" yg modern
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey[300]!),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04), // Drop shadow ringan
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            InkWell(
                              borderRadius: BorderRadius.horizontal(left: Radius.circular(30)),
                              onTap: () {
                                setState(() {
                                  if (qty > 0) {
                                    qty--;
                                    total = price * qty;
                                  }
                                });
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                child: Icon(
                                  Icons.remove, 
                                  color: qty > 0 ? Colors.green[700] : Colors.grey[400], 
                                  size: 20
                                ),
                              ),
                            ),
                            Container(
                              constraints: BoxConstraints(minWidth: 24),
                              alignment: Alignment.center,
                              child: Text(
                                qty.toString(),
                                style: TextStyle(
                                  fontSize: 15, 
                                  fontWeight: FontWeight.w700
                                ),
                              ),
                            ),
                            InkWell(
                              borderRadius: BorderRadius.horizontal(right: Radius.circular(30)),
                              onTap: () {
                                setState(() {
                                  qty++;
                                  total = price * qty;
                                });
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                child: Icon(
                                  Icons.add, 
                                  color: Colors.green[700], 
                                  size: 20
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
