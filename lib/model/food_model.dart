import 'package:food_delivery_order/config/app_asset.dart';

class FoodModal {
  final String img;
  final String nama;
  final String harga;
  final String ratting;
  final String deskripsi;

  FoodModal({
    required this.img,
    required this.nama,
    required this.harga,
    required this.ratting,
    required this.deskripsi,
  });
}

// ✅ Data dummy
final List<FoodModal> itemfood = [
  FoodModal(
    img: AppAssets.food1,
    nama: 'Makanan 1',
    harga: 'Rp.5000',
    ratting: '4.5',
    deskripsi: 'Deskripsi makanan 1',
  ),
  FoodModal(
    img: AppAssets.food2,
    nama: 'Makanan 2',
    harga: 'Rp.6000',
    ratting: '4.6',
    deskripsi: 'Deskripsi makanan 2',
  ),
  FoodModal(
    img: AppAssets.food3,
    nama: 'Makanan 3',
    harga: 'Rp.7000',
    ratting: '4.8',
    deskripsi: 'Deskripsi makanan 3',
  ),
  FoodModal(
    img: AppAssets.food3,
    nama: 'Makanan 3',
    harga: 'Rp.7000',
    ratting: '4.8',
    deskripsi: 'Deskripsi makanan 3',
  ),
  FoodModal(
    img: AppAssets.food3,
    nama: 'Makanan 3',
    harga: 'Rp.7000',
    ratting: '4.8',
    deskripsi: 'Deskripsi makanan 3',
  ),
  FoodModal(
    img: AppAssets.food3,
    nama: 'Makanan 3',
    harga: 'Rp.7000',
    ratting: '4.8',
    deskripsi: 'Deskripsi makanan 3',
  ),
];
