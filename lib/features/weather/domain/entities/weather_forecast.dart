/// A single day's forecast in the domain layer.
class WeatherForecast {
  final String date;
  final double maxTemp;
  final double minTemp;
  final int weatherCode;

  const WeatherForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCode,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WeatherForecast &&
        other.date == date &&
        other.maxTemp == maxTemp &&
        other.minTemp == minTemp &&
        other.weatherCode == weatherCode;
  }

  @override
  int get hashCode =>
      date.hashCode ^ maxTemp.hashCode ^ minTemp.hashCode ^ weatherCode.hashCode;

  @override
  String toString() {
    return 'WeatherForecast(date: $date, maxTemp: $maxTemp, minTemp: $minTemp, weatherCode: $weatherCode)';
  }
}
