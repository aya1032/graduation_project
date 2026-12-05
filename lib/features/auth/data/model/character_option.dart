class CharacterOption {
  const CharacterOption({
    required this.id,
    required this.number,
    required this.asset,
  });

  final String id;      // اللي بيتبعت للباك (اسم ثابت)
  final int number;     // اللي بيظهر في الـ UI (ترتيب)
  final String asset;   // مسار الصورة
}

// غيّري الأسماء والمسارات حسب شخصياتكم الأصلية
const characterOptions = [
  CharacterOption(id: 'cat',   number: 1, asset: 'assets/images/characters/cat.png'),
  CharacterOption(id: 'boy',  number: 2, asset: 'assets/images/characters/boy.png'),
  CharacterOption(id: 'girl',   number: 3, asset: 'assets/images/characters/girl.png'),
  CharacterOption(id: 'rabbit',  number: 4, asset: 'assets/images/characters/rabbit.png'),
  CharacterOption(id: 'Penguin', number: 5, asset: 'assets/images/characters/penguin.png'),
];

/// بترجّع مسار صورة الشخصية، أو null لو الـ id مش معروف
String? characterAssetById(String? id) {
  if (id == null) return null;
  for (final c in characterOptions) {
    if (c.id == id) return c.asset;
  }
  return null;
}