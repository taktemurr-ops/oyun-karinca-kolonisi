import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_karinca_kolonisi/oyun_karinca_kolonisi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(karincaKolonisiConfig.title.length, 33);
    expect(karincaKolonisiConfig.tagline.length, 33);
    for (final s in karincaKolonisiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(karincaKolonisiConfig.gameId, karincaKolonisiId);
    expect(karincaKolonisiRules.gameId, karincaKolonisiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(karincaKolonisiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: karincaKolonisiId, optionalMechanics: karincaKolonisiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(karincaKolonisiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
