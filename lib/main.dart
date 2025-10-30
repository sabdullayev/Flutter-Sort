import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

// ================== Product Model =====================
class ProductEntity {
  final String title;
  final int price;
  final String imageUrl;
  final String amount;

  const ProductEntity({
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.amount,
  });
}

// ================== Sample Data =====================
final dataForStudents = <ProductEntity>[
  ProductEntity(
    title: 'Сыр PRESIDENT Camembert',
    price: 379,
    amount: '1 шт',
    imageUrl:
        'https://cdn.pixabay.com/photo/2017/06/14/22/21/cheese-2406912_1280.jpg',
  ),
  ProductEntity(
    title: 'Манго спелое, Египет, весовое',
    price: 199,
    amount: '0.95 кг',
    imageUrl:
        'https://cdn.pixabay.com/photo/2016/03/05/19/02/mango-1239290_1280.jpg',
  ),
  ProductEntity(
    title: 'Мука рисовая Aroy-D, 400 г',
    price: 258,
    amount: '1 шт',
    imageUrl:
        'https://cdn.pixabay.com/photo/2017/03/07/20/33/flour-2124843_1280.jpg',
  ),
  ProductEntity(
    title: 'Капсулы для стирки BIMAX 100 пятен, 12шт',
    price: 858,
    amount: '1 шт',
    imageUrl:
        'https://cdn.pixabay.com/photo/2017/01/04/19/45/washing-powder-1954387_1280.jpg',
  ),
];

// ================== Main Page =====================
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 3; // default selected (Личное)
  int _appliedSort =
      0; // 0 = Без сортировки, 1=name A→Z, 2=name Z→A, 3=price ↑, 4=price ↓, 5=type A→Z, 6=type Z→A

  @override
  Widget build(BuildContext context) {
    // compute displayed products according to applied sort
    final displayedProducts = List<ProductEntity>.from(dataForStudents);
    switch (_appliedSort) {
      case 1:
        displayedProducts.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 2:
        displayedProducts.sort((a, b) => b.title.compareTo(a.title));
        break;
      case 3:
        displayedProducts.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 4:
        displayedProducts.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 5:
        displayedProducts.sort((a, b) => a.amount.compareTo(b.amount));
        break;
      case 6:
        displayedProducts.sort((a, b) => b.amount.compareTo(a.amount));
        break;
      case 0:
      default:
        // no sorting
        break;
    }

    return Scaffold(
      backgroundColor: Colors.white,

      // ===== AppBar =====
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        automaticallyImplyLeading: false,
        toolbarHeight: 64,
        leadingWidth: 56,
        leading: IconButton(
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 56, minHeight: 56),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Чек №56',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: Colors.black,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 2),
            Text(
              '24.02.23 в 12:23',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Colors.grey,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),

      // ===== Body =====
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          // 0: Каталог (placeholder)
          SafeArea(
            child: Center(
              child: Text(
                'Каталог — пока не реализовано',
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
          ),
          // 1: Поиск (placeholder)
          SafeArea(
            child: Center(
              child: Text(
                'Поиск — пока не реализовано',
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
          ),
          // 2: Корзина (placeholder)
          SafeArea(
            child: Center(
              child: Text(
                'Корзина — пока не реализовано',
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
          ),
          // 3: Личное / чек (the existing content)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Заголовок и фильтр
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Список покупок',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () async {
                            int tempSelected =
                                _appliedSort; // keep current applied as initial
                            final result = await showModalBottomSheet<int>(
                              context: context,
                              backgroundColor: Colors.white,
                              isScrollControlled: true,
                              elevation: 5,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                              ),
                              builder: (context) {
                                return StatefulBuilder(
                                  builder: (context, setModalState) {
                                    return Padding(
                                      padding: EdgeInsets.only(
                                        left: 20,
                                        right: 20,
                                        top: 16,
                                        bottom:
                                            MediaQuery.of(
                                              context,
                                            ).viewInsets.bottom +
                                            20,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // header
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Text(
                                                'Сортировка',
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              IconButton(
                                                onPressed: () =>
                                                    Navigator.of(context).pop(),
                                                icon: const Icon(Icons.close),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),

                                          // Без сортировки
                                          RadioListTile<int>(
                                            value: 0,
                                            groupValue: tempSelected,
                                            activeColor: Colors.green,
                                            title: const Text('Без сортировки'),
                                            onChanged: (v) => setModalState(
                                              () => tempSelected = v ?? 0,
                                            ),
                                          ),
                                          const Divider(),

                                          // По имени
                                          const Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 6,
                                            ),
                                            child: Text(
                                              'По имени',
                                              style: TextStyle(
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          RadioListTile<int>(
                                            value: 1,
                                            groupValue: tempSelected,
                                            activeColor: Colors.green,
                                            title: const Text(
                                              'По имени от A до Я',
                                            ),
                                            onChanged: (v) => setModalState(
                                              () => tempSelected = v ?? 0,
                                            ),
                                          ),
                                          RadioListTile<int>(
                                            value: 2,
                                            groupValue: tempSelected,
                                            activeColor: Colors.green,
                                            title: const Text(
                                              'По имени от Я до A',
                                            ),
                                            onChanged: (v) => setModalState(
                                              () => tempSelected = v ?? 0,
                                            ),
                                          ),
                                          const Divider(),

                                          // По цене
                                          const Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 6,
                                            ),
                                            child: Text(
                                              'По цене',
                                              style: TextStyle(
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          RadioListTile<int>(
                                            value: 3,
                                            groupValue: tempSelected,
                                            activeColor: Colors.green,
                                            title: const Text('По возрастанию'),
                                            onChanged: (v) => setModalState(
                                              () => tempSelected = v ?? 0,
                                            ),
                                          ),
                                          RadioListTile<int>(
                                            value: 4,
                                            groupValue: tempSelected,
                                            activeColor: Colors.green,
                                            title: const Text('По убыванию'),
                                            onChanged: (v) => setModalState(
                                              () => tempSelected = v ?? 0,
                                            ),
                                          ),
                                          const Divider(),

                                          // По типу
                                          const Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 6,
                                            ),
                                            child: Text(
                                              'По типу',
                                              style: TextStyle(
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),
                                          RadioListTile<int>(
                                            value: 5,
                                            groupValue: tempSelected,
                                            activeColor: Colors.green,
                                            title: const Text(
                                              'По типу от A до Я',
                                            ),
                                            onChanged: (v) => setModalState(
                                              () => tempSelected = v ?? 0,
                                            ),
                                          ),
                                          RadioListTile<int>(
                                            value: 6,
                                            groupValue: tempSelected,
                                            activeColor: Colors.green,
                                            title: const Text(
                                              'По типу от Я до A',
                                            ),
                                            onChanged: (v) => setModalState(
                                              () => tempSelected = v ?? 0,
                                            ),
                                          ),

                                          const SizedBox(height: 12),
                                          // Готово button
                                          SizedBox(
                                            width: double.infinity,
                                            child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.green,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 14,
                                                    ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                              ),
                                              onPressed: () => Navigator.of(
                                                context,
                                              ).pop(tempSelected),
                                              child: const Text(
                                                'Готово',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            );

                            if (result != null) {
                              setState(() => _appliedSort = result);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Сортировка применена'),
                                ),
                              );
                            }
                          },
                          icon: const Icon(Icons.filter_list),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // products list + card (scrollable)
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        ...displayedProducts.map(
                          (p) => Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 3,
                                  offset: Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    p.imageUrl,
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Container(
                                              width: 100,
                                              height: 100,
                                              color: Colors.grey[300],
                                              alignment: Alignment.center,
                                              child: const Icon(
                                                Icons.broken_image,
                                                color: Colors.grey,
                                              ),
                                            ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.title,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 45),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            p.amount,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.black,
                                            ),
                                          ),

                                          Text(
                                            '${p.price} руб',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                              ],
                            ),
                          ),
                        ),

                        // "В вашей покупке" card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'В вашей покупке',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2B2A4A),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${displayedProducts.length} товаров',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${displayedProducts.fold<int>(0, (prev, p) => prev + p.price)} руб',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Expanded(
                                    child: Text(
                                      'Скидка 5%',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '-${((displayedProducts.fold<int>(0, (prev, p) => prev + p.price) * 5) / 100).round()} руб',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Divider(
                                height: 1,
                                color: Color(0xFFE9E9EE),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const Text(
                                    'Итого',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '${displayedProducts.fold<int>(0, (prev, p) => prev + p.price) - ((displayedProducts.fold<int>(0, (prev, p) => prev + p.price) * 5) / 100).round()} руб',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // move footer to bottomNavigationBar so it's fixed
      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey[300]!)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(4, (i) {
              final labels = ['Каталог', 'Поиск', 'Корзина', 'Личное'];
              final icons = [
                Icons.menu_book_outlined,
                Icons.search,
                Icons.shopping_cart_outlined,
                Icons.person,
              ];
              final isSelected = _selectedIndex == i;
              return InkWell(
                borderRadius: BorderRadius.circular(6),
                onTap: () {
                  // only change the selected index so footer stays visible and body switches
                  setState(() => _selectedIndex = i);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icons[i],
                        color: isSelected ? Colors.green : Colors.grey,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        labels[i],
                        style: TextStyle(
                          fontSize: 12,
                          color: isSelected ? Colors.green : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// Simple placeholder page shown after tapping footer icons
class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Center(
        child: Text(
          'Qolgani hali qilinmagan',
          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
        ),
      ),
    );
  }
}
