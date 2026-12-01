import QtQuick
import Quickshell
import QtQuick.Controls
import Quickshell.Services.Mpris

Button {
  spacing: 5          
  readonly property list<MprisPlayer> allPlayers: Mpris.players.values
  readonly property MprisPlayer spotifyPlayer: {
    for (var i = 0; i < allPlayers.length; i++) {
      if (allPlayers[i].dbusName.includes("spotify")) {
        return allPlayers[i];
      }
    }
    return null;
  }

  implicitWidth: mainText.width + 25
  implicitHeight: 30
  Behavior on implicitWidth {
    NumberAnimation {
      duration: 150
      easing.type: Easing.OutQuad
    }
  }
  Text {
    id: mainText
    anchors.centerIn: parent
    text: spotifyPlayer ? (spotifyPlayer.trackTitle + " - " + spotifyPlayer.trackArtist) : "No music Playing"
    color: Colors.foreground
    font.bold: true
    font.pixelSize: 12
  }
  background: Rectangle {
    color: Colors.background
    border.color: Colors.accent2
    border.width: 3
    radius: 15
  }

  property bool menuOpen: false

  onClicked: {
    menuOpen = !menuOpen
  }
  PanelWindow {
    id: window
    visible: menuOpen
    anchors {
      top: true
      right: true
    }
    margins {
      top: 5
      right: 761
    }
    implicitHeight: 200
    implicitWidth: 400
    color: "transparent"
    Rectangle {
      anchors.fill: parent
      color: Colors.background
      border.color: Colors.accent2
      border.width: 4
      radius: 15

      Visualizer {
        x: 10
        y: 145
        implicitHeight: 50
        implicitWidth: 388
      }
      Rectangle {
        anchors {
          top: parent.top
          topMargin: 7
          horizontalCenter: parent.horizontalCenter
        }
        implicitWidth: 240
        implicitHeight: 25
        radius: 15
        border.color: Colors.accent2
        color: Colors.background
        border.width: 3
        Text {
          anchors.centerIn: parent
          text: spotifyPlayer ? (spotifyPlayer.trackTitle + " - " + spotifyPlayer.trackArtist) : "No music Playing"
          color: Colors.foreground
          font.bold: true
          font.pixelSize: 12
        }
      }
      Button {
        id: prevButton
        anchors {
          left: parent.left
          top: parent.top
          leftMargin: 10
          topMargin: 7
        }
        background: Rectangle {
          color: Colors.background
          border.color: Colors.accent2
          radius: 15
          border.width: 3
        }
        implicitHeight: 25
        implicitWidth: 50
      }

      Button {
        id: nextButton
        anchors {
          right: parent.right
          top: parent.top
          rightMargin: 10
          topMargin: 7
        }
        background: Rectangle {
          color: Colors.background
          border.color: Colors.accent2
          radius: 15
          border.width: 3
        }
        implicitHeight: 25
        implicitWidth: 50
      }
    }
  }
}
