
import 'package:flutter/material.dart';

class Book {
  String name;
  String image;
  String deskription;
  double rate;
  int page;
  String categoryBook;
  String language;

  Book({
    required this.name,
    required this.image,
    required this.deskription,
    required this.rate,
    required this.page,
    required this.categoryBook,
    required this.language,
  });
}

List<Book> listBook = [
  Book(
    name: 'Negri Para Bedebah',
    image: 'images/cover.jpg',
    deskription:
    'Negeri ini dilanda badai krisis keuangan. Bank-bank kolaps satu demi satu, ketakutan menyelimuti publik, dan opini publik dipermainkan lewat media yang berpihak. Thomas, seorang konsultan keuangan ulung dengan masa lalu keras sebagai petarung jalanan, tidak punya pilihan selain kembali ke medan yang ia tinggalkan bertahun-tahun lalu. Ketika Bank Semesta, bank milik Om Liem, pamannya terancam bangkrut dan terseret skandal keuangan, Thomas ditarik ke dalam pusaran konspirasi tingkat tinggi. Apa yang semula tampak sebagai urusan bisnis keluarga, perlahan-lahan berubah menjadi pertarungan hidup dan mati melawan kekuatan gelap: pejabat negara yang korup, mafia bisnis dengan agenda tersembunyi, aparat keamanan yang menjadi alat kekuasaan, dan media yang membentuk narasi semu. “Negeri ini sungguh aneh,” pikir Thomas, “ketika krisis terjadi, yang menyelamatkan bukanlah kebenaran, tetapi siapa yang paling lihai memanipulasi keadaan.\n\n”Dengan reputasi profesionalnya, jaringan koneksi kuat, dan insting bertahan dari dunia jalanan, Thomas menyusun strategi cermat untuk menyelamatkan Bank Semesta. Namun, ini lebih dari sekadar menyelamatkan sebuah bank. Ini tentang membongkar jaringan kebusukan yang mengatur negeri dari balik layar rapat dan konferensi pers. Di tengah pengejaran, pengkhianatan, dan percobaan pembunuhan, Thomas perlahan menyadari bahwa musuh sejatinya bukanlah para preman, melainkan mereka yang mengenakan jas mahal dan tampil di televisi sebagai penyelamat bangsa.\n\n Ia bukan sosok revolusioner, tetapi ia sadar betul bahwa sistem telah begitu rusak hingga ke akar. “Krisis hanya akan memperlihatkan siapa sebenarnya para bedebah,” ujarnya. Thomas tak hanya melawan dengan otot, tetapi juga dengan nalar dan kelicikan, karena dalam negeri yang sistemnya telah busuk, kebaikan saja tidak cukup untuk menang. Ia menyusup ke dalam sistem, bermain dalam permainan yang sama, dan memutar balikkan keadaan dengan caranya sendiri.\n\n “Negeri ini tidak kekurangan orang pintar,” tulis Tere Liye melalui Thomas, “hanya saja terlalu banyak yang menjual kepintarannya pada kekuasaan.” Thomas adalah pengecualian, seseorang yang memilih untuk tidak tunduk, meskipun ia tahu medan tempurnya curang. Dalam satu momen kontemplatif, ia berkata, “Ada banyak orang baik di negeri ini, hanya saja mereka kalah bersuara. Namun, aku tidak akan diam.”\n\n Melalui Thomas, Tere Liye menyuarakan kritik tajam terhadap hipokrisi kekuasaan, manipulasi media, dan sistem yang menjadikan kebenaran sebagai komoditas. Negeri Para Bedebah bukan sekadar novel thriller politik, tetapi refleksi getir tentang bagaimana bangsa bisa dikendalikan oleh mereka yang tak tersentuh hukum, dan bagaimana satu orang dengan keberanian bisa mengguncang seluruh fondasi kepalsuan itu. ',
    rate: 4.3,
    page: 229,
    categoryBook: 'Sysadmin IDN',
    language: 'Indonesia',
  ),

  Book(
    name: 'Bulan',
    image: 'images/bumi.jpg',
    deskription:
    'bulan adalah sebuah novel karya penulis Indonesia, Iksaka Banu. Novel ini mengisahkan tentang kehidupan di sebuah negeri yang penuh dengan kejahatan, korupsi, dan ketidakadilan. Melalui cerita yang penuh dengan intrik dan konflik, Iksaka Banu menggambarkan realitas sosial dan politik yang kompleks di Indonesia. Novel ini juga menyajikan karakter-karakter yang kuat dan menarik, serta menggugah pembaca untuk merenungkan kondisi masyarakat dan negara.',
    rate: 4.5,
    page: 229,
    categoryBook: 'Sysadmin IDN',
    language: 'Indonesia',
  ),

   Book(
    name: '0 MDPL',
    image: 'images/0mdpl.jpg',
    deskription:
    'Mega dan Eby adalah dua jiwa yang berbeda latar belakang, namun dipertemukan oleh takdir di tepian pantai-tempat nol dari segala kegelisahan mereka. Eby, seorang gadis yang gemar mengejar matahari dan melukis dunia lewat langkah kakinya, bertemu Mega pemuda penyendiri yang mencari arti dari kebebasan. \n\nDi tempat itu, mereka berbagi cerita, luka, dan impian. Awalnya hanyalah pertemanan biasa, namun perjalanan yang mereka tempuh bersama mengubah segalanya. Dari pantai hingga pegunungan, Mega dan Eby menemukan makna tentang hidup, kehilangan, dan cinta dalam setiap langkah mereka. \n\nNamun, ketika rahasia masa lalu Mega terungkap, dan Eby dihadapkan dengan keputusan besar dalam hidupnya, akankah pertemanan yang mereka bangun tetap kokoh? Atau justru berubah menjadi sesuatu yang lebih dalam di bawah langit tanpa batas?\n\n 0 MDPL adalah cerita tentang petualangan, keberanian melawan diri sendiri, dan bagaimana cinta bisa tumbuh dari tempat yang tak terduga.',
    rate: 4.5,
    page: 229,
    categoryBook: 'Romance',
    language: 'Indonesia',
  ),

  Book(
    name: '3726 MDPL',
    image: 'images/3726mdpl.jpg',
    deskription:
    'Lara, seorang fotografer alam yang sedang mencari inspirasi setelah kehilangan orang terkasih, memutuskan untuk mendaki Gunung Rinjani. \n\n Keindahan dan keagungan gunung tertinggi kedua di Indonesia itu diharapkan dapat mengobati luka hatinya. Namun, perjalanan ini membawanya bertemu dengan sekelompok pendaki lain yang menyimpan rahasia dan ambisi tersembunyi. Di tengah jalur pendakian yang menantang, keindahan Danau Segara Anak yang memukau, dan dinginnya puncak 3726 mdpl, Lara tidak hanya berjuang melawan keterbatasan fisik dan badai tak terduga, tetapi juga harus menghadapi intrik dan konflik antar sesama pendaki. \n\nMampukah Lara menemukan kedamaian di puncak Rinjani, atau justru terperangkap dalam misteri yang menyelimuti gunung suci tersebut??',
    rate: 4.5,
    page: 229,
    categoryBook: 'Romance',
    language: 'Indonesia',
  ),

  Book(
    name: '𝐀𝐍𝐓𝐀𝐑𝐀 𝟑.𝟕𝟐𝟔 𝐦𝐝𝐩𝐥 & 𝟑.𝟔𝟕𝟔 𝐦𝐝𝐩𝐥.',
    image: 'images/3.726&3.676mdpl.jpg',
    deskription:
    'singkatnya sepasang manusia yang berusaha menemukan cintanya, dan menginginkan sosok yang seperti Rinjani dan Mahameru, yang tinggi, kokoh, dan bisa diandalkan. Namun, mereka sadar bahwa tidak ada manusia yang sempurna, sama seperti tidak ada gunung yang selalu tenang dan indah. \n\n Dalam perjalanan mencari cinta sejati, mereka belajar untuk menerima kekurangan masing-masing, menghargai keunikan satu sama lain, dan menemukan keindahan dalam ketidaksempurnaan. Seperti Rinjani dan Mahameru yang memiliki medan yang sulit namun tetap mempesona, mereka menyadari bahwa cinta sejati juga membutuhkan usaha, pengorbanan, dan ketulusan untuk tumbuh dan bertahan.',
    rate: 4.5,
    page: 229,
    categoryBook: 'Romance',
    language: 'Indonesia',
  ),

  Book(
    name: 'HUJAN',
    image: 'images/hujan.jpg',
    deskription:
    'kutipan kalimat dalam novel berjudul "HUJAN" yang merupakan salah satu karya dari penulis ternama di Indonesia, yaitu Tere Liye.',
    rate: 4.5,
    page: 229,
    categoryBook: 'Romance',
    language: 'Indonesia',
  ),
];