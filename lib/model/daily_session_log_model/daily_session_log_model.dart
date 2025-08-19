class DailySessionLog {
  final String date; // Format: YYYY-MM-DD
  final int used; // sessions used
  final int limit; // daily limit
  final double sessionLength; //session length in minutes

  DailySessionLog({
    required this.date,
    required this.used,
    required this.limit,
    required this.sessionLength,
  });

  Map<String, dynamic> toJson() => {
    'date': date,
    'used': used,
    'limit': limit,
    'sessionLength': sessionLength,
  };

  factory DailySessionLog.fromJson(Map<String, dynamic> json) =>
      DailySessionLog(
        date: json['date'],
        used: json['used'],
        limit: json['limit'],
        sessionLength: json['sessionLength'],
      );
}
