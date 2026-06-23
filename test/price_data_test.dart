import 'package:flutter_test/flutter_test.dart';
import 'package:partscan/utils/price_data.dart';

void main() {
  test('PriceData returns range for known parts', () {
    expect(PriceData.getPriceRange('brake pad'), contains('DZD'));
    expect(PriceData.getPriceRange('battery'), contains('DZD'));
  });

  test('PriceData returns default range for unknown parts', () {
    expect(PriceData.getPriceRange('unknown xyz'), contains('DZD'));
  });
}
