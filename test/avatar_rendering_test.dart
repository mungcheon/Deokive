import 'package:deokive/theme/deokive_palette.dart';
import 'package:deokive/widgets/deokive_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('outfit color is independent and accessories stay above hair',
      (tester) async {
    const palette = DeokivePalette(
      primary: Colors.pink,
      accent: Colors.purple,
      background: Colors.white,
      text: Colors.black,
      softSurface: Colors.white,
    );
    await tester.pumpWidget(const MaterialApp(
      home: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: DeokiveAvatar(
            palette: palette,
            padding: EdgeInsets.zero,
            bodyType: 0,
            backgroundType: -1,
            hairStyle: 0,
            hairColorIndex: -1,
            accentColorIndex: -1,
            outfitColorIndex: 1,
            skinToneIndex: -1,
            hasHat: true,
            hasCape: false,
            hasHandheld: false,
            hasBackRibbon: true,
          ),
        ),
      ),
    ));

    String assetName(Image image) => (image.image as AssetImage).assetName;
    expect(tester.widgetList<Image>(find.byType(Image)).map(assetName), [
      'assets/avatar/layers/masculine_body.png',
      'assets/avatar/layers/masculine_outfit.png',
      deokiveAvatarHairAssets.first,
      deokiveAvatarAccessoryAssets[3],
      deokiveAvatarAccessoryAssets.first,
    ]);
    final tint = tester.widget<ColorFiltered>(find.byType(ColorFiltered));
    expect(assetName(tint.child! as Image),
        'assets/avatar/layers/masculine_outfit.png');
  });
}
