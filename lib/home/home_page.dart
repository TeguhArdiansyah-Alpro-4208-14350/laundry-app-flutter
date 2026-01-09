import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'history_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String layanan = "Cuci Kering";
  double berat = 0;
  int harga = 5000;

  @override
  Widget build(BuildContext context) {
    int total = (berat * harga).toInt();
    final user = Supabase.instance.client.auth.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text("Laundry Ku"),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: "Riwayat",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HistoryPage()),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Pesan Laundry",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  /// DROPDOWN
                  const Text("Jenis Layanan"),
                  const SizedBox(height: 6),
                  DropdownButtonFormField(
                    value: layanan,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: "Cuci Kering",
                        child: Text("Cuci Kering (5000/kg)"),
                      ),
                      DropdownMenuItem(
                        value: "Cuci Setrika",
                        child: Text("Cuci Setrika (7000/kg)"),
                      ),
                      DropdownMenuItem(
                        value: "Setrika Saja",
                        child: Text("Setrika Saja (4000/kg)"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        layanan = value!;
                        harga = layanan == "Cuci Setrika"
                            ? 7000
                            : layanan == "Setrika Saja"
                                ? 4000
                                : 5000;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  /// INPUT BERAT
                  const Text("Berat Laundry (Kg)"),
                  const SizedBox(height: 6),
                  TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Contoh: 5",
                      prefixIcon: const Icon(Icons.scale),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (v) =>
                        setState(() => berat = double.tryParse(v) ?? 0),
                  ),

                  const SizedBox(height: 24),

                  /// TOTAL
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total Bayar",
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          "Rp $total",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, 
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Pesan Laundry",
                        style: TextStyle(fontSize: 16, color: Colors.black,),
                        
                      ),
                      onPressed: () async {
                        await Supabase.instance.client
                            .from('orders')
                            .insert({
                          'user_id': user!.id,
                          'layanan': layanan,
                          'berat': berat,
                          'total': total,
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Pesanan berhasil disimpan"),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
