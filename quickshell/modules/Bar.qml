import Quickshell
import QtQuick

Scope {
  Variants {
    model: Quickshell.screens
    delegate: Component {
      PanelWindow {
        id: main
        required property var modelData
        screen: modelData

        readonly property int startWorkspace: modelData.name === "DP-2" ? 6 : 1
        readonly property int workspaceCount: 5
        anchors {
          top: true
          left: true
          right: true
        }
        color: "transparent"
        implicitHeight: 35

        Clock {
          anchors {
            right: audioWidget.right
            top: parent.top
            rightMargin: 35
            topMargin: 5
          }
        }

        Mpris {
          anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.top
            topMargin: 5
          }
        }

        Audio {
          id: audioWidget
          anchors {
            top: parent.top
            topMargin: 20
            right: notifWidget.right
            rightMargin: 85
          }

        }

        Notifs {
          id: notifWidget
          anchors {
            top: parent.top
            right: parent.right
            margins: 5
          }
        }

        Rectangle {
          id: leftBox
          anchors.left: parent.left
          anchors.leftMargin: 3
          anchors.verticalCenter: parent.verticalCenter
          height: 25
          width: 129
          color: "transparent"
          Workspaces {}
        }

      }
    }
  }
}
