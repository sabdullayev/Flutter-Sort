class ProductEntity {
  final String title;       // Название товара
  final int price;          // Цена в копейках
  final Category category;  // Категория
  final String imageUrl;    // Ссылка на изображение
  final Amount amount;      // Количество (Grams или Quantity)
  final double sale;        // Скидка в процентах

  ProductEntity({
    required this.title,
    required this.price,
    required this.category,
    required this.imageUrl,
    required this.amount,
    this.sale = 0,
  });
}

sealed class Amount {
  int get value;
}

class Grams implements Amount {
  @override
  final int value;
  Grams(this.value);
}

class Quantity implements Amount {
  @override
  final int value;
  Quantity(this.value);
}

enum Category {
  food('Продукты питания'),
  tech('Технологичные товары'),
  care('Уход'),
  drinks('Напитки'),
  drugs('Медикаменты');

  final String name;
  const Category(this.name);
}
