import 'package:get/get.dart';
import 'package:food_delivery_order/model/food_model.dart';
import 'package:food_delivery_order/view/page/detail.dart';
import 'package:url_launcher/url_launcher.dart';

class FoodController extends GetxController {

  List<FoodModal> itemList = itemfood;

  void openDetailsPage(FoodModal item) {
    Get.to(() => DetailPage(item: item));
  }

  void launchWhatsApp(String food) async {
    var contact = '+621262382';
    var url = 'whatsapp://send?phone=$contact&text=CIHUYYY $food';
    try {
      await launchUrl(Uri.parse(url));
    } catch (e) {
      print('WhatsApp is not installed');
    }
  }
}
