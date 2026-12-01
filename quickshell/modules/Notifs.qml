import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications
import "../behaviors"

Button {
  id: main

  property bool notifOpen: false

  implicitWidth: 50
  implicitHeight: 30
  onClicked: main.notifOpen = !main.notifOpen

  background: Rectangle {
    color: main.notifOpen ? Colors.accent2 : Colors.background
    FadeBehavior on color {}
    border.color: Colors.accent2
    border.width: 3
    radius: 15
  }
  contentItem: Text {
    text: "🔔︎ "+ server.trackedNotifications.values.length
    color: main.notifOpen ? Colors.background : Colors.foreground
    font.bold: true
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
  }
  NotificationServer {
    id: server
    bodySupported: true
    actionsSupported: true
    onNotification: (notification) => {
      notification.tracked = true
    }
  }
  PanelWindow {
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "qs-notifications"
    anchors {
      top: true
      right: true
    }
    margins {
      top: 5
      right: 800
    }
    width: 350
    implicitHeight: Math.max(notifColumn.implicitHeight, 10)
    color: "transparent"

    visible: server.trackedNotifications.values.length > 0

    ColumnLayout {
      id: notifColumn
      width: parent.width
      spacing: 10

      Repeater {
        model: server.trackedNotifications
        delegate: Rectangle {
          id: card
          required property Notification modelData
          property bool popupVisible: true

          Timer {
            interval: 5000
            running: true
            onTriggered: card.popupVisible = false
          }
          visible: popupVisible
          FadeBehavior on visible {}

          Layout.fillWidth: true
          implicitHeight: contentCol.implicitHeight + 24
          color: Colors.background
          radius: 10
          border.color: Colors.foreground
          border.width: 4

          ColumnLayout {
            id: contentCol
            anchors {
              left: parent.left
              right: parent.right
              top: parent.top
              margins: 12
            }
            spacing: 4

            Text {
              text: modelData.appName || "System"
              color: Colors.foreground
              font.pixelSize: 12
              font.bold: true
            }
            Text {
              text: modelData.summary
              color: Colors.accent2
              font.pixelSize: 16
              font.bold: true
              Layout.fillWidth: true
              wrapMode: Text.WordWrap
            }
            Text {
              text: modelData.body
              color: Colors.foreground
              font.pixelSize: 14
              Layout.fillWidth: true
              wrapMode: Text.WordWrap
              visible: text !== ""
            }
          }

          MouseArea {
            anchors.fill: parent
            onClicked: modelData.dismiss()
          }
        }
      }
    }
  }
  PanelWindow {
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "qs-notif-history"
    visible: main.notifOpen

    anchors {
      top: true
      right: true
    }
    margins {
      top: 5
      right: 10
    }

    width: 360
    implicitHeight: 450
    color: "transparent"

    Rectangle {
      anchors.fill: parent
      color: Colors.background
      radius: 10
      border.color: Colors.accent2
      border.width: 4

      ColumnLayout {
        anchors.fill: parent
        anchors.margins: 14
        spacing: 10

        RowLayout {
          Layout.fillWidth: true
          Text {
            text: "Notifications"
            color: Colors.accent2
            font.pixelSize: 16
            font.bold: true
            Layout.fillWidth: true
          }
          Button {
            implicitWidth: 43
            implicitHeight: 25
            contentItem: Text {
              horizontalAlignment: Text.AlignHCenter
              text: "Clear"
              color: Colors.foreground
            }
            visible: server.trackedNotifications.values.length > 0
            background: Rectangle {
              color: Colors.background
              border.color: Colors.accent2
              border.width: 3
              radius: 15
            }
            onClicked: {
              var list = server.trackedNotifications.values
              for (var i = list.length - 1; i >= 0; i--) {
                list[i].dismiss()
              }
            }
          }
        }

        Text {
          text: "No notifications"
          font.pixelSize: 20
          color: Colors.foreground
          Layout.alignment: Qt.AlignCenter
          Layout.fillHeight: true
          verticalAlignment: Text.AlignVCenter
          visible: server.trackedNotifications.values.length === 0
        }

        ListView {
          Layout.fillWidth: true
          Layout.fillHeight: true
          clip: true
          spacing: 8
          visible: server.trackedNotifications.values.length > 0
          model: server.trackedNotifications

          delegate: Rectangle {
            required property Notification modelData
            width: ListView.view.width
            implicitHeight: historyCol.implicitHeight + 20
            color: Colors.background
            radius: 8
            border.color: Colors.accent2
            border.width: 2
            MouseArea {
              anchors.fill: parent
              onClicked: modelData.dismiss()
            }

            ColumnLayout {
              id: historyCol
              anchors {
                left: parent.left
                right: parent.right
                top: parent.top
                margins: 10
              }
              spacing: 4

              RowLayout {
                Layout.fillWidth: true
                Text {
                  text: modelData.appName || "System"
                  color: Colors.foreground
                  font.pixelSize: 11
                  font.bold: true
                  Layout.fillWidth: true
                }
              }

              Text {
                text: modelData.summary
                color: Colors.accent2
                font.pixelSize: 14
                font.bold: true
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
              }

              Text {
                text: modelData.body
                color: Colors.foreground
                font.pixelSize: 12
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                visible: text !== ""
              }
            }
          }
        }
      }
    }
  }
}
