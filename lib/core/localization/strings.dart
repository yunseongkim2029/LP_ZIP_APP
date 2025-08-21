import 'package:flutter/widgets.dart';
import 'package:lp_zip_app/core/localization/language_provider.dart';
import 'package:provider/provider.dart';

/// Lightweight string localization without codegen.
/// Default language: Korean (ko). Toggle at runtime to English (en).
class Strings {
  final bool isKo;
  Strings._(this.isKo);

  static Strings of(BuildContext context) {
    final code = context.watch<LanguageProvider>().locale.languageCode;
    return Strings._(code == 'ko');
  }

  String get appName => 'LP Zip';

  // Navigation
  String get navHome => isKo ? '홈' : 'Home';
  String get navMap => isKo ? '지도' : 'Map';
  String get navMy => isKo ? '마이' : 'My';

  // Splash / Login
  String get splashSlogan => isKo ? '쉽고 빠르고 간편한\n우리 동네 LPG 확인' : 'Easy, fast, simple\nCheck LPG near you';
  String get loginSubtitle => isKo ? 'SNS 계정으로 간편하게 시작해 보세요.' : 'Start easily with your SNS account.';
  String get loginStartKakao => isKo ? 'Kakao로 시작하기' : 'Start with Kakao';
  String get loginStartNaver => isKo ? '네이버로 시작하기' : 'Start with Naver';
  String get loginStartGoogle => isKo ? 'Google로 시작하기' : 'Start with Google';
  String get loginStartApple => isKo ? 'Apple로 시작하기' : 'Start with Apple';
  String get loginGoogleFailed => isKo ? '구글 로그인에 실패했거나 취소되었습니다.' : 'Google sign-in failed or was cancelled.';

  // My Page
  String get myPageTitle => isKo ? '마이페이지' : 'My Page';
  String get sectionAccount => isKo ? '계정' : 'Account';
  String get sectionSettings => isKo ? '설정' : 'Settings';
  String get sectionSupport => isKo ? '고객지원' : 'Support';
  String get accountInfo => isKo ? '계정 정보' : 'Account Info';
  String get privacyPolicy => isKo ? '개인정보 처리방침' : 'Privacy Policy';
  String get householdType => isKo ? '집 유형' : 'Household Type';
  String get priceChangeAlert => isKo ? '가격 변동 알림' : 'Price Change Alert';
  String get billReminderAlert => isKo ? '고지서 리마인더 알림' : 'Bill Reminder Alert';
  String get customerCenter => isKo ? '고객센터' : 'Customer Center';
  String get aboutApp => isKo ? '앱 정보' : 'About App';
  String versionLabel(String version) => isKo ? '버전 $version' : 'Version $version';
  String get language => isKo ? '언어' : 'Language';
  String get toggle => isKo ? '전환' : 'Toggle';
  String get save => isKo ? '저장하기' : 'Save';
  String get next => isKo ? '다음' : 'Next';
  String get signupComplete => isKo ? '회원가입 완료' : 'Complete Sign Up';

  // Home
  String get registerBillCta => isKo ? '고지서를 등록하고\n다른 집 가격 확인하기' : 'Register your bill\nCheck other home prices';
  String get register => isKo ? '등록하기' : 'Register';
  String get nearLpgPrices => isKo ? '내 주변 LPG 가격' : 'Nearby LPG Prices';
  String get myHome => isKo ? '우리집' : 'My Home';
  String get lpgCompany => isKo ? 'LPG 회사' : 'LPG Company';
  String get neighborHome => isKo ? '이웃집' : 'Neighbor Home';
  String get nearbyApartment => isKo ? '근처 아파트' : 'Nearby Apartment';

  // Address
  String get addressRegisterTitle => isKo ? '집 주소 등록' : 'Register Home Address';
  String get addressInputLabel => isKo ? '집 주소를 입력해주세요' : 'Enter your home address';
  String get confirm => isKo ? '확인' : 'Confirm';

  // Bill Upload
  String get billUploadTitle => isKo ? '고지서 업로드' : 'Bill Upload';
  String get billEnterInfo => isKo ? '고지서 정보를 입력해주세요' : 'Enter your bill information';
  String get billBillingMonth => isKo ? '청구월 (예: 2024-07)' : 'Billing Month (e.g., 2024-07)';
  String get billTotalUsage => isKo ? '총 사용량 (숫자만)' : 'Total Usage (number only)';
  String get billAmount => isKo ? '청구 금액 (숫자만)' : 'Bill Amount (number only)';
  String get billHouseholdType => isKo ? '가구 유형 (예: 4인 가구)' : 'Household Type (e.g., 4-person household)';
  String get billProvider => isKo ? 'LPG 공급사' : 'LPG Provider';
  String get billUploadButton => isKo ? '업로드' : 'Upload Bill';
  String get backToHome => isKo ? '홈으로' : 'Back to Home';
  String get billUploadSuccess => isKo ? '고지서가 성공적으로 등록되었습니다.' : 'Bill uploaded successfully.';
  String get billUploadFailed => isKo ? '등록 실패' : 'Upload failed';

  // Map
  String get mapTitle => isKo ? 'LPG 지도' : 'LPG Map';
  String get mapWebUnsupported => isKo ? '네이버 지도는 웹을 지원하지 않습니다.\n안드로이드 또는 iOS를 이용해주세요.' : 'Naver Map is not supported on web.\nPlease use Android or iOS.';
  String get mapMobileOnly => isKo ? '네이버 지도는 안드로이드와 iOS에서만 지원됩니다.' : 'Naver Map is only supported on Android and iOS.';
  String get category => isKo ? '분류' : 'Category';
  String get region => isKo ? '지역' : 'Region';
  String get supplier => isKo ? '공급사' : 'Supplier';
  String get directions => isKo ? '길찾기' : 'Directions';
  String get favorites => isKo ? '즐겨찾기' : 'Favorites';
  String get myHomeChip => isKo ? '내 집' : 'My Home';

  // Sign Up
  String get welcome => isKo ? '환영합니다!' : 'Welcome!';
  String get agreeToTermsPrompt => isKo ? '서비스 이용을 위해 약관에 동의해주세요.' : 'Please agree to the terms to continue.';
  String get agreeAll => isKo ? '전체 동의' : 'Agree to all';
  String get agreeServiceTerms => isKo ? '서비스 이용약관에 동의합니다.' : 'I agree to the Terms of Service.';
  String get agreePrivacyPolicy => isKo ? '개인정보 처리방침에 동의합니다.' : 'I agree to the Privacy Policy.';
  String get confirmAge14 => isKo ? '만 14세 이상임을 확인합니다.' : 'I confirm that I am 14 or older.';
  String get nicknameTitle => isKo ? '어떻게 불러드릴까요?' : 'What should we call you?';
  String get nicknameSubtitle => isKo ? '사용하실 닉네임을 입력해주세요.' : 'Please enter a nickname.';
  String get nicknameHint => isKo ? '예: 행복한유저123' : 'Ex: happyUser123';
  String get homeInfoTitle => isKo ? '집 정보를 알려주세요' : 'Tell us about your home';
  String get homeInfoSubtitle => isKo ? '더 정확한 정보 제공에 도움이 됩니다.' : 'Helps us provide more accurate info.';
}


