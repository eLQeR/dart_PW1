import 'package:test/test.dart';
import 'package:lab1_dart/calculator.dart';

void main() {
  group('Task 1 - Control Example', () {
    final input = Task1Input(hp: 1.9, cp: 21.1, sp: 2.60, np: 0.20, op: 7.10, wp: 53.0, ap: 14.1);
    final result = calcTask1(input);

    test('validation passes', () => expect(input.validate(), isNull));
    test('KPC ≈ 2.13', () => expect(result.kpc, closeTo(2.1277, 0.01)));
    test('KPG ≈ 3.04', () => expect(result.kpg, closeTo(3.04, 0.01)));
    test('QRN ≈ 7295.3 kJ/kg', () => expect(result.qrnKj, closeTo(7295.3, 2.0)));
    test('Qdi ≈ 18.34', () => expect(result.qdi, closeTo(18.34, 0.1)));
    test('Qdafi ≈ 26.2', () => expect(result.qdafi, closeTo(26.2, 0.3)));
    test('Dry sum ≈ 100%', () {
      final sum = result.hc + result.cc + result.sc + result.nc + result.oc + result.ac;
      expect(sum, closeTo(100.0, 0.5));
    });
    test('Combustible sum ≈ 100%', () {
      final sum = result.hg + result.cg + result.sg + result.ng + result.og;
      expect(sum, closeTo(100.0, 0.5));
    });
  });

  group('Task 2 - Control Example', () {
    final input = Task2Input(cg: 85.50, hg: 11.20, og: 0.80, sg: 2.50, qdafi: 40.40, wr: 2.00, ad: 0.15, v: 333.3);
    final result = calcTask2(input);

    test('validation passes', () => expect(input.validate(), isNull));
    test('CR ≈ 83.66', () => expect(result.cr, closeTo(83.66, 0.1)));
    test('HR ≈ 10.96', () => expect(result.hr, closeTo(10.96, 0.1)));
    test('SR ≈ 2.45', () => expect(result.sr, closeTo(2.45, 0.05)));
    test('AR ≈ 0.15', () => expect(result.ar, closeTo(0.147, 0.01)));
    test('VR ≈ 326.63', () => expect(result.vr, closeTo(326.63, 0.5)));
    test('Qri ≈ 39.48', () => expect(result.qri, closeTo(39.48, 0.1)));
  });

  group('Variant 2', () {
    final input = Task1Input(hp: 4.2, cp: 62.1, sp: 3.30, np: 1.20, op: 6.40, wp: 7.0, ap: 15.8);
    test('validation passes', () => expect(input.validate(), isNull));
    test('QRN > 0', () => expect(calcTask1(input).qrnKj, greaterThan(0)));
  });

  group('Validation', () {
    test('negative HP', () => expect(
      Task1Input(hp: -1, cp: 21, sp: 2, np: 0, op: 7, wp: 53, ap: 14).validate(), isNotNull));
    test('WP=100', () => expect(
      Task1Input(hp: 0, cp: 0, sp: 0, np: 0, op: 0, wp: 100, ap: 0).validate(), isNotNull));
    test('WP+AP=100', () => expect(
      Task1Input(hp: 0, cp: 0, sp: 0, np: 0, op: 0, wp: 50, ap: 50).validate(), isNotNull));
  });
}
