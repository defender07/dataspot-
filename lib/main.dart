import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/product_model.dart';
import 'repository/product_repository.dart';
import 'bloc/product_bloc.dart';
import 'bloc/product_event.dart';
import 'views/product_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(DimensionsAdapter());
  Hive.registerAdapter(ReviewAdapter());

  await Hive.openBox<Product>('productsBox');

  final repository = ProductRepository();

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final ProductRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductBloc(repository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Products App',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const ProductListPage(),
      ),
    );
  }
}
