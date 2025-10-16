import 'package:faker/faker.dart';
import 'package:pocketbase/pocketbase.dart';

Future<void> main() async {
  final pb = PocketBase('http://127.0.0.1:8090');
  final faker = Faker();

  // --- 🔽 ส่วนที่เพิ่มเข้ามา 🔽 ---
  // 1. สร้างรายการ URL รูปภาพที่เราต้องการสุ่ม
  final imageUrls = [
    'https://images.pexels.com/photos/1639562/pexels-photo-1639562.jpeg', // Hamburger
    'https://images.pexels.com/photos/13394633/pexels-photo-13394633.jpeg', // Banoffee pie
    'https://images.pexels.com/photos/12338605/pexels-photo-12338605.jpeg', // Tom yum
    'https://images.pexels.com/photos/1052189/pexels-photo-1052189.jpeg', // Sushi
    'https://images.pexels.com/photos/13012975/pexels-photo-13012975.jpeg', // Trifle
    'https://www.justamumnz.com/wp-content/uploads/2019/07/Bacon-Egg-Pie-5.jpg', // Bacon pie
    'https://images.pexels.com/photos/8963544/pexels-photo-8963544.jpeg', // Banana cream pie
    'https://images.pexels.com/photos/674574/pexels-photo-674574.jpeg', // Massaman curry
    'https://images.pexels.com/photos/2846337/pexels-photo-2846337.jpeg', // Sundae
    'https://images.pexels.com/photos/5946639/pexels-photo-5946639.jpeg', // Butter chicken
    'https://images.pexels.com/photos/376464/pexels-photo-376464.jpeg', // Strawberry pie
    'https://images.pexels.com/photos/5938/food-salad-healthy-lunch.jpg', // Waldorf salad
    'https://images.pexels.com/photos/12842261/pexels-photo-12842261.jpeg', // Risotto
  ];
  // --- 🔼 สิ้นสุดส่วนที่เพิ่มเข้ามา 🔼 ---

  try {
    print('Authenticating...');
    await pb.collection('users').authWithPassword(
          'test@email.com',
          '12345678',
        );
    print('Authentication successful!');

    print('Start populating data...');
    for (int i = 0; i < 20; i++) {
      final body = <String, dynamic>{
        "name": faker.food.dish(),
        "description": faker.lorem.sentence(),
        "price": faker.randomGenerator.decimal(scale: 25, min: 5),

        // --- 🔽 ส่วนที่เพิ่มเข้ามา 🔽 ---
        // 2. สุ่มเลือก URL จากรายการที่เราสร้างไว้
        "image_url": faker.randomGenerator.element(imageUrls),
        // --- 🔼 สิ้นสุดส่วนที่เพิ่มเข้ามา 🔼 ---
      };

      await pb.collection('products').create(body: body);
      print('Created product: ${body['name']}');
    }
    print('Data population completed! ✅');
  } catch (e) {
    print('An error occurred: $e');
  }
}