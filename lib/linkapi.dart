class AppLink {
  static const String server = "http://10.0.2.2/souqi";
  static const String testServer = "$server/test.php";
  // ========================= Image =========================
  static const String imagesstatic = "$server/upload";
  static const String imagesCategories = "$imagesstatic/categories";
  static const String imagesItems = "$imagesstatic/items";
  // ========================= Auth =========================
  static const String authserver = "$server/auth";
  static const String login = "$authserver/login.php";
  static const String signup = "$authserver/signup.php";
  static const String verifyCodeSignUp = "$authserver/verifycode.php";

  // ========================= Forget Password =========================

  static const String forgetPasswordServer = "$server/forgetpassword";
  static const String checkEmail = "$forgetPasswordServer/checkemail.php";
  static const String verifyCode = "$forgetPasswordServer/verifycode.php";
  static const String resetPassword = "$forgetPasswordServer/resetpassword.php";

  // ========================= Home ======================================

  static const String hmoe = "$server/home.php";
  // ========================= Items ======================================
  static const String itemsserver = "$server/items";
  static const String items = "$itemsserver/items.php";

  // ========================= Favorite ======================================
  static const String favoriteserver = "$server/favorite";
  static const String addFavorite = "$favoriteserver/add.php";
  static const String removeFavorite = "$favoriteserver/remove.php";
}

// class AppLink {
//   static const String server = "https://eccomercesouqi.liveblog365.com/souqi";
//   static const String testServer = "$server/test.php";
// }
