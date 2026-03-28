import 'package:flutter/material.dart';
import 'package:book_app/book.dart';
import 'package:book_app/detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // List yang akan ditampilkan ke layar
  List<Book> displayList = List.from(listBook);
  
  String selectedCategory = 'Semua';

  // List kategori unik yang diambil otomatis dari data listBook
  final List<String> categories = [
    'Semua',
    ...listBook.map((book) => book.categoryBook).toSet().toList()
  ];

  // Fungsi Filter Gabungan (Search + Category)
  void filterBooks(String query, String category) {
    setState(() {
      displayList = listBook.where((book) {
        final matchesQuery = book.name.toLowerCase().contains(query.toLowerCase());
        final matchesCategory = category == 'Semua' || book.categoryBook == category;
        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('WEI NA BOOKS', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Halo, Pembaca!', style: TextStyle(color: Colors.grey)),
                      Text('Temukan petualangan barumu \ndi antara barisan kata.', 
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Image.asset('images/tumpukanBuku.png', height: 100, width: 100),
                ],
              ),
              const SizedBox(height: 20),

              // SEARCH BAR
              TextField(
                onChanged: (value) => filterBooks(value, selectedCategory),
                decoration: InputDecoration(
                  hintText: 'Cari judul buku...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // DYNAMIC CATEGORY CHIPS
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    bool isSelected = selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ChoiceChip(
                        label: Text(cat),
                        selected: isSelected,
                        onSelected: (bool selected) {
                          setState(() {
                            selectedCategory = cat;
                            filterBooks('', selectedCategory);
                          });
                        },
                        selectedColor: Colors.blueAccent,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Text(
                  'Koleksi Buku',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              // LIST BUKU HASIL FILTER
              displayList.isEmpty
                  ? const Center(child: Text("Buku tidak ditemukan di kategori ini"))
                  : ListView.builder(
                      itemCount: displayList.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final book = displayList[index];
                        return _buildBookCard(context, book);
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget pendukung untuk tampilan Card Buku
  Widget _buildBookCard(BuildContext context, Book book) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(book: book)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                book.image,
                width: 80,
                height: 110,
                fit: BoxFit.cover,
                // Handle jika gambar tidak ditemukan
                errorBuilder: (context, error, stackTrace) => 
                  Container(width: 80, height: 110, color: Colors.grey[300], child: const Icon(Icons.book)),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      book.categoryBook,
                      style: const TextStyle(color: Colors.blue, fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      Text(" ${book.rate}", style: const TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(width: 10),
                      const Icon(Icons.menu_book, color: Colors.grey, size: 18),
                      Text(" ${book.page} hlm", style: const TextStyle(color: Colors.grey)),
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