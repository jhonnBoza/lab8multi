import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab8/app/currency_controller.dart';
import 'package:lab8/app/locale_controller.dart';
import 'package:lab8/main.dart';

Future<void> _doLogin(WidgetTester tester) async {
  await tester.pumpWidget(const Lab8App());
  await tester.pumpAndSettle();

  await tester.enterText(
    find.widgetWithText(TextFormField, 'Email'),
    'test@test.com',
  );
  await tester.enterText(
    find.widgetWithText(TextFormField, 'Contraseña'),
    '1234',
  );
  await tester.tap(find.widgetWithText(FilledButton, 'INGRESAR'));
  await tester.pump(const Duration(milliseconds: 700));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('La app inicia en LoginScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const Lab8App());
    await tester.pumpAndSettle();

    expect(find.text('Bienvenido'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Contraseña'), findsOneWidget);
  });

  testWidgets('Login válido navega al MENÚ con sus 4 opciones',
      (WidgetTester tester) async {
    await _doLogin(tester);

    expect(find.text('MENÚ'), findsWidgets);
    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Perfil'), findsOneWidget);
    expect(find.text('Ajustes'), findsWidgets);
    expect(find.text('Cerrar sesión'), findsOneWidget);
  });

  testWidgets('Inicio abre la lista de Items vacía con FAB',
      (WidgetTester tester) async {
    await _doLogin(tester);

    await tester.tap(find.text('Inicio'));
    await tester.pumpAndSettle();

    expect(find.text('Items'), findsWidgets);
    expect(find.text('Aún no hay productos'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });

  testWidgets(
      'Flujo completo: registrar producto desde Items y verlo en la lista',
      (WidgetTester tester) async {
    await _doLogin(tester);

    await tester.tap(find.text('Inicio'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text('Registro de productos'), findsWidgets);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre del producto'),
      'Laptop',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Precio'),
      '1500.50',
    );

    final saveButton = find.widgetWithText(FilledButton, 'GUARDAR');
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Items'), findsWidgets);
    expect(find.text('Laptop'), findsOneWidget);
    expect(find.text('\$1500.50'), findsOneWidget);
  });

  testWidgets('Cerrar sesión regresa a LoginScreen',
      (WidgetTester tester) async {
    await _doLogin(tester);

    await tester.tap(find.text('Cerrar sesión'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(TextFormField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Contraseña'), findsOneWidget);
  });

  testWidgets('Dark mode toggle cambia el ThemeMode',
      (WidgetTester tester) async {
    await _doLogin(tester);

    await tester.tap(find.text('Ajustes').first);
    await tester.pumpAndSettle();

    final switchFinder = find.byType(SwitchListTile);
    expect(switchFinder, findsOneWidget);

    final initial = tester.widget<SwitchListTile>(switchFinder).value;

    await tester.tap(switchFinder);
    await tester.pumpAndSettle();

    final after = tester.widget<SwitchListTile>(switchFinder).value;
    expect(after, !initial);
  });

  test('LocaleController cambia el idioma correctamente', () {
    LocaleController.setLanguage('es');
    expect(LocaleController.current.code, 'es');
    expect(LocaleController.current.label, 'Español');

    LocaleController.setLanguage('en');
    expect(LocaleController.current.code, 'en');
    expect(LocaleController.current.label, 'English');

    LocaleController.setLanguage('pt');
    expect(LocaleController.current.code, 'pt');
    expect(LocaleController.current.label, 'Português');

    LocaleController.setLanguage('es');
  });

  test('CurrencyController cambia y formatea correctamente', () {
    CurrencyController.setCurrency('USD');
    expect(CurrencyController.current.value.symbol, r'$');
    expect(CurrencyController.format(1500.5), r'$1500.50');

    CurrencyController.setCurrency('EUR');
    expect(CurrencyController.current.value.symbol, '€');
    expect(CurrencyController.format(1500.5), '€1500.50');

    CurrencyController.setCurrency('PEN');
    expect(CurrencyController.current.value.symbol, 'S/');
    expect(CurrencyController.format(1500.5), 'S/1500.50');

    CurrencyController.setCurrency('USD');
  });
}
