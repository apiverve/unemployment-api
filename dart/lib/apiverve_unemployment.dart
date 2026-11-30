/// Unemployment Rate API client for Dart/Flutter
///
/// Unemployment Rate looks up labor statistics by two- or three-letter ISO country code. It returns the country name, reporting year, and record count, with paid plans adding historical annual rates. With changes=true it also returns whether unemployment rose or fell, and on paid plans the previous year and its rate, the 1- and 5-year change in percentage points, and the 5-year high, low and average.
///
/// For more information, visit: https://apiverve.com/marketplace/unemployment?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_unemployment;

export 'src/client.dart';
export 'src/models.dart';
