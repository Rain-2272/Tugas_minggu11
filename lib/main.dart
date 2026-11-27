import 'package:flutter/material.dart';

void main() {
  runApp(const CBeautyApp());
}

enum PageState { loading, success, empty, error }

class Product {
  final String name;
  final String category;
  final String price;
  final IconData icon;
  final Color color;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
    required this.color,
  });
}

class CBeautyApp extends StatelessWidget {
  const CBeautyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'C Beauty',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F8FC),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B87)),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PageState pageState = PageState.loading;
  bool isLoading = false;

  final List<Product> products = const [
    Product(
      name: 'Glow Lip Tint',
      category: 'Make Up',
      price: 'Rp35.000',
      icon: Icons.brush_rounded,
      color: Color(0xFFFFE2E9),
    ),
    Product(
      name: 'Daily Sunscreen',
      category: 'Skin Protection',
      price: 'Rp45.000',
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFFFFF0D6),
    ),
    Product(
      name: 'Gentle Facial Wash',
      category: 'Skincare',
      price: 'Rp28.000',
      icon: Icons.water_drop_rounded,
      color: Color(0xFFDDF2FF),
    ),
    Product(
      name: 'Soft Moisturizer',
      category: 'Skincare',
      price: 'Rp52.000',
      icon: Icons.spa_rounded,
      color: Color(0xFFDDF4E9),
    ),
    Product(
      name: 'Fresh Body Lotion',
      category: 'Body Care',
      price: 'Rp32.000',
      icon: Icons.local_florist_rounded,
      color: Color(0xFFF0E5FF),
    ),
    Product(
      name: 'Sweet Perfume',
      category: 'Fragrance',
      price: 'Rp65.000',
      icon: Icons.auto_awesome_rounded,
      color: Color(0xFFFFEBD9),
    ),
  ];

  @override
  void initState() {
    super.initState();
    loadData(PageState.success);
  }

  // Simulasi proses pengambilan data
  Future<void> loadData(PageState result) async {
    if (!mounted) return;

    setState(() {
      pageState = PageState.loading;
      isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      pageState = result;
      isLoading = false;
    });
  }

  // Menampilkan loading secara langsung untuk pengujian
  void showLoading() {
    setState(() {
      pageState = PageState.loading;
      isLoading = false;
    });
  }

  // Memilih tampilan berdasarkan kondisi
  Widget buildPageContent() {
    switch (pageState) {
      case PageState.loading:
        return buildLoading();

      case PageState.success:
        return buildSuccess();

      case PageState.empty:
        return buildEmpty();

      case PageState.error:
        return buildError();
    }
  }

  // 1. KONDISI LOADING
  Widget buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: const Color(0xFFE2F2F7),
              borderRadius: BorderRadius.circular(26),
            ),
            padding: const EdgeInsets.all(25),
            child: const CircularProgressIndicator(
              strokeWidth: 4,
              color: Color(0xFF176B87),
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Menyiapkan sesuatu yang cantik...',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF163D50),
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Sedang mengambil data produk',
            style: TextStyle(fontSize: 12, color: Color(0xFF8496A3)),
          ),
        ],
      ),
    );
  }

  // 2. KONDISI SUCCESS
  Widget buildSuccess() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Our Collection',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF173D50),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Pilihan terbaik untuk kecantikanmu',
                  style: TextStyle(fontSize: 11, color: Color(0xFF8797A2)),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFFE0F3EB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle, color: Color(0xFF13866C), size: 13),
                  SizedBox(width: 5),
                  Text(
                    'Available',
                    style: TextStyle(
                      color: Color(0xFF13866C),
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 15),

        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFEAF3F8),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.favorite_rounded,
                color: Color(0xFF176B87),
                size: 21,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${products.length} produk kecantikan tersedia untukmu.',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF315568),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.05,
          ),
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        ),

        const SizedBox(height: 15),

        OutlinedButton.icon(
          onPressed: () => loadData(PageState.success),
          icon: const Icon(Icons.refresh_rounded, size: 17),
          label: const Text('Refresh Produk'),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF176B87),
            padding: const EdgeInsets.symmetric(vertical: 11),
            side: const BorderSide(color: Color(0xFF176B87)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  // 3. KONDISI EMPTY
  Widget buildEmpty() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF2F7),
                borderRadius: BorderRadius.circular(38),
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 65,
                color: Color(0xFF7297AA),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Belum Ada Produk',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D50),
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              'Saat ini belum ada produk yang tersedia. '
              'Jangan khawatir, koleksi baru akan segera hadir!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                height: 1.6,
                color: Color(0xFF8496A3),
              ),
            ),
            const SizedBox(height: 22),
            ElevatedButton.icon(
              onPressed: () => loadData(PageState.success),
              icon: const Icon(Icons.refresh_rounded, size: 17),
              label: const Text('Muat Ulang Produk'),
              style: primaryButtonStyle(),
            ),
          ],
        ),
      ),
    );
  }

  // 4. KONDISI ERROR
  Widget buildError() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE9E9),
                borderRadius: BorderRadius.circular(38),
              ),
              child: const Icon(
                Icons.cloud_off_rounded,
                size: 65,
                color: Color(0xFFE16A6A),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Oops! Terjadi Kesalahan',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF173D50),
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              'Kami belum berhasil mengambil data produk. '
              'Silakan periksa koneksi dan coba kembali.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                height: 1.6,
                color: Color(0xFF8496A3),
              ),
            ),
            const SizedBox(height: 22),
            ElevatedButton.icon(
              onPressed: () => loadData(PageState.success),
              icon: const Icon(Icons.refresh_rounded, size: 17),
              label: const Text('Coba Lagi'),
              style: primaryButtonStyle(),
            ),
          ],
        ),
      ),
    );
  }

  // Style tombol utama
  ButtonStyle primaryButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF176B87),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
    );
  }

  // Tombol pengujian kondisi
  Widget buildTestButton(
    String title,
    PageState state,
    Color color,
    IconData icon,
  ) {
    final bool selected = pageState == state;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (state == PageState.loading) {
            showLoading();
          } else {
            loadData(state);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 39,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: selected ? color : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? color : const Color(0xFFE5EBF0),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: selected ? Colors.white : color, size: 15),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: selected ? Colors.white : color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 19),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF164F70),
                    Color(0xFF176B87),
                    Color(0xFF168B7B),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.spa_rounded,
                            color: Colors.white,
                            size: 27,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'C BEAUTY',
                            style: TextStyle(
                              fontSize: 18,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.favorite_border_rounded,
                          color: Colors.white,
                          size: 19,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Beauty Begins\nWith Self Love.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      height: 1.15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 7),

                  const Text(
                    'Temukan produk terbaik untuk merawat dirimu.',
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),

                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.circle,
                          color: Color(0xFF9EF0C3),
                          size: 8,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          isLoading
                              ? 'Memproses data...'
                              : 'Your beauty, your confidence',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // KONTEN UTAMA
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: KeyedSubtree(
                  key: ValueKey(pageState),
                  child: buildPageContent(),
                ),
              ),
            ),

            // PANEL SIMULASI KONDISI
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 12,
                    offset: const Offset(0, -3),
                  ),
                ],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'UJI KONDISI HALAMAN',
                    style: TextStyle(
                      fontSize: 9,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF718696),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      buildTestButton(
                        'Loading',
                        PageState.loading,
                        const Color(0xFF3486C7),
                        Icons.hourglass_top_rounded,
                      ),
                      const SizedBox(width: 7),
                      buildTestButton(
                        'Success',
                        PageState.success,
                        const Color(0xFF168B70),
                        Icons.check_circle_outline_rounded,
                      ),
                      const SizedBox(width: 7),
                      buildTestButton(
                        'Empty',
                        PageState.empty,
                        const Color(0xFFE29A36),
                        Icons.inventory_2_outlined,
                      ),
                      const SizedBox(width: 7),
                      buildTestButton(
                        'Error',
                        PageState.error,
                        const Color(0xFFD65D65),
                        Icons.error_outline_rounded,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// KARTU PRODUK
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDF1F5)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF193F55).withValues(alpha: 0.04),
            blurRadius: 9,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: product.color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                product.icon,
                size: 34,
                color: const Color(0xFF315D70),
              ),
            ),
          ),

          const SizedBox(height: 7),

          Text(
            product.category.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 8,
              letterSpacing: 0.8,
              fontWeight: FontWeight.bold,
              color: Color(0xFF8296A2),
            ),
          ),

          const SizedBox(height: 4),

          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF193D50),
            ),
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              Expanded(
                child: Text(
                  product.price,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF13866C),
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 13,
                color: Color(0xFF176B87),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
