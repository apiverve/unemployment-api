# Unemployment Rate API - Dart/Flutter Client

Unemployment Rate looks up labor statistics by two- or three-letter ISO country code. It returns the country name, reporting year, and record count, with paid plans adding historical annual rates. With changes=true it also returns whether unemployment rose or fell, and on paid plans the previous year and its rate, the 1- and 5-year change in percentage points, and the 5-year high, low and average.

[![pub package](https://img.shields.io/pub/v/apiverve_unemployment.svg)](https://pub.dev/packages/apiverve_unemployment)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Unemployment Rate API](https://apiverve.com/marketplace/unemployment?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_unemployment: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_unemployment/apiverve_unemployment.dart';

void main() async {
  final client = UnemploymentClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'country': 'USA',
      'year': 2023,
      'changes': true
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "country": "USA",
    "countryName": "United States",
    "year": 2025,
    "count": 1,
    "historical": [
      {
        "year": 2025,
        "rate": 4.2
      }
    ],
    "previousYear": 2024,
    "changeDirection": "up",
    "previousRate": 4.02,
    "change1y": 0.18,
    "change5y": -3.85,
    "high5y": 5.35,
    "low5y": 3.64,
    "average5y": 4.172
  },
  "code": 200
}
```

## API Reference

- **API Home:** [Unemployment Rate API](https://apiverve.com/marketplace/unemployment?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/unemployment](https://docs.apiverve.com/ref/unemployment?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
