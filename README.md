# 🌤️ SilkWeather

**SilkWeather** is a premium, high-fidelity Flutter weather application that combines modern **Neomorphic (Soft UI)** aesthetics with real-time weather data. Inspired by the "Silk" design system, it provides a tactile, dimensional experience with smooth **Lottie animations** and a sleek indigo-toned interface.

---

## ✨ Features

- **Neomorphic UI**: A fully realized "Silk" design system with soft extruded shadows and tactile interactive elements.
- **Real-Time Weather**: Live data powered by the **Open-Meteo API** (No API key required!).
- **Location Aware**: Automatic device location detection with manual search fallback.
- **Dynamic Animations**: High-quality **Lottie animations** that change based on current weather conditions (Sunny, Rainy, Snowy, etc.).
- **7-Day Forecast**: Weekly outlook with min/max temperature gradients.
- **Hourly Outlook**: 24-hour temperature and precipitation strip with a custom-painted line chart.
- **City Search**: Global city search with the ability to "bookmark" and save your favorite locations locally.
- **Detailed Insights**: Deep dive into UV Index, Humidity, Visibility, Pressure, and Sun schedules (Sunrise/Sunset).

---

## 🛠️ Technology Stack

- **Framework**: [Flutter](https://flutter.dev/) (SDK ^3.11.0)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Theming**: Custom Neomorphic Design Tokens with [Google Fonts (Plus Jakarta Sans)](https://pub.dev/packages/google_fonts)
- **Animations**: [Lottie](https://pub.dev/packages/lottie) & [Flutter Animate](https://pub.dev/packages/flutter_animate)
- **Geospatial**: [Geolocator](https://pub.dev/packages/geolocator) & [Geocoding](https://pub.dev/packages/geocoding)
- **Networking**: [HTTP](https://pub.dev/packages/http)
- **Persistence**: [Shared Preferences](https://pub.dev/packages/shared_preferences)

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed on your machine.
- An IDE (VS Code, Android Studio) or a terminal.
- An Android/iOS emulator or a physical device.

### Installation

1.  **Clone the repository**:
    ```bash
    git clone <repository-url>
    cd weather_app_flutter
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the app**:
    ```bash
    flutter run
    ```

---

## 📁 Project Structure

```text
lib/
├── core/
│   ├── constants/    # API URLs and app-wide config
│   ├── theme/        # Silk Neomorphic tokens & ThemeData
│   └── utils/        # Weather code mappers & formatting
├── data/
│   ├── models/       # Weather, Forecast, and City data classes
│   └── services/     # API & Location logic
├── providers/        # WeatherProvider (State Management)
├── widgets/          # Reusable Neomorphic UI components
└── screens/          # Home, Forecast, Search, and Details screens
```

---

## 📜 License

Created by **Antigravity** (Advanced Agentic AI). Inspired by the **Stitch Animated Weather App Design**.
