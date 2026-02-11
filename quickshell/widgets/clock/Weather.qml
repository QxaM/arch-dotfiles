import QtQuick
import QtQuick.Layouts
import "../../styles"
import "../../processes"
import "../../components"

PopupContent {
  id: weather

  content: Column {
    id: weatherData

    anchors.centerIn: parent

    padding: Style.outerMargin

    Image {
      id: weatherIcon

      anchors.horizontalCenter: parent.horizontalCenter

      source: WeatherIcons.getWeatherIcon(WeatherProcess.weatherCode, WeatherProcess.isDay)
    }

    RowLayout {
      id: mainTemperature

      anchors.horizontalCenter: parent.horizontalCenter
      spacing: 0

      Text {
        id: temperature

        text: WeatherProcess.temperature
        font.pixelSize: Style.textXL
        font.weight: Style.fontExtrabold
        color: Style.textColor
      }

      Text {
        id: temperatureUnit

        text: "°C"
        font.pixelSize: Style.textXL
        color: Style.textColor
      }
    }

    Grid {
      columns: 3
      columnSpacing: Style.weatherColumnSpacing
      rowSpacing: Style.weatherRowSpacing
      topPadding: Style.outerMargin
      bottomPadding: Style.outerMargin

      horizontalItemAlignment: Grid.AlignHCenter
      verticalItemAlignment: Grid.AlignVCenter

      Text {

        text: "App."
        color: Style.textColor
        font.pixelSize: Style.textNormal
        font.weight: Style.fontWeight
      }

      Text {
        text: "Wind"
        color: Style.textColor
        font.pixelSize: Style.textNormal
        font.weight: Style.fontWeight
      }

      Text {
        text: "Gusts"
        color: Style.textColor
        font.pixelSize: Style.textNormal
        font.weight: Style.fontWeight
      }

      Text {
        text: WeatherProcess.apparentTemperature + "°C"
        color: Style.textColor
        font.pixelSize: Style.textNormal
      }

      Text {
        text: WeatherProcess.wind + " km/h"
        color: Style.textColor
        font.pixelSize: Style.textNormal
      }

      Text {
        text: WeatherProcess.windGusts + " km/h"
        color: Style.textColor
        font.pixelSize: Style.textNormal
      }
    }
  }
}
