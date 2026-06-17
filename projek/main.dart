
import 'dart:io';
import 'tes.dart';

void main() {
  List<Nasabah> daftarNasabah = loadNasabahCSV();
  loadRekeningCSV(daftarNasabah);
   List<Transaksi> antrianTransaksi = [];


  int pilihan;

  do {
    print("\n=== BANK MINI SEKOLAH ===");
    print("0. Keluar");
    print("1. Tambah Nasabah");
    print("2. Tampilkan Nasabah");
    print("3. Cari Nasabah");
    print("4. Urutkan Nama A-Z");
    print("5. Buat Rekening");
    print("6. Setor Tunai");
    print("7. Tarik Tunai");
    print("8. Riwayat Transaksi");
    print("9. Proses Antrian Transaksi");
    

    stdout.write("Pilih menu: ");
    pilihan = int.parse(stdin.readLineSync()!);

    switch (pilihan) {
      case 0:
        print("Program selesai.");
        break;
      
      case 1:
        tambahNasabah(daftarNasabah);
        break;

      case 2:
        tampilkanNasabah(daftarNasabah);
        break;

      case 3:
        cariNasabah(daftarNasabah);
        break;

      case 4:
        urutkanNamaAZ(daftarNasabah);
        break;

      case 5:
        buatRekening(daftarNasabah);
        break;

      case 6:
        setorTunai(
        daftarNasabah,
        antrianTransaksi,);
        break;
        
      case 7:
        tarikTunai(
        daftarNasabah,
        antrianTransaksi,);
        break;
        
      case 8:
        lihatRiwayatTransaksi(daftarNasabah);
        break;

      case 9:
        prosesAntrian(
        antrianTransaksi,
        daftarNasabah,
        );
        break;
       

      default:
        print("Menu tidak tersedia.");
    }
  } while (pilihan != 0);
}