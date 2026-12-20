import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'core/routes/app_router.dart';
import 'core/services/link_service.dart';
import 'core/services/whatsapp_service.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/category_repository.dart';
import 'data/repositories/enquiry_repository.dart';
import 'data/repositories/product_repository.dart';
import 'providers/category_provider.dart';
import 'providers/contact_provider.dart';
import 'providers/product_provider.dart';

class AxoraApp extends StatefulWidget {
  const AxoraApp({super.key});

  @override
  State<AxoraApp> createState() => _AxoraAppState();
}

class _AxoraAppState extends State<AxoraApp> {
  // Created once so hot reload / rebuilds never reset navigation state.
  late final GoRouter _router = AppRouter.create();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<WhatsAppService>(
          create: (_) => const WhatsAppService(
            phoneNumber: AppConstants.whatsAppNumber,
          ),
        ),
        Provider<LinkService>(create: (_) => const LinkService()),
        ChangeNotifierProvider<ProductProvider>(
          create: (_) =>
              ProductProvider(const DemoProductRepository())..loadProducts(),
        ),
        ChangeNotifierProxyProvider<ProductProvider, CategoryProvider>(
          create: (_) => CategoryProvider(const DemoCategoryRepository())
            ..loadCategories(),
          update: (_, products, categories) =>
              categories!..updateProducts(products.products),
        ),
        ChangeNotifierProvider<ContactProvider>(
          create: (_) => ContactProvider(const DemoEnquiryRepository()),
        ),
      ],
      child: MaterialApp.router(
        title: AppConstants.companyName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        routerConfig: _router,
      ),
    );
  }
}
