// Thuật toán Âm lịch Việt Nam - dựa trên nghiên cứu của Hồ Ngọc Đức
// Múi giờ Việt Nam: UTC+7
import 'dart:math' as math;

const _timeZone = 7.0;
const _dr = math.pi / 180;

const _canList = ['Giáp', 'Ất', 'Bính', 'Đinh', 'Mậu', 'Kỷ', 'Canh', 'Tân', 'Nhâm', 'Quý'];
const _chiList = ['Tý', 'Sửu', 'Dần', 'Mão', 'Thìn', 'Tỵ', 'Ngọ', 'Mùi', 'Thân', 'Dậu', 'Tuất', 'Hợi'];

const _solarTermNames = [
  'Tiểu Hàn', 'Đại Hàn', 'Lập Xuân', 'Vũ Thủy',
  'Kinh Trập', 'Xuân Phân', 'Thanh Minh', 'Cốc Vũ',
  'Lập Hạ', 'Tiểu Mãn', 'Mang Chủng', 'Hạ Chí',
  'Tiểu Thử', 'Đại Thử', 'Lập Thu', 'Xử Thử',
  'Bạch Lộ', 'Thu Phân', 'Hàn Lộ', 'Sương Giáng',
  'Lập Đông', 'Tiểu Tuyết', 'Đại Tuyết', 'Đông Chí',
];

const _lunarMonthNames = [
  '', 'Giêng', 'Hai', 'Ba', 'Tư', 'Năm', 'Sáu',
  'Bảy', 'Tám', 'Chín', 'Mười', 'Một', 'Chạp',
];

class LunarDate {
  const LunarDate({
    required this.day,
    required this.month,
    required this.year,
    required this.isLeapMonth,
    required this.can,
    required this.chi,
    this.solarTerm,
    this.isHoliday = false,
    this.holidayName,
  });

  final int day;
  final int month;
  final int year;
  final bool isLeapMonth;
  final String can;
  final String chi;
  final String? solarTerm;
  final bool isHoliday;
  final String? holidayName;

  String get monthName => _lunarMonthNames[month];
  String get canChiYear => '${_canList[(year - 4) % 10]} ${_chiList[(year - 4) % 12]}';
  String get display => '$day/${isLeapMonth ? "(Nhuận)" : ""}$monthName';

  @override
  String toString() => '$day tháng $monthName${isLeapMonth ? " (Nhuận)" : ""} năm $canChiYear';
}

// ─── Core algorithm ──────────────────────────────────────────────────────────

int _jdFromDate(int d, int m, int y) {
  final a = (14 - m) ~/ 12;
  final y1 = y + 4800 - a;
  final m1 = m + 12 * a - 3;
  int jd = d + (153 * m1 + 2) ~/ 5 + 365 * y1 + y1 ~/ 4 - y1 ~/ 100 + y1 ~/ 400 - 32045;
  if (jd < 2299161) {
    jd = d + (153 * m1 + 2) ~/ 5 + 365 * y1 + y1 ~/ 4 - 32083;
  }
  return jd;
}

({int d, int m, int y}) _jdToDate(int jd) {
  final int a, b, c;
  if (jd > 2299160) {
    a = jd + 32044;
    b = (4 * a + 3) ~/ 146097;
    c = a - (b * 146097) ~/ 4;
  } else {
    b = 0;
    c = jd + 32082;
  }
  final d = (4 * c + 3) ~/ 1461;
  final e = c - (1461 * d) ~/ 4;
  final mVal = (5 * e + 2) ~/ 153;
  final day = e - (153 * mVal + 2) ~/ 5 + 1;
  final month = mVal + 3 - 12 * (mVal ~/ 10);
  final year = b * 100 + d - 4800 + mVal ~/ 10;
  return (d: day, m: month, y: year);
}

int _newMoonDay(int k, double timeZone) {
  final t = k / 1236.85;
  final t2 = t * t;
  final t3 = t2 * t;
  double jd1 = 2415020.75933 + 29.53058868 * k + 0.0001178 * t2 - 0.000000155 * t3;
  jd1 += 0.00033 * math.sin((166.56 + 132.87 * t - 0.009173 * t2) * _dr);
  final mVal = 359.2242 + 29.10535608 * k - 0.0000333 * t2 - 0.00000347 * t3;
  final mpr = 306.0253 + 385.81691806 * k + 0.0107306 * t2 + 0.00001236 * t3;
  final f = 21.2964 + 390.67050646 * k - 0.0016528 * t2 - 0.00000239 * t3;
  double c1 = (0.1734 - 0.000393 * t) * math.sin(mVal * _dr) + 0.0021 * math.sin(2 * _dr * mVal);
  c1 -= 0.4068 * math.sin(mpr * _dr) + 0.0161 * math.sin(_dr * 2 * mpr);
  c1 -= 0.0004 * math.sin(_dr * 3 * mpr);
  c1 += 0.0104 * math.sin(_dr * 2 * f) - 0.0051 * math.sin(_dr * (mVal + mpr));
  c1 -= 0.0074 * math.sin(_dr * (mVal - mpr)) + 0.0004 * math.sin(_dr * (2 * f + mVal));
  c1 -= 0.0004 * math.sin(_dr * (2 * f - mVal)) - 0.0006 * math.sin(_dr * (2 * f + mpr));
  c1 += 0.0010 * math.sin(_dr * (2 * f - mpr)) + 0.0005 * math.sin(_dr * (mVal + 2 * mpr));
  final deltat = t < -11
      ? 0.001 + 0.000839 * t + 0.0002261 * t2 - 0.00000845 * t3 - 0.000000081 * t * t3
      : -0.000278 + 0.000265 * t + 0.000262 * t2;
  final jdNew = jd1 + c1 - deltat;
  return (jdNew + 0.5 + timeZone / 24).floor();
}

double _sunLongitudeDeg(double jdn, double timeZone) {
  final t = (jdn - 2451545.5 - timeZone / 24) / 36525;
  final t2 = t * t;
  double mVal = 357.52910 + 35999.05030 * t - 0.0001559 * t2 - 0.00000048 * t * t2;
  double l0 = 280.46645 + 36000.76983 * t + 0.0003032 * t2;
  double dl = (1.9146 - 0.004817 * t - 0.000014 * t2) * math.sin(_dr * mVal);
  dl += (0.019993 - 0.000101 * t) * math.sin(_dr * 2 * mVal) + 0.00029 * math.sin(_dr * 3 * mVal);
  double l = l0 + dl;
  l = l - 360 * (l / 360).floor();
  return l;
}

int _getSunLongitude(int jdn, double timeZone) {
  return (_sunLongitudeDeg(jdn.toDouble(), timeZone) / 30).floor();
}

int _getLunarMonth11(int y, double timeZone) {
  final off = _jdFromDate(31, 12, y) - 2415021.076998695;
  final k = (off / 29.530588853).floor();
  int nm = _newMoonDay(k, timeZone);
  final sunLong = _getSunLongitude(nm, timeZone);
  if (sunLong >= 9) nm = _newMoonDay(k - 1, timeZone);
  return nm;
}

int _getLeapMonthOffset(int a11, double timeZone) {
  final k = ((a11 - 2415021.076998695) / 29.530588853 + 0.5).floor();
  int last = 0;
  int i = 1;
  int arc = _getSunLongitude(_newMoonDay(k + i, timeZone), timeZone);
  do {
    last = arc;
    i++;
    arc = _getSunLongitude(_newMoonDay(k + i, timeZone), timeZone);
  } while (arc != last && i < 14);
  return i - 1;
}

LunarDate convertSolar2Lunar(int dd, int mm, int yy) {
  final dayNumber = _jdFromDate(dd, mm, yy);
  final k = ((dayNumber - 2415021.076998695) / 29.530588853).floor();
  int monthStart = _newMoonDay(k + 1, _timeZone);
  if (monthStart > dayNumber) monthStart = _newMoonDay(k, _timeZone);

  int a11 = _getLunarMonth11(yy, _timeZone);
  int b11 = a11;
  int lunarYear;
  if (a11 >= monthStart) {
    lunarYear = yy;
    a11 = _getLunarMonth11(yy - 1, _timeZone);
  } else {
    lunarYear = yy + 1;
    b11 = _getLunarMonth11(yy + 1, _timeZone);
  }

  final lunarDay = dayNumber - monthStart + 1;
  final diff = ((monthStart - a11) / 29).floor();
  bool lunarLeap = false;
  int lunarMonth = diff + 11;

  if (b11 - a11 > 365) {
    final leapMonthDiff = _getLeapMonthOffset(a11, _timeZone);
    if (diff >= leapMonthDiff) {
      lunarMonth = diff + 10;
      if (diff == leapMonthDiff) lunarLeap = true;
    }
  }

  if (lunarMonth > 12) lunarMonth -= 12;
  if (lunarMonth >= 11 && diff < 4) lunarYear -= 1;

  final canIdx = (lunarYear + 6) % 10;
  final chiIdx = (lunarYear + 8) % 12;

  // Tiết khí
  String? solarTerm;
  final sunLong = _getSunLongitude(dayNumber, _timeZone);
  final prevSunLong = _getSunLongitude(dayNumber - 1, _timeZone);
  if (sunLong != prevSunLong) {
    final termIdx = (sunLong * 2) % 24;
    solarTerm = _solarTermNames[termIdx];
  }

  // Ngày lễ Việt Nam
  final holiday = _getVietnameseHoliday(dd, mm, lunarDay, lunarMonth);

  return LunarDate(
    day: lunarDay,
    month: lunarMonth,
    year: lunarYear,
    isLeapMonth: lunarLeap,
    can: _canList[canIdx],
    chi: _chiList[chiIdx],
    solarTerm: solarTerm,
    isHoliday: holiday != null,
    holidayName: holiday,
  );
}

DateTime? convertLunar2Solar(int lunarDay, int lunarMonth, int lunarYear, bool lunarLeap) {
  final int a11, b11;
  if (lunarMonth < 11) {
    a11 = _getLunarMonth11(lunarYear - 1, _timeZone);
    b11 = _getLunarMonth11(lunarYear, _timeZone);
  } else {
    a11 = _getLunarMonth11(lunarYear, _timeZone);
    b11 = _getLunarMonth11(lunarYear + 1, _timeZone);
  }

  final k = ((a11 - 2415021.076998695) / 29.530588853 + 0.5).floor();
  int off = lunarMonth - 11;
  if (off < 0) off += 12;

  int leapOff = 0;
  int leapMonth = 0;
  if (b11 - a11 > 365) {
    leapOff = _getLeapMonthOffset(a11, _timeZone);
    leapMonth = leapOff - 2;
    if (leapMonth < 0) leapMonth += 12;
    if (lunarLeap && lunarMonth != leapMonth) return null;
    if (lunarLeap || off >= leapOff) off += 1;
  }

  final monthStart = _newMoonDay(k + off, _timeZone);
  final date = _jdToDate(monthStart + lunarDay - 1);
  return DateTime(date.y, date.m, date.d);
}

String? _getVietnameseHoliday(int solarDay, int solarMonth, int lunarDay, int lunarMonth) {
  // Ngày lễ dương lịch quốc gia
  if (solarDay == 1 && solarMonth == 1) return 'Tết Dương lịch';
  if (solarDay == 30 && solarMonth == 4) return 'Giải phóng miền Nam';
  if (solarDay == 1 && solarMonth == 5) return 'Quốc tế Lao động';
  if (solarDay == 2 && solarMonth == 9) return 'Quốc khánh';

  // Ngày lễ âm lịch
  if (lunarDay == 1 && lunarMonth == 1) return 'Mùng 1 Tết';
  if (lunarDay == 2 && lunarMonth == 1) return 'Mùng 2 Tết';
  if (lunarDay == 3 && lunarMonth == 1) return 'Mùng 3 Tết';
  if (lunarDay == 10 && lunarMonth == 3) return 'Giỗ tổ Hùng Vương';
  if (lunarDay == 15 && lunarMonth == 7) return 'Vu Lan';
  if (lunarDay == 1) return 'Mùng 1';
  if (lunarDay == 15) return 'Rằm';

  return null;
}

/// Lấy tên Can Chi của một năm âm lịch
String getCanChiYear(int lunarYear) {
  final can = _canList[(lunarYear - 4) % 10];
  final chi = _chiList[(lunarYear - 4) % 12];
  return '$can $chi';
}

/// Lấy tên Can Chi của một ngày (theo Julian Day Number)
String getCanChiDay(int jd) {
  final can = _canList[(jd + 9) % 10];
  final chi = _chiList[(jd + 1) % 12];
  return '$can $chi';
}

/// Kiểm tra ngày Hoàng đạo (các ngày tốt theo âm lịch)
bool isAuspiciousDay(int lunarDay) {
  const auspicious = {1, 3, 6, 7, 8, 12, 16, 18, 22, 26, 27};
  return auspicious.contains(lunarDay);
}
