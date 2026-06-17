import 'dart:io';

class Nasabah {
  String nama;
  String nisNip;
  String jenisNasabah;

  Rekening? rekening;

  Nasabah(this.nama, this.nisNip, this.jenisNasabah);

  void tampilkanData() {
    print("Nama           : $nama");
    print("NIS/NIP        : $nisNip");
    print("Jenis Nasabah  : $jenisNasabah");

    if (rekening != null) {
      print("No Rekening    : ${rekening!.nomorRekening}");
      print("Saldo          : Rp ${rekening!.saldo.toStringAsFixed(0)}");
    }
  }
}

class Siswa extends Nasabah {
  Siswa(String nama, String nis)
      : super(nama, nis, "Siswa");
}

class Guru extends Nasabah {
  Guru(String nama, String nip)
      : super(nama, nip, "Guru");
}

class Pegawai extends Nasabah {
  Pegawai(String nama, String nip)
      : super(nama, nip, "Pegawai");
}

class Rekening {
  String nomorRekening;
  double saldo;

  List<Transaksi> riwayatTransaksi = [];

  Rekening(this.nomorRekening, [this.saldo = 0]);

  void tampilkanInfo() {
    print("Nomor Rekening : $nomorRekening");
    print("Saldo          : Rp ${saldo.toStringAsFixed(0)}");
  }
}

class Transaksi {
  String jenis;
  double jumlah;
  String tanggal;
  Nasabah nasabah;

  Transaksi(
    this.jenis,
    this.jumlah,
    this.tanggal,
    this.nasabah,
  );

  void tampilkanTransaksi() {
    print(
      "$tanggal | ${nasabah.nama} | $jenis | Rp ${jumlah.toStringAsFixed(0)}",
    );
  }
}

void simpanNasabahCSV(List<Nasabah> daftarNasabah) {
  File file = File('nasabah.csv');

  String data = "NIS_NIP,NAMA,JENIS\n";

  for (var nasabah in daftarNasabah) {
    data +=
        "${nasabah.nisNip},${nasabah.nama},${nasabah.jenisNasabah}\n";
  }

  file.writeAsStringSync(data);
}

List<Nasabah> loadNasabahCSV() {
  List<Nasabah> daftarNasabah = [];

  File file = File('nasabah.csv');

  if (!file.existsSync()) {
    return daftarNasabah;
  }

  List<String> lines = file.readAsLinesSync();

  for (int i = 1; i < lines.length; i++) {
    List<String> data = lines[i].split(',');

    if (data.length >= 3) {
      String nisNip = data[0];
      String nama = data[1];
      String jenis = data[2];

      Nasabah nasabah;

      if (jenis.toLowerCase() == "siswa") {
        nasabah = Siswa(nama, nisNip);
      } else if (jenis.toLowerCase() == "guru") {
        nasabah = Guru(nama, nisNip);
      } else {
        nasabah = Pegawai(nama, nisNip);
      }

      daftarNasabah.add(nasabah);
    }
  }

  return daftarNasabah;
}

void simpanRekeningCSV(List<Nasabah> daftarNasabah) {
  File file = File('rekening.csv');

  String data = "NO_REKENING,NIS_NIP,SALDO\n";

  for (var nasabah in daftarNasabah) {
    if (nasabah.rekening != null) {
      data +=
          "${nasabah.rekening!.nomorRekening},${nasabah.nisNip},${nasabah.rekening!.saldo}\n";
    }
  }

  file.writeAsStringSync(data);
}

void loadRekeningCSV(List<Nasabah> daftarNasabah) {
  File file = File('rekening.csv');

  if (!file.existsSync()) {
    return;
  }

  List<String> lines = file.readAsLinesSync();

  for (int i = 1; i < lines.length; i++) {
    List<String> data = lines[i].split(',');

    if (data.length >= 3) {
      String noRekening = data[0];
      String nisNip = data[1];
      double saldo = double.parse(data[2]);

      for (var nasabah in daftarNasabah) {
        if (nasabah.nisNip == nisNip) {
          nasabah.rekening =
              Rekening(noRekening, saldo);
          break;
        }
      }
    }
  }
}

void tambahNasabah(List<Nasabah> daftarNasabah) {
  stdout.write("Nama: ");
  String nama = stdin.readLineSync()!;

  stdout.write("NIS/NIP: ");
  String nisNip = stdin.readLineSync()!;

  print("\nJenis Nasabah");
  print("1. Siswa");
  print("2. Guru");
  print("3. Pegawai");

  stdout.write("Pilih: ");
  int jenis = int.parse(stdin.readLineSync()!);

  Nasabah nasabah;

  switch (jenis) {
    case 1:
      nasabah = Siswa(nama, nisNip);
      break;

    case 2:
      nasabah = Guru(nama, nisNip);
      break;

    case 3:
      nasabah = Pegawai(nama, nisNip);
      break;

    default:
      print("Jenis tidak valid.");
      return;
  }

  daftarNasabah.add(nasabah);

  simpanNasabahCSV(daftarNasabah);

  print("\nData berhasil ditambahkan.");
}

void tampilkanNasabah(List<Nasabah> daftarNasabah) {
  if (daftarNasabah.isEmpty) {
    print("\nBelum ada data nasabah.");
    return;
  }

  print("\n=== DATA NASABAH ===");

  for (int i = 0; i < daftarNasabah.length; i++) {
    print("\nNasabah ke-${i + 1}");
    daftarNasabah[i].tampilkanData();
  }
}

void cariNasabah(List<Nasabah> daftarNasabah) {
  if (daftarNasabah.isEmpty) {
    print("\nBelum ada data nasabah.");
    return;
  }

  stdout.write("\nMasukkan NIS/NIP yang dicari: ");
  String keyword = stdin.readLineSync()!;

  bool ditemukan = false;

  for (int i = 0; i < daftarNasabah.length; i++) {
    if (daftarNasabah[i].nisNip == keyword) {
      print("\n=== DATA DITEMUKAN ===");
      daftarNasabah[i].tampilkanData();

      ditemukan = true;
      break;
    }
  }

  if (!ditemukan) {
    print("\nData tidak ditemukan.");
  }
}

void urutkanNamaAZ(List<Nasabah> daftarNasabah) {
  if (daftarNasabah.isEmpty) {
    print("\nBelum ada data nasabah.");
    return;
  }

  for (int i = 0; i < daftarNasabah.length - 1; i++) {
    for (int j = 0; j < daftarNasabah.length - i - 1; j++) {
      if (daftarNasabah[j].nama
              .toLowerCase()
              .compareTo(daftarNasabah[j + 1].nama.toLowerCase()) >
          0) {
        Nasabah temp = daftarNasabah[j];
        daftarNasabah[j] = daftarNasabah[j + 1];
        daftarNasabah[j + 1] = temp;
      }
    }
  }

  print("\nData berhasil diurutkan A-Z.");
}


void buatRekening(List<Nasabah> daftarNasabah) {
  if (daftarNasabah.isEmpty) {
    print("\nBelum ada nasabah.");
    return;
  }

  stdout.write("\nMasukkan NIS/NIP Nasabah: ");
  String nisNip = stdin.readLineSync()!;

  bool ditemukan = false;

  for (var nasabah in daftarNasabah) {
    if (nasabah.nisNip == nisNip) {
      ditemukan = true;

      if (nasabah.rekening != null) {
        print("\nNasabah sudah memiliki rekening.");
        return;
      }

      stdout.write("Masukkan Nomor Rekening: ");
      String noRek = stdin.readLineSync()!;

      nasabah.rekening = Rekening(noRek);
      simpanRekeningCSV(daftarNasabah);

      print("\nRekening berhasil dibuat.");
      return;
    }
  }

  if (!ditemukan) {
    print("\nNasabah tidak ditemukan.");
  }
}

void setorTunai(
  List<Nasabah> daftarNasabah,
  List<Transaksi> antrianTransaksi,) {
  stdout.write("\nMasukkan NIS/NIP: ");
  String nisNip = stdin.readLineSync()!;

  for (var nasabah in daftarNasabah) {
    if (nasabah.nisNip == nisNip) {

      if (nasabah.rekening == null) {
        print("\nNasabah belum memiliki rekening.");
        return;
      }

      stdout.write("Jumlah Setoran: ");
      double jumlah =
          double.parse(stdin.readLineSync()!);

      Transaksi transaksi = Transaksi(
  "Setor",
  jumlah,
  DateTime.now().toString(),
  nasabah,
);

    antrianTransaksi.add(transaksi);

    print("\nTransaksi masuk ke antrian.");

    return;
    }
  }

  print("\nNasabah tidak ditemukan.");
}

void lihatRiwayatTransaksi(
    List<Nasabah> daftarNasabah) {

  stdout.write("\nMasukkan NIS/NIP: ");
  String nisNip = stdin.readLineSync()!;

  for (var nasabah in daftarNasabah) {

    if (nasabah.nisNip == nisNip) {

      if (nasabah.rekening == null) {
        print("\nNasabah belum memiliki rekening.");
        return;
      }

      if (nasabah.rekening!.riwayatTransaksi.isEmpty) {
        print("\nBelum ada transaksi.");
        return;
      }

      print("\n=== RIWAYAT TRANSAKSI ===");

      for (var transaksi
          in nasabah.rekening!.riwayatTransaksi) {

        transaksi.tampilkanTransaksi();
      }

      return;
    }
  }

  print("\nNasabah tidak ditemukan.");
}

void tarikTunai(
  List<Nasabah> daftarNasabah,
  List<Transaksi> antrianTransaksi,
) {
  stdout.write("\nMasukkan NIS/NIP: ");
  String nisNip = stdin.readLineSync()!;

  for (var nasabah in daftarNasabah) {
    if (nasabah.nisNip == nisNip) {

      if (nasabah.rekening == null) {
        print("\nNasabah belum memiliki rekening.");
        return;
      }

      stdout.write("Jumlah Penarikan: ");
      double jumlah =
          double.parse(stdin.readLineSync()!);

      Transaksi transaksi = Transaksi(
        "Tarik",
        jumlah,
        DateTime.now().toString(),
        nasabah,
      );

      antrianTransaksi.add(transaksi);

      print("\nTransaksi penarikan masuk ke antrian.");

      return;
    }
  }

  print("\nNasabah tidak ditemukan.");
}

void prosesAntrian(
  List<Transaksi> antrianTransaksi,
  List<Nasabah> daftarNasabah,
) {
  if (antrianTransaksi.isEmpty) {
    print("\nTidak ada antrian.");
    return;
  }

  Transaksi transaksi =
      antrianTransaksi.removeAt(0);

  if (transaksi.jenis == "Setor") {
    transaksi.nasabah.rekening!.saldo +=
        transaksi.jumlah;
  } else {
    if (transaksi.jumlah >
        transaksi.nasabah.rekening!.saldo) {
      print(
          "\nTransaksi gagal, saldo tidak cukup.");
      return;
    }

    transaksi.nasabah.rekening!.saldo -=
        transaksi.jumlah;
    
  }

  simpanRekeningCSV(daftarNasabah);

  transaksi.nasabah.rekening!
      .riwayatTransaksi
      .add(transaksi);

  print("\n=== TRANSAKSI DIPROSES ===");

  transaksi.tampilkanTransaksi();

  print(
      "\nSaldo sekarang : Rp ${transaksi.nasabah.rekening!.saldo.toStringAsFixed(0)}");
}


