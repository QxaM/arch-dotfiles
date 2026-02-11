//@ pragma IconTheme Papirus-Dark

pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: weatherIcons

  readonly property var clear: ({
      day: Quickshell.iconPath('weather-clear'),
      night: Quickshell.iconPath('weather-clear-night')
    })

  readonly property var mainlyClear: ({
      day: Quickshell.iconPath('weather-clouds'),
      night: Quickshell.iconPath('weather-clouds-night')
    })
  readonly property var partlyCloudy: ({
      day: Quickshell.iconPath('weather-few-clouds'),
      night: Quickshell.iconPath('weather-few-clouds-nigth')
    })
  readonly property var overcast: ({
      day: Quickshell.iconPath('weather-overcast'),
      night: Quickshell.iconPath('weather-overcast')
    })

  readonly property var fog: ({
      day: Quickshell.iconPath('weather-fog'),
      night: Quickshell.iconPath('weather-fog')
    })
  readonly property var depositingRimeFog: ({
      day: Quickshell.iconPath('weather-fog'),
      night: Quickshell.iconPath('weather-fog')
    })

  readonly property var drizzleLight: ({
      day: Quickshell.iconPath('weather-showers-scattered-day'),
      night: Quickshell.iconPath('weather-showers-scattered-night')
    })
  readonly property var drizzleModerate: ({
      day: Quickshell.iconPath('weather-showers-scattered-day'),
      night: Quickshell.iconPath('weather-showers-scattered-night')
    })
  readonly property var drizzleDense: ({
      day: Quickshell.iconPath('weather-showers-scattered-day'),
      night: Quickshell.iconPath('weather-showers-scattered-night')
    })

  readonly property var freezingDrizzleLight: ({
      day: Quickshell.iconPath('weather-freezing-rain'),
      night: Quickshell.iconPath('weather-freezing-rain')
    })
  readonly property var freezingDrizzleDense: ({
      day: Quickshell.iconPath('weather-freezing-rain'),
      night: Quickshell.iconPath('weather-freezing-rain')
    })

  readonly property var rainSlight: ({
      day: Quickshell.iconPath('weather-showers-day'),
      night: Quickshell.iconPath('weather-showers-night')
    })
  readonly property var rainModerate: ({
      day: Quickshell.iconPath('weather-showers-day'),
      night: Quickshell.iconPath('weather-showers-night')
    })
  readonly property var rainHeavy: ({
      day: Quickshell.iconPath('weather-showers-day'),
      night: Quickshell.iconPath('weather-showers-night')
    })

  readonly property var freezingRainLight: ({
      day: Quickshell.iconPath('weather-freezing-rain'),
      night: Quickshell.iconPath('weather-freezing-rain')
    })
  readonly property var freezingRainHeavy: ({
      day: Quickshell.iconPath('weather-freezing-rain'),
      night: Quickshell.iconPath('weather-freezing-rain')
    })

  readonly property var snowSlight: ({
      day: Quickshell.iconPath('weather-snow-scattered-day'),
      night: Quickshell.iconPath('weather-snow-scattered-night')
    })
  readonly property var snowModerate: ({
      day: Quickshell.iconPath('weather-snow-scattered-day'),
      night: Quickshell.iconPath('weather-snow-scattered-night')
    })
  readonly property var snowHeavy: ({
      day: Quickshell.iconPath('weather-snow-scattered'),
      night: Quickshell.iconPath('weather-snow-scattered')
    })

  readonly property var snowGrains: ({
      day: Quickshell.iconPath('weather-hail'),
      night: Quickshell.iconPath('weather-hail')
    })

  readonly property var rainShowerSlight: ({
      day: Quickshell.iconPath('weather-showers'),
      night: Quickshell.iconPath('weather-showers')
    })
  readonly property var rainShowerModerate: ({
      day: Quickshell.iconPath('weather-showers'),
      night: Quickshell.iconPath('weather-showers')
    })
  readonly property var rainShowerViolent: ({
      day: Quickshell.iconPath('weather-showers'),
      night: Quickshell.iconPath('weather-showers')
    })

  readonly property var snowShowerSlight: ({
      day: Quickshell.iconPath('weather-snow'),
      night: Quickshell.iconPath('weather-snow')
    })
  readonly property var snowShowerViolent: ({
      day: Quickshell.iconPath('weather-snow'),
      night: Quickshell.iconPath('weather-snow')
    })

  readonly property var storm: ({
      day: Quickshell.iconPath('weather-storm-day'),
      night: Quickshell.iconPath('weather-storm-night')
    })

  readonly property var hailStormSlight: ({
      day: Quickshell.iconPath('weather-hail'),
      night: Quickshell.iconPath('weather-hail')
    })
  readonly property var hailStormHeavy: ({
      day: Quickshell.iconPath('weather-hail'),
      night: Quickshell.iconPath('weather-hail')
    })

  readonly property var weatherUnknown: ({
    day: Quickshell.iconPath('weather-none-available'),
    night: Quickshell.iconPath('weather-none-available')
  })

  
  readonly property var weather: ({
    clear: weatherIcons.clear,
    mainlyClear: weatherIcons.mainlyClear,
    partlyCloudy: weatherIcons.partlyCloudy,
    overcast: weatherIcons.overcast,
    fog: weatherIcons.fog,
    depositingRimeFog: weatherIcons.depositingRimeFog,
    drizzleLight: weatherIcons.drizzleLight,
    drizzleModerate: weatherIcons.drizzleModerate,
    drizzleDense: weatherIcons.drizzleDense,
    freezingDrizzleLight: weatherIcons.freezingDrizzleLight,
    freezingDrizzleDense: weatherIcons.freezingDrizzleDense,
    rainSlight: weatherIcons.rainSlight,
    rainModerate: weatherIcons.rainModerate,
    rainHeavy: weatherIcons.rainHeavy,
    freezingRainLight: weatherIcons.freezingRainLight,
    freezingRainHeavy: weatherIcons.freezingRainHeavy,
    snowSlight: weatherIcons.snowSlight,
    snowModerate: weatherIcons.snowModerate,
    snowHeavy: weatherIcons.snowHeavy,
    snowGrains: weatherIcons.snowGrains,
    rainShowerSlight: weatherIcons.rainShowerSlight,
    rainShowerModerate: weatherIcons.rainShowerModerate,
    rainShowerViolent: weatherIcons.rainShowerViolent,
    snowShowerSlight: weatherIcons.snowShowerSlight,
    snowShowerViolent: weatherIcons.snowShowerViolent,
    storm: weatherIcons.storm,
    hailStormSlight: weatherIcons.hailStormSlight,
    hailStormHeavy: weatherIcons.hailStormHeavy,
    weatherUnknown: weatherIcons.weatherUnknown
  })

  readonly property var weatherCodes: ({
    0: weatherIcons.weather.clear,
    1: weatherIcons.weather.mainlyClear,
    2: weatherIcons.weather.partlyCloudy,
    3: weatherIcons.weather.overcast,
    45: weatherIcons.weather.fog,
    48: weatherIcons.weather.depositingRimeFog,
    51: weatherIcons.weather.drizzleLight,
    53: weatherIcons.weather.drizzleModerate,
    55: weatherIcons.weather.drizzleDense,
    56: weatherIcons.weather.freezingDrizzleLight,
    57: weatherIcons.weather.freezingDrizzleDense,
    61: weatherIcons.weather.rainSlight,
    63: weatherIcons.weather.rainModerate,
    65: weatherIcons.weather.rainHeavy,
    66: weatherIcons.weather.freezingRainLight,
    67: weatherIcons.weather.freezingRainHeavy,
    71: weatherIcons.weather.snowSlight,
    73: weatherIcons.weather.snowModerate,
    75: weatherIcons.weather.snowHeavy,
    77: weatherIcons.weather.snowGrains,
    80: weatherIcons.weather.rainShowerSlight,
    81: weatherIcons.weather.rainShowerModerate,
    82: weatherIcons.weather.rainShowerViolent,
    85: weatherIcons.weather.snowShowerSlight,
    86: weatherIcons.weather.snowShowerViolent,
    95: weatherIcons.weather.storm,
    96: weatherIcons.weather.hailStormSlight,
    99: weatherIcons.weather.hailStormHeavy,
  })

  function getWeatherIcon(weatherCode, isDay) {
    const weatherIcon = weatherCodes[weatherCode];

    if (!weatherIcon) {
      return getDaytimeIcon(weather.weatherUnknown, isDay);
    }

    return getDaytimeIcon(weatherIcon, isDay);
  }

  function getDaytimeIcon(weatherType, isDay) {
    return isDay ? weatherType.day : weatherType.night;
  }
}
