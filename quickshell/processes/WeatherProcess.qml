pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
  id: weatherStatus

  property int weatherCode
  property string temperature
  property string apparentTemperature
  property bool isDay
  property string wind
  property string windGusts

  Process {
    id: weatherProcess

    command: ["curl", "-s", "https://api.open-meteo.com/v1/forecast?latitude=52.24070921038243&longitude=20.967832236740513&current=temperature_2m,apparent_temperature,is_day,weather_code,wind_speed_10m,wind_gusts_10m&timezone=Europe%2FBerlin"]
    running: true

    stdout: StdioCollector {
      onStreamFinished: {
        const rawWeatherData = this.text;
        const rawWeather = JSON.parse(rawWeatherData);

        weatherStatus.weatherCode = rawWeather.current.weather_code;
        weatherStatus.temperature = rawWeather.current.temperature_2m.toFixed(1);
        weatherStatus.apparentTemperature = rawWeather.current.apparent_temperature.toFixed(1);
        weatherStatus.isDay = rawWeather.current.is_day;
        weatherStatus.wind = rawWeather.current.wind_speed_10m.toFixed(0);
        weatherStatus.windGusts = rawWeather.current.wind_gusts_10m.toFixed(0);
      }
    }
  }

  Timer {
    interval: 450000
    running: true
    repeat: true
    onTriggered: weatherProcess.running = true
  }
}
