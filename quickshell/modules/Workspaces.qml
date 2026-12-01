import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

RowLayout {
  anchors.fill: parent
  anchors.leftMargin: 4

  Repeater {
    model: main.workspaceCount

    delegate: Rectangle {
      color: Colors.background
      implicitWidth: Math.max(20, workspaceText.implicitWidth + 19)
      implicitHeight: 25
      radius: 13
      border.color: Colors.accent2
      border.width: 3

      readonly property int workspaceId: main.startWorkspace + index
      property bool isActive: Hyprland.focusedWorkspace?.id === workspaceId

      Text {
        id: workspaceText
        anchors.fill: parent
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        color: isActive ? Colors.foreground : (Qt.darker(Colors.foreground, 2))
        text: parent.workspaceId.toString()
        font {
          pixelSize: 14
          bold: true
        }
      }
    }
  }
  Item {
    Layout.fillWidth: true
  }
}
