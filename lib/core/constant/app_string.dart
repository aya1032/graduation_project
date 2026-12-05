
class AppStrings {
  AppStrings._(); // يمنع إنشاء نسخة من الكلاس

  // عام
  static const appName = 'اسم التطبيق';

  // Splash
  static const splashSlogan = 'كل طفل يستحق أن يشعر بالأمان';
  static const splashDescription =
      'قصص وفيديوهات وإرشادات تساعد طفلك على مواجهة مخاوفه';

  // Login
  static const loginTitle = 'أهلًا بعودتك!';
  static const loginSubtitle = 'هل أنت مستعد لمواصلة رحلة الشجاعة؟';
  static const emailHint = 'البريد الإلكتروني';
  static const passwordHint = 'كلمة المرور';
  static const forgotPassword = 'هل نسيت كلمة المرور؟';
  static const loginButton = 'تسجيل الدخول';
  static const noAccount = 'ليس لديك حساب؟ ';
  static const createAccount = 'إنشاء حساب جديد';

  // Register
  static const registerTitle = 'لنبدأ رحلتنا!';
  static const registerSubtitle =
      'أنشئ حسابك وابدأ رحلة الأمان مع طفلك';

  // Parent Information
  static const parentSectionTitle = 'بيانات ولي الأمر';
  static const parentNameLabel = 'اسم ولي الأمر';
  static const parentNameHint = 'أدخل اسمك';

  // Child Information
  static const childSectionTitle = 'بيانات الطفل';
  static const childNameLabel = 'اسم الطفل';
  static const childNameHint = 'أدخل اسم الطفل';
  static const childAgeLabel = 'عمر الطفل';
  static const childAgeHint =
      'اختر عمر طفلك لنقدم له المحتوى المناسب';
  static const childAgeRequired = 'يرجى اختيار عمر الطفل';

  // Email & Password
  static const emailLabel = 'البريد الإلكتروني';
  static const passwordLabel = 'كلمة المرور';
  static const passwordCreateHint = 'أدخل كلمة مرور قوية';
  static const confirmPasswordLabel = 'تأكيد كلمة المرور';
  static const confirmPasswordHint = 'أعد إدخال كلمة المرور';

  // Terms & Conditions
  static const acceptTerms =
      'أوافق على سياسة الخصوصية وشروط الاستخدام';

  // Buttons & Links
  static const registerButton = 'إنشاء حساب';
  static const haveAccount = 'لديك حساب بالفعل؟ ';
  static const loginLink = 'تسجيل الدخول';

  // Age
  static String yearsLabel(int age) => '$age سنوات';
  // Forgot Password
static const forgotTitle = 'هل نسيت كلمة المرور؟';
static const forgotSubtitle =
    'لا تقلق، يمكنك استعادة الوصول إلى حسابك بسهولة من خلال الخطوات التالية.';
static const sendResetLink = 'إرسال رابط إعادة التعيين';
static const backToLogin = 'العودة إلى تسجيل الدخول';

// Reset link sent
static const linkSentTitle = 'تم إرسال رابط الاستعادة!';
static const linkSentMessage =
    'أرسلنا رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني. يُرجى التحقق من صندوق الوارد واتباع التعليمات.';
    // Welcome
static const welcomeSkip = 'تخطي';
static const welcomeTitle = 'مرحباً بك في\nرحلتنا مع طفلك';
static const welcomeSubtitle =
    'معاً، نساعد طفلك على فهم مشاعره والتغلب على مخاوفه بثقة وطمأنينة.';

static const welcomeCardText =
    'سنبدأ باختيار أحد مخاوف طفلك، ثم نطرح عليك بعض الأسئلة البسيطة لفهم هذا الخوف بشكل أفضل.';
static const welcomeStart = 'لنبدأ الآن';
static const fearTitle = 'ما هو الخوف الذي\nترغبون في التركيز عليه؟';
static const fearSubtitle = 'حدّد الخوف الذي يواجهه الطفل،\nثم أجب عن الاساله التي تخص هذا الخوف';
static const fearDark = 'الخوف\nمن الظلام';
static const fearSeparation = 'الخوف من\nبُعد الوالدين';
static const fearDoctor = 'الخوف\nمن الأطباء';
static const fearLoudSound = 'الخوف من\nالصوت العالي';
static const comingSoon = 'قريباً';
static const nextButton = 'التالي';
static const stepLabel = 'الخطوة';
static String stepOf(int step) => '$stepLabel $step من 2';
// Forgot: الخطوة 1
static const sendCodeButton = 'إرسال رمز التحقق';

// Forgot: الخطوة 2
static const codeTitle = 'أدخل رمز التحقق';
static const codeSubtitle =
    'تم إرسال رمز التحقق إلى بريدك الإلكتروني\nمن فضلك أدخله أدناه';
static const resendCode = 'إعادة إرسال الرمز';
static const verifyButton = 'تحقق';
static const codeIncomplete = 'من فضلك أدخلي الرمز كاملاً (6 أرقام)';

static const newPasswordTitle = 'كلمة مرور جديدة';
static const newPasswordSubtitle = 'الرجاء إدخال كلمة مرور جديدة لحسابك';
static const newPasswordHint = 'أدخلي كلمة المرور الجديدة';
static const confirmNewPasswordHint = 'أعيدي إدخال كلمة المرور الجديدة';
static const passwordRuleTitle = 'يجب أن تكون كلمة المرور من:';
static const passwordRuleText = '8 أحرف على الأقل';
static const savePasswordButton = 'حفظ كلمة المرور';
static const passwordChanged = 'تم تغيير كلمة المرور بنجاح';
// Profile
static const parentLabel = 'ولي الأمر';
static const notAssessedTitle = 'لم يتم التقييم بعد';
static const startAssessment = 'ابدأ التقييم';
static const completedSessions = 'الجلسات المكتملة';
static const remainingSessions = 'الجلسات المتبقية';
static const starsBalance = 'رصيد النجوم';
static const favoriteCharacters = 'الشخصيات المفضلة';
static const noCharacters = 'لم يتم اختيار أي شخصيات بعد';
static String ageYears(int age) => '$age سنوات';
static const girl = 'بنت';
static const boy = 'ولد';
// Settings
static const settingsTitle = 'الإعدادات';
static const editProfile = 'تعديل بيانات البروفايل';
static const editProfileSub = 'اسم الأم، اسم الطفل، العمر، الكرتون';
static const changePassword = 'تغيير كلمة المرور';
static const notifications = 'الإشعارات';
static const aboutApp = 'معلومات التطبيق';
static const deleteAccount = 'حذف الحساب';
static const deleteAccountSub = 'سيتم حذف جميع بياناتك';
static const logout = 'تسجيل الخروج';
static const soon = 'قريباً';
static const confirmLogoutTitle = 'تسجيل الخروج';
static const confirmLogoutText = 'هل تريدين تسجيل الخروج من حسابك؟';
static const cancel = 'إلغاء';
static const confirm = 'تأكيد';
// Change password
static const currentPasswordHint = 'كلمة المرور الحالية';
static const newPasswordFieldHint = 'كلمة المرور الجديدة';
static const confirmNewPasswordFieldHint = 'تأكيد كلمة المرور الجديدة';
static const changePasswordRule = '8 أحرف على الأقل، ويجب أن تختلف عن كلمة المرور الحالية';
static const savePassword = 'حفظ كلمة المرور';
static const saving = 'جارٍ الحفظ...';
static const passwordChangedTitle = 'تم تغيير كلمة المرور بنجاح';
static const backToSettings = 'العودة إلى الإعدادات';
static const editProfileTitle = 'تعديل بيانات البروفايل';
static const saveChanges = 'حفظ التعديلات';
static const profileUpdated = 'تم حفظ التعديلات';
// Assessment intro
static const introTitle = 'قبل ما نبدأ';
static const introSubtitle = 'أسئلة بسيطة تساعدنا نفهم حالة طفلك ونجهّز له الخطة المناسبة';
static const introStep1Title = 'الخطوة الأولى: أسئلة لولي الأمر';
static const introStep1Text = 'إجاباتك عن ملاحظاتك على طفلك، وتستغرق دقائق قليلة';
static const introStep2Title = 'الخطوة الثانية: أسئلة الطفل';
static const introStep2Text = 'لأطفال من 6 سنوات فما فوق، بمساعدتك';
static const introDisclaimer = 'هذا التقييم مؤشر إرشادي أولي وليس تشخيصاً طبياً، ولا يغني عن استشارة أخصائي نفسي.';
static const introStart = 'ابدأ التقييم';
static const parentQuestionsTitle = 'أسئلة لولي الأمر';
static String questionOf(int n, int total) => 'السؤال $n من $total';
static const retry = 'إعادة المحاولة';
}
