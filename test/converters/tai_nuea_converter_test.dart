import 'package:shan_lang_tools_dart/converters/tai_nuea_converter.dart';
import 'package:test/test.dart';

void main() {
  test1();
  test2();
  test3();
  test4();
}

void test1() {
  test("Test1", () {
    expect(TaiNueaConverter.shn2tdd("မႂ်ႇသုင်မိူင်းတႆး"), "ᥛᥬᥱᥔᥧᥒᥴᥛᥫᥒᥰᥖᥭᥰ");
  });
}

void test3() {
  test("Test3", () {
    expect(TaiNueaConverter.tdd2shn("ᥓᥣᥭᥰᥔᥦᥒᥴᥛᥫᥒᥰᥗᥧᥢᥰ ᥖᥤᥲᥕᥧᥱ ᥖᥨᥒᥱᥝᥥᥒᥰᥛᥧᥱᥓᥥ"), "ၸၢႆးသႅင်မိူင်းထုၼ်း တီႈယူႇ တူင်ႇဝဵင်းမူႇၸေႊ");
  });
}
void test4() {
  test("Test4", () {
    expect(TaiNueaConverter.tdd2shn("ᥚᥦᥢᥱᥐᥨᥢᥴ ᥟᥛᥱᥘᥤᥴᥟᥝᥴᥐᥧᥙᥰᥔᥫᥲ ᥐᥨᥢᥰᥒᥫᥲ ᥟᥛᥱᥘᥤᥴᥙᥢᥴᥕᥤᥙᥰᥒᥪᥢᥰᥢᥛᥴ"), "ၽႅၼ်ႇၵူၼ် ဢမ်ႇလီဢဝ်ၵုပ်းသိူဝ်ႈ ၵူၼ်းငိူဝ်ႈ ဢမ်ႇလီပၼ်ယိပ်းငိုၼ်းၼမ်");
  });
}

void test2() {
  test("Test2", () {
    expect(
      TaiNueaConverter.shn2tdd(
        "မႂ်ႇသုင်မိူင်းတႆးတီႈၼိူဝ်လင်ၸၢင်ႉၼၼ်ႉ သႂ်ႇပွင်သေ ၸၢင်ႉၼႆႉ ဢဝ်ႁဵတ်းၶိူင်ႈၶီႇၵူၼ်းႁဝ်းယဝ်ႉ။ ၵူၼ်းၵုမ်းၸၢင်ႉတႄႉ ၶီႇတီႈၼိူဝ်ၶေႃးၸၢင်ႉသေ ႁေႃႈၸၢင်ႈ။",
      ),
      "ᥛᥬᥱᥔᥧᥒᥴᥛᥫᥒᥰᥖᥭᥰᥖᥤᥲᥢᥫᥴᥘᥒᥴᥓᥣᥒᥳᥢᥢᥳ ᥔᥬᥱᥙᥩᥒᥴᥔᥥᥴ ᥓᥣᥒᥳᥢᥭᥳ ᥟᥝᥴᥞᥥᥖᥰᥑᥫᥒᥲᥑᥤᥱᥐᥨᥢᥰᥞᥝᥰᥕᥝᥳ။ ᥐᥨᥢᥰᥐᥧᥛᥰᥓᥣᥒᥳᥖᥦᥳ ᥑᥤᥱᥖᥤᥲᥢᥫᥴᥑᥩᥰᥓᥣᥒᥳᥔᥥᥴ ᥞᥩᥲᥓᥣᥒᥲ။",
    );
  });
}
