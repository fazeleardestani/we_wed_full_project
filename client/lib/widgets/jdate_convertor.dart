import 'package:shamsi_date/shamsi_date.dart';

// ignore: non_constant_identifier_names
// JDateConvertor(String jalaliDateString) {
//   List jalaliDateList = jalaliDateString.split("-");

//   Jalali jalaliDate = Jalali(int.parse(jalaliDateList[0]),
//       int.parse(jalaliDateList[1]), int.parse(jalaliDateList[2]));
//   Gregorian gregorian = jalaliDate.toGregorian();
//   DateTime gregorianDate = gregorian.toDateTime();
//   return gregorianDate;
// }
// ignore: non_constant_identifier_names
DateTime JDateConvertor(String jalaliDateString) {
  try {
    List<String> jalaliDateList = jalaliDateString.split("-");
    Jalali jalaliDate = Jalali(int.parse(jalaliDateList[0]), int.parse(jalaliDateList[1]), int.parse(jalaliDateList[2]));
    Gregorian gregorian = jalaliDate.toGregorian();
    return gregorian.toDateTime();
  } catch (e) {
    // می‌توانید خطا را چاپ کنید یا یک اقدام مناسب انجام دهید
    print('Error converting date: $e');
    // برگرداندن یک تاریخ پیش‌فرض یا مدیریت خطا
    return DateTime.now(); // یا مقدار دیگری که مناسب سناریوی شماست
  }
}

