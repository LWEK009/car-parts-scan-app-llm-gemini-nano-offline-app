/// Hardcoded DZD price ranges for common vehicle parts in the Algerian market.
class PriceData {
  static const Map<String, List<int>> _ranges = {
    'brake pad': [2000, 5000],
    'brake disc': [3000, 8000],
    'air filter': [800, 2500],
    'oil filter': [500, 1500],
    'cabin filter': [600, 2000],
    'fuel filter': [800, 2500],
    'spark plug': [300, 1200],
    'battery': [8000, 25000],
    'alternator': [15000, 45000],
    'starter motor': [12000, 35000],
    'radiator': [10000, 30000],
    'water pump': [5000, 15000],
    'timing belt': [3000, 8000],
    'serpentine belt': [1500, 4000],
    'clutch': [8000, 20000],
    'clutch plate': [5000, 12000],
    'shock absorber': [4000, 12000],
    'strut': [5000, 14000],
    'headlight': [3000, 15000],
    'tail light': [2000, 8000],
    'side mirror': [2000, 8000],
    'windshield wiper': [500, 2000],
    'fuel pump': [8000, 20000],
    'thermostat': [1500, 4000],
    'wheel bearing': [2000, 6000],
    'cv joint': [4000, 10000],
    'exhaust pipe': [5000, 15000],
    'muffler': [4000, 12000],
    'catalytic converter': [15000, 50000],
    'oxygen sensor': [5000, 15000],
    'mass air flow sensor': [8000, 20000],
    'ignition coil': [3000, 8000],
    'door handle': [1500, 5000],
    'window regulator': [3000, 8000],
    'bumper': [8000, 25000],
    'fender': [5000, 15000],
    'hood': [10000, 30000],
    'trunk lid': [8000, 25000],
    'engine mount': [3000, 8000],
    'tie rod': [2000, 5000],
    'ball joint': [2000, 6000],
    'control arm': [5000, 15000],
    'drive shaft': [8000, 25000],
    'gearbox': [30000, 100000],
    'turbocharger': [25000, 80000],
  };

  /// Returns a formatted DZD price range string for a given part name.
  /// Matches by checking if the part name contains any known keyword.
  static String getPriceRange(String partNameEn) {
    final lower = partNameEn.toLowerCase();
    for (final entry in _ranges.entries) {
      if (lower.contains(entry.key)) {
        return '${_formatNumber(entry.value[0])} - ${_formatNumber(entry.value[1])} DZD';
      }
    }
    return '2,000 - 15,000 DZD';
  }

  static String _formatNumber(int n) {
    final s = n.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}
