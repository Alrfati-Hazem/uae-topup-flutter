// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader{
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String,dynamic> _en = {
  "app": {
    "title": "Mobile Top-up"
  },
  "common": {
    "retry": "Try again",
    "cancel": "Cancel",
    "done": "Done",
    "close": "Close",
    "remove": "Remove",
    "language": "Language",
    "switchLanguage": "العربية",
    "useDarkTheme": "Switch to dark theme",
    "useLightTheme": "Switch to light theme"
  },
  "errors": {
    "network": {
      "title": "No connection",
      "message": "Check your internet connection and try again."
    },
    "timeout": {
      "title": "Taking too long",
      "message": "The service didn't answer in time. Please try again."
    },
    "general": {
      "title": "Something went wrong",
      "message": "We couldn't complete your request. Please try again."
    },
    "validation": {
      "title": "Can't continue"
    },
    "codes": {
      "insufficientBalance": "Your balance doesn't cover this top-up and the AED 3 service fee.",
      "beneficiaryMonthlyLimitExceeded": "This top-up goes over the monthly limit for this beneficiary.",
      "monthlyLimitExceeded": "This top-up goes over your AED 3,000 monthly limit for all beneficiaries.",
      "invalidAmount": "Choose one of the available top-up amounts.",
      "beneficiaryLimitReached": "You can have up to 5 active beneficiaries. Remove one to add another.",
      "beneficiaryNotFound": "This beneficiary no longer exists.",
      "beneficiaryInactive": "This beneficiary was removed.",
      "duplicateBeneficiary": "This number is already one of your beneficiaries.",
      "invalidNickname": "Nickname must be 1 to 20 characters.",
      "invalidPhoneNumber": "Enter a valid UAE mobile number.",
      "serviceUnavailable": "The top-up service is busy right now. Please try again shortly.",
      "invalidCredentials": "Incorrect mobile number or password.",
      "unauthorized": "Your session ended. Please sign in again."
    }
  },
  "offline": {
    "banner": "You're offline. Showing your last saved data.",
    "staleData": "Showing saved data — pull to refresh.",
    "actionNeedsConnection": "You're offline. Connect to the internet to continue."
  },
  "auth": {
    "welcomeTitle": "Welcome back",
    "phoneLabel": "Mobile number",
    "passwordLabel": "Password",
    "showPassword": "Show password",
    "hidePassword": "Hide password",
    "signIn": "Sign in",
    "passwordEmpty": "Enter your password.",
    "demoAccountsTitle": "Demo accounts",
    "demoAccountsSubtitle": "Tap an account to sign in. Both use the password {password}.",
    "demoLimit": "{limit} per beneficiary each month",
    "signOut": "Sign out",
    "signOutTitle": "Sign out?",
    "signOutMessage": "You'll need to sign in again to top up.",
    "sessionExpired": "Your session ended. Please sign in again."
  },
  "home": {
    "greeting": "Hi, {}",
    "balanceLabel": "Available balance",
    "verified": "Verified",
    "unverified": "Not verified",
    "monthlyUsage": "Topped up this month",
    "usageOf": "{used} of {limit}",
    "unverifiedHint": "Unverified accounts can top up {} per beneficiary each month.",
    "beneficiariesTitle": "Beneficiaries",
    "beneficiariesCount": "{count} of {max}",
    "addBeneficiary": "Add",
    "maxBeneficiariesReached": "You've reached {} active beneficiaries. Remove one to add another.",
    "history": "History",
    "loadError": "We couldn't load your account."
  },
  "beneficiaries": {
    "emptyTitle": "No beneficiaries yet",
    "emptyMessage": "Add a UAE mobile number to start topping up.",
    "topUp": "Top up",
    "usedThisMonth": "{used} of {limit} this month",
    "limitReached": "Monthly limit reached",
    "moreOptions": "More options for {}",
    "removeTitle": "Remove {}?",
    "removeMessage": "You can add this number again later. Top-ups already sent this month still count toward its limit.",
    "removed": "{} was removed.",
    "added": "{} was added."
  },
  "addBeneficiary": {
    "title": "Add beneficiary",
    "nicknameLabel": "Nickname",
    "nicknameHint": "e.g. Mom",
    "phoneLabel": "UAE mobile number",
    "phoneHint": "50 123 4567",
    "submit": "Add beneficiary",
    "nicknameEmpty": "Enter a nickname.",
    "nicknameTooLong": "Use {} characters or fewer.",
    "phoneEmpty": "Enter a mobile number.",
    "phoneInvalid": "Enter a valid UAE mobile number, e.g. 050 123 4567.",
    "phoneDuplicate": "This number is already one of your beneficiaries."
  },
  "topUp": {
    "title": "Top up",
    "chooseAmount": "Choose an amount",
    "remainingForBeneficiary": "Left for {} this month",
    "remainingOverall": "Left for all beneficiaries",
    "remainingOfLimit": "{remaining} left of {limit}",
    "summaryAmount": "Top-up amount",
    "summaryFee": "Service fee",
    "summaryTotal": "Total to pay",
    "summaryBalanceAfter": "Balance after",
    "submit": "Top up {}",
    "selectAmount": "Select an amount",
    "reasonLowBalance": "Low balance",
    "reasonOverLimit": "Over limit",
    "reasonUnavailable": "Unavailable",
    "confirmTitle": "Confirm top-up",
    "confirmMessage": "{amount} will be sent to {name} ({phone}). {total} will be taken from your balance, including the {fee} service fee.",
    "confirmAction": "Confirm and pay",
    "beneficiaryUnavailable": "This beneficiary is no longer available.",
    "optionsFromCache": "Showing saved top-up options."
  },
  "topUpSuccess": {
    "title": "Top-up sent",
    "message": "{amount} was added to {name}'s number.",
    "reference": "Reference",
    "date": "Date",
    "amountPaid": "Total paid",
    "newBalance": "New balance",
    "done": "Done",
    "copyReference": "Copy reference",
    "referenceCopied": "Reference copied"
  },
  "transactions": {
    "title": "Transaction history",
    "emptyTitle": "No top-ups yet",
    "emptyMessage": "Top-ups you send will show up here.",
    "statusSuccess": "Successful",
    "statusPending": "Pending",
    "statusFailed": "Failed",
    "loadMoreError": "Couldn't load more. Tap to try again.",
    "noMore": "That's everything.",
    "today": "Today",
    "yesterday": "Yesterday",
    "breakdown": "{amount} + {fee} fee",
    "monthTotal": "{total} topped up",
    "detailsTitle": "Top-up details"
  },
  "devTools": {
    "title": "Demo controls",
    "subtitle": "These act on the mock backend so every rule and error path can be tried.",
    "offline": "Simulate offline",
    "offlineSubtitle": "Every request fails with a connection error",
    "failures": "Simulate server errors",
    "failuresSubtitle": "30% of requests fail with HTTP 503",
    "slowNetwork": "Slow network",
    "slowNetworkSubtitle": "3 seconds per request",
    "addBalance": "Add AED 500 to balance",
    "lowBalance": "Set balance to AED 12",
    "reset": "Reset demo data",
    "done": "Updated."
  }
};
static const Map<String,dynamic> _ar = {
  "app": {
    "title": "شحن الرصيد"
  },
  "common": {
    "retry": "حاول مرة أخرى",
    "cancel": "إلغاء",
    "done": "تم",
    "close": "إغلاق",
    "remove": "حذف",
    "language": "اللغة",
    "switchLanguage": "English",
    "useDarkTheme": "التبديل إلى الوضع الداكن",
    "useLightTheme": "التبديل إلى الوضع الفاتح"
  },
  "errors": {
    "network": {
      "title": "لا يوجد اتصال",
      "message": "تحقق من اتصالك بالإنترنت وحاول مرة أخرى."
    },
    "timeout": {
      "title": "استغرق الطلب وقتاً طويلاً",
      "message": "لم تستجب الخدمة في الوقت المحدد. يرجى المحاولة مرة أخرى."
    },
    "general": {
      "title": "حدث خطأ ما",
      "message": "تعذّر إكمال طلبك. يرجى المحاولة مرة أخرى."
    },
    "validation": {
      "title": "لا يمكن المتابعة"
    },
    "codes": {
      "insufficientBalance": "رصيدك لا يكفي لمبلغ الشحن ورسوم الخدمة البالغة 3 دراهم.",
      "beneficiaryMonthlyLimitExceeded": "هذا المبلغ يتجاوز الحد الشهري لهذا المستفيد.",
      "monthlyLimitExceeded": "هذا المبلغ يتجاوز حدك الشهري البالغ 3,000 درهم لجميع المستفيدين.",
      "invalidAmount": "اختر أحد مبالغ الشحن المتاحة.",
      "beneficiaryLimitReached": "يمكنك إضافة 5 مستفيدين نشطين كحد أقصى. احذف أحدهم لإضافة آخر.",
      "beneficiaryNotFound": "هذا المستفيد لم يعد موجوداً.",
      "beneficiaryInactive": "تم حذف هذا المستفيد.",
      "duplicateBeneficiary": "هذا الرقم مضاف بالفعل كمستفيد.",
      "invalidNickname": "يجب أن يتكون الاسم المختصر من 1 إلى 20 حرفاً.",
      "invalidPhoneNumber": "أدخل رقم هاتف متحرك إماراتي صحيح.",
      "serviceUnavailable": "خدمة الشحن مشغولة حالياً. يرجى المحاولة بعد قليل.",
      "invalidCredentials": "رقم الهاتف المتحرك أو كلمة المرور غير صحيحة.",
      "unauthorized": "انتهت جلستك. يرجى تسجيل الدخول مرة أخرى."
    }
  },
  "offline": {
    "banner": "أنت غير متصل. نعرض آخر بيانات محفوظة.",
    "staleData": "نعرض بيانات محفوظة — اسحب للتحديث.",
    "actionNeedsConnection": "أنت غير متصل. اتصل بالإنترنت للمتابعة."
  },
  "auth": {
    "welcomeTitle": "مرحباً بعودتك",
    "phoneLabel": "رقم الهاتف المتحرك",
    "passwordLabel": "كلمة المرور",
    "showPassword": "إظهار كلمة المرور",
    "hidePassword": "إخفاء كلمة المرور",
    "signIn": "تسجيل الدخول",
    "passwordEmpty": "أدخل كلمة المرور.",
    "demoAccountsTitle": "حسابات تجريبية",
    "demoAccountsSubtitle": "اضغط على حساب لتسجيل الدخول. كلمة المرور للحسابين {password}.",
    "demoLimit": "{limit} لكل مستفيد شهرياً",
    "signOut": "تسجيل الخروج",
    "signOutTitle": "تسجيل الخروج؟",
    "signOutMessage": "ستحتاج إلى تسجيل الدخول مرة أخرى لإجراء الشحن.",
    "sessionExpired": "انتهت جلستك. يرجى تسجيل الدخول مرة أخرى."
  },
  "home": {
    "greeting": "مرحباً، {}",
    "balanceLabel": "الرصيد المتاح",
    "verified": "موثّق",
    "unverified": "غير موثّق",
    "monthlyUsage": "إجمالي الشحن هذا الشهر",
    "usageOf": "{used} من {limit}",
    "unverifiedHint": "الحسابات غير الموثّقة يمكنها شحن {} لكل مستفيد شهرياً.",
    "beneficiariesTitle": "المستفيدون",
    "beneficiariesCount": "{count} من {max}",
    "addBeneficiary": "إضافة",
    "maxBeneficiariesReached": "وصلت إلى {} مستفيدين نشطين. احذف أحدهم لإضافة آخر.",
    "history": "السجل",
    "loadError": "تعذّر تحميل حسابك."
  },
  "beneficiaries": {
    "emptyTitle": "لا يوجد مستفيدون بعد",
    "emptyMessage": "أضف رقم هاتف متحرك إماراتي لبدء الشحن.",
    "topUp": "شحن",
    "usedThisMonth": "{used} من {limit} هذا الشهر",
    "limitReached": "تم بلوغ الحد الشهري",
    "moreOptions": "خيارات إضافية لـ {}",
    "removeTitle": "حذف {}؟",
    "removeMessage": "يمكنك إضافة هذا الرقم لاحقاً. عمليات الشحن المرسلة هذا الشهر تبقى محسوبة ضمن حده.",
    "removed": "تم حذف {}.",
    "added": "تمت إضافة {}."
  },
  "addBeneficiary": {
    "title": "إضافة مستفيد",
    "nicknameLabel": "الاسم المختصر",
    "nicknameHint": "مثال: أمي",
    "phoneLabel": "رقم الهاتف المتحرك الإماراتي",
    "phoneHint": "50 123 4567",
    "submit": "إضافة المستفيد",
    "nicknameEmpty": "أدخل اسماً مختصراً.",
    "nicknameTooLong": "استخدم {} حرفاً أو أقل.",
    "phoneEmpty": "أدخل رقم الهاتف المتحرك.",
    "phoneInvalid": "أدخل رقماً إماراتياً صحيحاً، مثال: 050 123 4567.",
    "phoneDuplicate": "هذا الرقم مضاف بالفعل كمستفيد."
  },
  "topUp": {
    "title": "شحن الرصيد",
    "chooseAmount": "اختر المبلغ",
    "remainingForBeneficiary": "المتبقي لـ {} هذا الشهر",
    "remainingOverall": "المتبقي لجميع المستفيدين",
    "remainingOfLimit": "متبقٍ {remaining} من {limit}",
    "summaryAmount": "مبلغ الشحن",
    "summaryFee": "رسوم الخدمة",
    "summaryTotal": "الإجمالي المستحق",
    "summaryBalanceAfter": "الرصيد بعد الشحن",
    "submit": "اشحن {}",
    "selectAmount": "اختر مبلغاً",
    "reasonLowBalance": "رصيد غير كافٍ",
    "reasonOverLimit": "يتجاوز الحد",
    "reasonUnavailable": "غير متاح",
    "confirmTitle": "تأكيد الشحن",
    "confirmMessage": "سيتم إرسال {amount} إلى {name} ({phone}). سيُخصم {total} من رصيدك، شاملاً رسوم الخدمة {fee}.",
    "confirmAction": "تأكيد والدفع",
    "beneficiaryUnavailable": "هذا المستفيد لم يعد متاحاً.",
    "optionsFromCache": "نعرض خيارات الشحن المحفوظة."
  },
  "topUpSuccess": {
    "title": "تم الشحن",
    "message": "تمت إضافة {amount} إلى رقم {name}.",
    "reference": "رقم المرجع",
    "date": "التاريخ",
    "amountPaid": "إجمالي المدفوع",
    "newBalance": "الرصيد الجديد",
    "done": "تم",
    "copyReference": "نسخ المرجع",
    "referenceCopied": "تم نسخ المرجع"
  },
  "transactions": {
    "title": "سجل العمليات",
    "emptyTitle": "لا توجد عمليات شحن بعد",
    "emptyMessage": "ستظهر هنا عمليات الشحن التي ترسلها.",
    "statusSuccess": "ناجحة",
    "statusPending": "قيد المعالجة",
    "statusFailed": "فشلت",
    "loadMoreError": "تعذّر تحميل المزيد. اضغط للمحاولة مرة أخرى.",
    "noMore": "هذا كل شيء.",
    "today": "اليوم",
    "yesterday": "أمس",
    "breakdown": "{amount} + رسوم {fee}",
    "monthTotal": "تم شحن {total}",
    "detailsTitle": "تفاصيل الشحن"
  },
  "devTools": {
    "title": "أدوات العرض التجريبي",
    "subtitle": "تعمل هذه الأدوات على الخادم التجريبي لتجربة كل القواعد وحالات الخطأ.",
    "offline": "محاكاة انقطاع الاتصال",
    "offlineSubtitle": "تفشل كل الطلبات بخطأ اتصال",
    "failures": "محاكاة أخطاء الخادم",
    "failuresSubtitle": "تفشل 30% من الطلبات بالخطأ HTTP 503",
    "slowNetwork": "شبكة بطيئة",
    "slowNetworkSubtitle": "3 ثوانٍ لكل طلب",
    "addBalance": "إضافة 500 درهم إلى الرصيد",
    "lowBalance": "تعيين الرصيد إلى 12 درهماً",
    "reset": "إعادة ضبط البيانات التجريبية",
    "done": "تم التحديث."
  }
};
static const Map<String, Map<String,dynamic>> mapLocales = {"en": _en, "ar": _ar};
}
