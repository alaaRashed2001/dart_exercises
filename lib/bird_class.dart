import 'package:dart_exercises/Helpers/flyer_helper.dart';

class BirdClass {}

class Sparrow extends BirdClass with Flyer {}


// 'Flyer' can't be used on 'Airplane' because it doesn't extend 'BirdClass'
// class Airplane with Flyer {}

//?
// mixin Flyer on BirdClass
//هذا المكسن مسموح فقط للكلاسات اللي ترث من BirdClass

// لما حاولنا نستخدم Flyer مع Airplane، ما اشتغل لأنه Airplane ما يرث من BirdClass، وبالتالي ما يحقق شرط الـmixin.
//باستخدام on keyword أنا فرضت قيد على المكسن،
// بحيث فقط الكلاسات اللي ترث من BirdClass تقدر تستخدمه،
// ولأن Airplane ما بترث من BirdClass، فالمترجم منع استخدام المكسن