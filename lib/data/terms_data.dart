import '../models/term.dart';

const List<Term> kTerms = [
  Term(
    id: 1, term: 'Inflasi', eng: 'Inflation', cat: 'Makro',
    short: 'Kenaikan harga barang dan jasa secara umum dan terus-menerus yang menyebabkan turunnya daya beli.',
    def: 'Inflasi adalah kenaikan harga barang dan jasa secara umum dan terus-menerus dalam periode tertentu. Inflasi diukur menggunakan Indeks Harga Konsumen (IHK). Inflasi ringan di bawah 10% masih dianggap wajar dan bisa mendorong pertumbuhan ekonomi. Inflasi tinggi (hyperinflation) sangat merusak perekonomian.',
    ex: 'Bank Indonesia menaikkan suku bunga acuan untuk mengendalikan inflasi yang mencapai 5,5% secara tahunan.',
  ),
  Term(
    id: 2, term: 'Deflasi', eng: 'Deflation', cat: 'Makro',
    short: 'Penurunan harga barang dan jasa secara umum dan berkelanjutan yang dapat menyebabkan perlambatan ekonomi.',
    def: 'Deflasi adalah penurunan tingkat harga barang dan jasa secara umum yang berkelanjutan. Meski harga turun tampak menguntungkan konsumen, deflasi berkepanjangan berbahaya karena mengurangi pendapatan bisnis, memicu PHK, dan menurunkan daya beli secara keseluruhan.',
    ex: 'Pemerintah khawatir deflasi yang terjadi tiga bulan berturut-turut dapat memicu resesi ekonomi.',
  ),
  Term(
    id: 3, term: 'GDP / PDB', eng: 'Gross Domestic Product', cat: 'Makro',
    short: 'Nilai total semua barang dan jasa yang diproduksi suatu negara dalam periode waktu tertentu.',
    def: 'Produk Domestik Bruto (PDB) adalah ukuran standar nilai tambah yang diciptakan melalui produksi barang dan jasa di suatu negara dalam periode tertentu, biasanya satu tahun. PDB dihitung menggunakan pendekatan pengeluaran, pendapatan, atau produksi.',
    ex: 'PDB Indonesia tumbuh 5,05% pada kuartal ketiga, didorong oleh konsumsi rumah tangga dan investasi.',
  ),
  Term(
    id: 4, term: 'Resesi', eng: 'Recession', cat: 'Makro',
    short: 'Penurunan aktivitas ekonomi yang signifikan secara luas yang berlangsung lebih dari beberapa bulan.',
    def: 'Resesi secara teknis didefinisikan sebagai penurunan PDB selama dua kuartal berturut-turut. Resesi ditandai oleh meningkatnya pengangguran, menurunnya penjualan ritel, berkurangnya produksi industri, dan melemahnya kepercayaan konsumen.',
    ex: 'Pandemi Covid-19 mendorong Indonesia masuk ke resesi pertama dalam lebih dari dua dekade pada 2020.',
  ),
  Term(
    id: 5, term: 'Suku Bunga', eng: 'Interest Rate', cat: 'Moneter',
    short: 'Biaya pinjaman atau imbalan atas simpanan uang yang dinyatakan dalam persentase per tahun.',
    def: 'Suku bunga adalah persentase dari pokok pinjaman yang dibebankan sebagai biaya oleh pemberi pinjaman kepada peminjam. Bank sentral menggunakan suku bunga acuan sebagai alat kebijakan moneter untuk mengendalikan inflasi dan mendorong pertumbuhan ekonomi.',
    ex: 'Bank Indonesia mempertahankan suku bunga acuan BI-Rate di 6,25% untuk menjaga stabilitas rupiah.',
  ),
  Term(
    id: 6, term: 'Kebijakan Fiskal', eng: 'Fiscal Policy', cat: 'Makro',
    short: 'Penggunaan belanja pemerintah dan kebijakan pajak untuk mempengaruhi kondisi perekonomian.',
    def: 'Kebijakan fiskal adalah alat pemerintah berupa pengaturan pendapatan (pajak) dan pengeluaran negara untuk mempengaruhi perekonomian. Kebijakan fiskal ekspansif meningkatkan belanja atau memotong pajak untuk merangsang pertumbuhan. Kebijakan kontraktif sebaliknya untuk mendinginkan ekonomi yang overheat.',
    ex: 'Pemerintah menerapkan kebijakan fiskal ekspansif dengan memperluas defisit anggaran sebesar 2,84% PDB.',
  ),
  Term(
    id: 7, term: 'Kebijakan Moneter', eng: 'Monetary Policy', cat: 'Moneter',
    short: 'Tindakan bank sentral dalam mengatur jumlah uang beredar dan suku bunga untuk mencapai tujuan ekonomi.',
    def: 'Kebijakan moneter adalah langkah yang diambil oleh bank sentral untuk mengendalikan jumlah uang beredar, kredit, dan tingkat suku bunga. Instrumennya meliputi operasi pasar terbuka, tingkat diskonto, dan rasio cadangan wajib.',
    ex: 'Bank Indonesia melakukan kebijakan moneter akomodatif dengan menurunkan suku bunga dan giro wajib minimum.',
  ),
  Term(
    id: 8, term: 'Permintaan', eng: 'Demand', cat: 'Mikro',
    short: 'Jumlah barang atau jasa yang ingin dan mampu dibeli konsumen pada berbagai tingkat harga.',
    def: 'Permintaan adalah keinginan konsumen untuk membeli suatu barang atau jasa yang disertai kemampuan untuk membayarnya. Hukum permintaan menyatakan bahwa jika harga naik, jumlah yang diminta akan turun, dan sebaliknya (ceteris paribus).',
    ex: 'Kenaikan harga bahan bakar menyebabkan permintaan terhadap kendaraan bensin menurun.',
  ),
  Term(
    id: 9, term: 'Penawaran', eng: 'Supply', cat: 'Mikro',
    short: 'Jumlah barang atau jasa yang bersedia diproduksi dan dijual oleh produsen pada berbagai tingkat harga.',
    def: 'Penawaran menggambarkan kemampuan dan kesediaan produsen untuk menjual barang atau jasa pada berbagai tingkat harga. Hukum penawaran menyatakan bahwa semakin tinggi harga, semakin besar jumlah yang ditawarkan (ceteris paribus).',
    ex: 'Gagal panen mengakibatkan penawaran beras nasional turun 15% dibanding tahun lalu.',
  ),
  Term(
    id: 10, term: 'Elastisitas Harga', eng: 'Price Elasticity', cat: 'Mikro',
    short: 'Ukuran seberapa besar perubahan permintaan atau penawaran sebagai respons terhadap perubahan harga.',
    def: 'Elastisitas harga mengukur sensitivitas permintaan atau penawaran terhadap perubahan harga. Barang elastis (nilai >1) artinya perubahan harga kecil berdampak besar pada permintaan. Barang inelastis (nilai <1) artinya permintaan relatif tidak berubah meski harga berubah signifikan.',
    ex: 'Rokok dianggap barang inelastis karena kenaikan harga signifikan tidak banyak mengurangi jumlah konsumsinya.',
  ),
  Term(
    id: 11, term: 'Saham', eng: 'Stock / Share', cat: 'Pasar Modal',
    short: 'Bukti kepemilikan dalam suatu perusahaan yang memberikan hak atas dividen dan keuntungan modal.',
    def: 'Saham adalah surat berharga yang menandakan kepemilikan sebagian dari sebuah perusahaan. Pemegang saham berhak atas dividen dari laba perusahaan dan capital gain jika harga saham naik. Saham diperdagangkan di bursa efek seperti IDX (Bursa Efek Indonesia).',
    ex: 'Investor membeli saham BBCA senilai Rp500 juta dengan ekspektasi kenaikan nilai jangka panjang.',
  ),
  Term(
    id: 12, term: 'Obligasi', eng: 'Bond', cat: 'Pasar Modal',
    short: 'Surat utang yang diterbitkan pemerintah atau korporasi dengan janji pembayaran bunga periodik.',
    def: 'Obligasi adalah instrumen utang yang diterbitkan oleh pemerintah atau perusahaan untuk mendapatkan modal. Pemegang obligasi adalah kreditor yang berhak mendapat pembayaran kupon (bunga) secara berkala dan pelunasan pokok pada saat jatuh tempo.',
    ex: 'Pemerintah menerbitkan Obligasi Ritel Indonesia (ORI) dengan yield 6,9% per tahun untuk membiayai APBN.',
  ),
  Term(
    id: 13, term: 'Reksa Dana', eng: 'Mutual Fund', cat: 'Pasar Modal',
    short: 'Wadah investasi kolektif yang menghimpun dana masyarakat dikelola oleh manajer investasi profesional.',
    def: 'Reksa dana adalah kumpulan dana dari banyak investor yang dikelola oleh manajer investasi profesional untuk diinvestasikan ke berbagai instrumen seperti saham, obligasi, atau pasar uang. Reksa dana cocok untuk investor pemula karena modalnya kecil dan sudah terdiversifikasi.',
    ex: 'Dengan modal awal Rp100.000, seseorang bisa mulai berinvestasi melalui reksa dana pasar uang.',
  ),
  Term(
    id: 14, term: 'Neraca Pembayaran', eng: 'Balance of Payments', cat: 'Perdagangan',
    short: 'Catatan sistematis semua transaksi ekonomi antara penduduk suatu negara dengan pihak luar negeri.',
    def: 'Neraca pembayaran merangkum semua transaksi moneter yang terjadi antara suatu negara dengan negara lain dalam periode tertentu. Terdiri dari neraca berjalan (transaksi barang, jasa, pendapatan), neraca modal, dan neraca finansial.',
    ex: 'Defisit neraca berjalan Indonesia melebar menjadi 2,1% PDB akibat tingginya impor barang modal.',
  ),
  Term(
    id: 15, term: 'Nilai Tukar', eng: 'Exchange Rate', cat: 'Perdagangan',
    short: 'Harga suatu mata uang dinyatakan dalam mata uang negara lain yang ditentukan pasar atau pemerintah.',
    def: 'Nilai tukar atau kurs adalah perbandingan nilai dua mata uang berbeda. Nilai tukar mengambang (floating) ditentukan mekanisme pasar, sedangkan nilai tukar tetap (fixed) ditetapkan pemerintah. Pelemahan nilai tukar (depresiasi) membuat ekspor lebih murah tapi impor makin mahal.',
    ex: 'Rupiah melemah ke level Rp15.800 per dolar AS dipicu sentimen kenaikan suku bunga the Fed.',
  ),
  Term(
    id: 16, term: 'Ekspor', eng: 'Export', cat: 'Perdagangan',
    short: 'Penjualan barang atau jasa yang diproduksi dalam negeri kepada pembeli di luar negeri.',
    def: 'Ekspor adalah kegiatan mengirim barang atau jasa dari suatu negara ke negara lain dengan tujuan mendapatkan devisa. Ekspor merupakan komponen penting dalam PDB dan menjadi sumber pendapatan valas.',
    ex: 'Ekspor nonmigas Indonesia mencapai rekor USD 22 miliar bulan lalu, didorong oleh lonjakan harga nikel.',
  ),
  Term(
    id: 17, term: 'Impor', eng: 'Import', cat: 'Perdagangan',
    short: 'Pembelian barang atau jasa dari luar negeri untuk memenuhi kebutuhan dalam negeri.',
    def: 'Impor adalah kegiatan memasukkan barang atau jasa dari luar negeri ke dalam negeri. Impor dilakukan jika produksi dalam negeri tidak cukup memenuhi permintaan atau jika barang dari luar lebih murah atau berkualitas lebih baik.',
    ex: 'Impor bahan baku dan barang modal meningkat 12%, mencerminkan ekspansi kapasitas industri manufaktur.',
  ),
  Term(
    id: 18, term: 'Monopoli', eng: 'Monopoly', cat: 'Mikro',
    short: 'Struktur pasar di mana satu penjual menguasai seluruh penawaran suatu produk tanpa pesaing signifikan.',
    def: 'Monopoli terjadi ketika satu perusahaan menjadi satu-satunya penyedia barang atau jasa tertentu di pasar, sehingga memiliki kekuatan penuh untuk menentukan harga. Monopoli natural terjadi pada industri yang memerlukan infrastruktur besar seperti listrik dan air minum.',
    ex: 'PLN sebagai perusahaan monopoli negara bertanggung jawab menyediakan listrik ke seluruh wilayah Indonesia.',
  ),
  Term(
    id: 19, term: 'Oligopoli', eng: 'Oligopoly', cat: 'Mikro',
    short: 'Struktur pasar yang didominasi sejumlah kecil perusahaan besar yang saling mempengaruhi keputusan.',
    def: 'Oligopoli adalah struktur pasar di mana beberapa perusahaan besar menguasai sebagian besar pasar. Perusahaan-perusahaan ini saling bergantung dan keputusan satu perusahaan mempengaruhi yang lain.',
    ex: 'Industri telekomunikasi Indonesia merupakan oligopoli yang didominasi oleh tiga operator besar.',
  ),
  Term(
    id: 20, term: 'Upah Minimum', eng: 'Minimum Wage', cat: 'Makro',
    short: 'Batas terendah gaji yang wajib dibayarkan pengusaha kepada pekerja sesuai peraturan pemerintah.',
    def: 'Upah minimum adalah standar gaji terendah yang ditetapkan pemerintah yang harus dibayar pengusaha kepada pekerja. Di Indonesia, terdapat Upah Minimum Provinsi (UMP) dan Upah Minimum Kabupaten/Kota (UMK).',
    ex: 'UMP DKI Jakarta tahun ini ditetapkan sebesar Rp5,06 juta per bulan, naik 6,5% dari tahun sebelumnya.',
  ),
  Term(
    id: 21, term: 'Subsidi', eng: 'Subsidy', cat: 'Makro',
    short: 'Bantuan finansial dari pemerintah kepada individu, bisnis, atau sektor tertentu untuk mengurangi biaya.',
    def: 'Subsidi adalah dukungan keuangan yang diberikan pemerintah kepada produsen atau konsumen untuk menurunkan harga atau meningkatkan produksi barang/jasa tertentu. Subsidi dapat berupa transfer langsung, keringanan pajak, atau penetapan harga di bawah harga pasar.',
    ex: 'Pemerintah mengalokasikan Rp502 triliun untuk subsidi energi dalam APBN tahun ini.',
  ),
  Term(
    id: 22, term: 'Pajak', eng: 'Tax', cat: 'Makro',
    short: 'Pungutan wajib dari rakyat kepada pemerintah untuk membiayai pengeluaran negara.',
    def: 'Pajak adalah iuran wajib dari warga negara kepada negara yang bersifat memaksa berdasarkan undang-undang, tanpa imbalan langsung, dan digunakan untuk membiayai keperluan negara. Jenis pajak di Indonesia meliputi PPh, PPN, PBB, dan cukai.',
    ex: 'Rasio pajak Indonesia terhadap PDB masih rendah di kisaran 10%, jauh di bawah rata-rata negara ASEAN.',
  ),
  Term(
    id: 23, term: 'Cadangan Devisa', eng: 'Foreign Exchange Reserves', cat: 'Moneter',
    short: 'Aset valuta asing yang dimiliki bank sentral untuk mendukung kewajiban dan kebijakan moneter.',
    def: 'Cadangan devisa adalah aset valuta asing yang dipegang oleh bank sentral suatu negara. Fungsinya meliputi: mendukung nilai tukar, membiayai impor, membayar utang luar negeri, dan menjaga kepercayaan pasar.',
    ex: 'Cadangan devisa Indonesia meningkat ke USD 144 miliar, cukup membiayai 6,7 bulan kebutuhan impor.',
  ),
  Term(
    id: 24, term: 'Pasar Uang', eng: 'Money Market', cat: 'Pasar Modal',
    short: 'Pasar keuangan untuk instrumen jangka pendek dengan likuiditas tinggi seperti SBI dan deposito.',
    def: 'Pasar uang adalah bagian dari sistem keuangan yang memperdagangkan instrumen keuangan jangka pendek (umumnya kurang dari satu tahun) dengan tingkat likuiditas tinggi. Instrumen pasar uang meliputi Sertifikat Bank Indonesia (SBI), Surat Perbendaharaan Negara (SPN), dan Commercial Paper.',
    ex: 'Manajer keuangan perusahaan menempatkan dana idle sebesar Rp10 miliar di instrumen pasar uang.',
  ),
];

const List<String> kCategories = [
  'Semua', 'Makro', 'Mikro', 'Pasar Modal', 'Moneter', 'Perdagangan'
];
