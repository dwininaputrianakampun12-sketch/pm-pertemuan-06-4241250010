
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:katalog_oleh_oleh/main.dart';
import 'package:katalog_oleh_oleh/keranjang_cubit.dart';

void main() {
  testWidgets('Membuka detail produk dari katalog',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => KeranjangCubit(),
        child: const KatalogApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Kopi Sidikalang'), findsOneWidget);
  });
}
