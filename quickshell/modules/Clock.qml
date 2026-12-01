import Quickshell
import QtQuick

Rectangle {
  id: mouseRect
  implicitHeight: 30
  implicitWidth: clockText.implicitWidth + 40
  radius: 15
  border.color: Colors.accent2
  border.width: 3
  clip: true
  color: Colors.background

  Behavior on implicitWidth {
    NumberAnimation {
      duration: 150
      easing.type: Easing.OutQuad
    }
  }
  Item {
    anchors.fill: parent
    SystemClock {
      id: clock
      precision: SystemClock.Seconds
    }
    Text {
      id: clockText
      color: Colors.foreground
      anchors.centerIn: parent
      text: mouseClock.containsMouse ? Qt.formatDateTime(clock.date, "ddd dd MMM - hh:mm") : Qt.formatDateTime(clock.date, "hh:mm")
      font.bold: true
      font.pixelSize: 15
    }
  }
  MouseArea {
    id: mouseClock
    anchors.fill: parent
    hoverEnabled: true
  }
}
