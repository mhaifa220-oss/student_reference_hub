class AppStrings {
  static String translate(bool isAr, String ar, String en) => isAr ? ar : en;

  // نصوص صفحة تسجيل الدخول
  static String login(bool isAr) => translate(isAr, "تسجيل الدخول", "Login");
  static String email(bool isAr) => translate(isAr, "البريد الإلكتروني", "Email");
  static String password(bool isAr) => translate(isAr, "كلمة السر", "Password");
  static String loginBtn(bool isAr) => translate(isAr, "دخول", "Sign In");
  static String noAccount(bool isAr) => translate(isAr, "ليس لديك حساب؟ سجل الآن", "Don't have an account? Sign up");

  // رسائل التحقق (Validation)
  static String emailError(bool isAr) => translate(isAr, "يرجى إدخال بريد إلكتروني صحيح", "Please enter a valid email");
  static String passError(bool isAr) => translate(isAr, "كلمة السر يجب أن تكون 6 أحرف على الأقل", "Password must be at least 6 characters");
}