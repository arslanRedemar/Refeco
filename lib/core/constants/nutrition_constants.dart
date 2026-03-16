// 한국 성인 일일 권장 영양소 상수 (식품의약품안전처 기준)
class NutritionConstants {
  NutritionConstants._();

  // 에너지 (kcal) - 성인 평균
  static const double dailyCalories = 2000.0;

  // 다량 영양소
  static const double dailyCarbohydrates = 324.0; // g (총 에너지의 65%)
  static const double dailyProtein = 55.0; // g
  static const double dailyFat = 51.0; // g (총 에너지의 23%)
  static const double dailyFiber = 25.0; // g

  // 당류
  static const double dailySugar = 100.0; // g (총 에너지의 20% 이하 권고)

  // 지방 세부
  static const double dailySaturatedFat = 15.0; // g (총 에너지의 7% 이하)
  static const double dailyTransFat = 2.2; // g (총 에너지의 1% 이하)
  static const double dailyCholesterol = 300.0; // mg

  // 나트륨/칼륨
  static const double dailySodium = 2000.0; // mg (WHO 권고 2300mg 이하)
  static const double dailyPotassium = 3500.0; // mg

  // 칼슘/인
  static const double dailyCalcium = 800.0; // mg
  static const double dailyPhosphorus = 700.0; // mg
  static const double dailyMagnesium = 350.0; // mg

  // 철분/아연
  static const double dailyIron = 12.0; // mg
  static const double dailyZinc = 9.0; // mg

  // 비타민
  static const double dailyVitaminA = 800.0; // μg RAE
  static const double dailyVitaminD = 10.0; // μg
  static const double dailyVitaminE = 12.0; // mg α-TE
  static const double dailyVitaminK = 75.0; // μg
  static const double dailyVitaminC = 100.0; // mg
  static const double dailyVitaminB1 = 1.2; // mg (티아민)
  static const double dailyVitaminB2 = 1.4; // mg (리보플라빈)
  static const double dailyNiacin = 15.0; // mg NE
  static const double dailyVitaminB6 = 1.5; // mg
  static const double dailyFolate = 400.0; // μg DFE
  static const double dailyVitaminB12 = 2.4; // μg
  static const double dailyBiotin = 30.0; // μg
  static const double dailyPantothenicAcid = 5.0; // mg

  // 건강 상태별 제한 기준 (일일 상한)
  static const Map<String, Map<String, double>> healthRestrictions = {
    'hypertension': {
      'sodium': 1500.0, // 고혈압: 나트륨 1500mg 이하
    },
    'diabetes': {
      'sugar': 50.0, // 당뇨: 당류 50g 이하
      'carbohydrates': 250.0, // 당뇨: 탄수화물 250g 이하
    },
    'hyperlipidemia': {
      'saturatedFat': 10.0, // 고지혈증: 포화지방 10g 이하
      'cholesterol': 200.0, // 고지혈증: 콜레스테롤 200mg 이하
      'fat': 40.0, // 고지혈증: 총 지방 40g 이하
    },
    'kidney_disease': {
      'potassium': 2000.0, // 신장질환: 칼륨 2000mg 이하
      'phosphorus': 800.0, // 신장질환: 인 800mg 이하
      'sodium': 1500.0, // 신장질환: 나트륨 1500mg 이하
      'protein': 40.0, // 신장질환: 단백질 40g 이하
    },
    'anemia': {
      'iron': 18.0, // 빈혈: 철분 18mg 이상 권장 (최소)
    },
  };

  // 영양소 단위 맵
  static const Map<String, String> nutrientUnits = {
    'calories': 'kcal',
    'carbohydrates': 'g',
    'protein': 'g',
    'fat': 'g',
    'fiber': 'g',
    'sugar': 'g',
    'saturatedFat': 'g',
    'transFat': 'g',
    'cholesterol': 'mg',
    'sodium': 'mg',
    'potassium': 'mg',
    'calcium': 'mg',
    'phosphorus': 'mg',
    'magnesium': 'mg',
    'iron': 'mg',
    'zinc': 'mg',
    'vitaminA': 'μg',
    'vitaminD': 'μg',
    'vitaminC': 'mg',
    'vitaminB12': 'μg',
    'folate': 'μg',
  };

  // 영양소 한글명
  static const Map<String, String> nutrientNames = {
    'calories': '칼로리',
    'carbohydrates': '탄수화물',
    'protein': '단백질',
    'fat': '지방',
    'fiber': '식이섬유',
    'sugar': '당류',
    'saturatedFat': '포화지방',
    'transFat': '트랜스지방',
    'cholesterol': '콜레스테롤',
    'sodium': '나트륨',
    'potassium': '칼륨',
    'calcium': '칼슘',
    'phosphorus': '인',
    'magnesium': '마그네슘',
    'iron': '철분',
    'zinc': '아연',
    'vitaminA': '비타민 A',
    'vitaminD': '비타민 D',
    'vitaminC': '비타민 C',
    'vitaminB12': '비타민 B12',
    'folate': '엽산',
  };
}
