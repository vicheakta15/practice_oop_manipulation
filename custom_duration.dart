class CustomDuration {
  int milliseconds;

  CustomDuration.fromHours(int h) : milliseconds = h * 60 * 60 * 1000;
  CustomDuration.fromMinutes(int m) : milliseconds = m * 60 * 1000;
  CustomDuration.fromSeconds(int s) : milliseconds = s * 1000;

  bool operator >(CustomDuration other) => milliseconds > other.milliseconds;

  CustomDuration operator +(CustomDuration other) =>
      CustomDuration.fromSeconds((milliseconds + other.milliseconds) ~/ 1000);

  CustomDuration operator -(CustomDuration other) {
    int diff = milliseconds - other.milliseconds;
    if (diff < 0) diff = 0;
    return CustomDuration.fromSeconds(diff ~/ 1000);
  }
}

void main() {
  var d1 = CustomDuration.fromHours(2);
  var d2 = CustomDuration.fromMinutes(30);
  print(d1 > d2);
  var d3 = d1 + d2;
  print(d3.milliseconds);
}
