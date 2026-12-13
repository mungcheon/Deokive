enum HomeCosmetic {
  ripple(200, true),
  aurora(400, true),
  halo(150, false),
  doubleRing(300, false);

  const HomeCosmetic(this.cost, this.isSkin);

  final int cost;
  final bool isSkin;
}

class HomeProfile {
  static const slotCount = 6;

  const HomeProfile({
    this.slots = const [null, null, null, null, null, null],
    this.unlocked = const {},
    this.skin,
    this.frame,
    this.favoriteGenre,
  });

  final List<String?> slots;
  final Set<HomeCosmetic> unlocked;
  final HomeCosmetic? skin;
  final HomeCosmetic? frame;
  final String? favoriteGenre;

  int get spent => unlocked.fold(0, (sum, cosmetic) => sum + cosmetic.cost);

  HomeProfile withSlots(List<String?> value) => HomeProfile(
        slots: List.unmodifiable(value),
        unlocked: unlocked,
        skin: skin,
        frame: frame,
        favoriteGenre: favoriteGenre,
      );

  HomeProfile withFavoriteGenre(String? value) => HomeProfile(
        slots: slots,
        unlocked: unlocked,
        skin: skin,
        frame: frame,
        favoriteGenre: value,
      );

  HomeProfile apply(HomeCosmetic? value, {required bool skinSlot}) =>
      HomeProfile(
        slots: slots,
        unlocked:
            value == null ? unlocked : Set.unmodifiable({...unlocked, value}),
        skin: skinSlot ? value : skin,
        frame: skinSlot ? frame : value,
        favoriteGenre: favoriteGenre,
      );

  Map<String, dynamic> toJson() => {
        'slots': slots,
        'unlocked': unlocked.map((option) => option.name).toList(),
        'skin': skin?.name,
        'frame': frame?.name,
        'genre': favoriteGenre,
      };

  factory HomeProfile.fromJson(Object? raw) {
    if (raw is! Map) return const HomeProfile();
    final ids = raw['slots'];
    final used = <String>{};
    final unlocks = raw['unlocked'];
    final unlocked = HomeCosmetic.values
        .where(
          (option) => unlocks is List && unlocks.contains(option.name),
        )
        .toSet();
    HomeCosmetic? selected(Object? name, bool skinSlot) => unlocked
        .where((option) => option.isSkin == skinSlot && option.name == name)
        .firstOrNull;
    return HomeProfile(
      slots: List.unmodifiable(List<String?>.generate(slotCount, (index) {
        final id = ids is List && index < ids.length ? ids[index] : null;
        return id is String && id.isNotEmpty && used.add(id) ? id : null;
      })),
      unlocked: Set.unmodifiable(unlocked),
      skin: selected(raw['skin'], true),
      frame: selected(raw['frame'], false),
      favoriteGenre: raw['genre'] is String ? raw['genre'] as String : null,
    );
  }
}
