import Quickshell
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Controls

Item {
  id: main

  PwObjectTracker {
    objects: [Pipewire.defaultAudioSink, Pipewire.nodes]
  }
  readonly property var defaultSink: Pipewire.defaultAudioSink
  readonly property var audioData: defaultSink ? defaultSink.audio : null
  property bool menuOpen: false

  Button {
    id: openButton
    anchors.centerIn: parent

    background: Rectangle {
      implicitHeight: 30
      implicitWidth: 50
      color: Colors.background
      border.color: Colors.accent2
      border.width: 3
      radius: 15
    }
    contentItem: Text {
      anchors.top: parent.top
      anchors.right: parent.right
      anchors.rightMargin: -8
      anchors.topMargin: 3
      font.pixelSize: 16
      color: Colors.foreground
      clip: false
      text: "♫"
    }
    onClicked: menuOpen = !menuOpen

    PanelWindow {
      id: panelWindow
      visible: menuOpen
      color: "transparent"
      implicitWidth: 300
      implicitHeight: 75

      anchors {
        top: true
        right: true
      }
      margins {
        top: 5
        right: 10
      }

      Rectangle {
        anchors.fill: parent

        color: Colors.background
        border.color: Colors.accent2
        border.width: 4
        radius: 15
      }
      Column {
        id: selector
        anchors {
          top: parent.top
          topMargin: 5
          left: parent.left
          leftMargin: 5
          right: parent.right
          rightMargin: 5
        }
        spacing: 4

        Repeater {
          model: Pipewire.nodes.values.filter(node => {
            const isSink = (node.type & PwNodeType.Audio) && (node.type & PwNodeType.Sink);
            const desc = node.description || "";

            const matchesTarget = desc.includes("Astro A50 Chat") || desc.includes("Built-in Audio Analog Stereo");

            return isSink && matchesTarget;
          })

          delegate: Rectangle {
            anchors {
              horizontalCenter: parent.horizontalCenter
            }

            width: selector.width - 30
            height: 30
            radius: 15

            color: Colors.background
            border.color: Colors.accent2
            border.width: 3

            Text {
              anchors.centerIn: parent
              font.pointSize: 8
              text: modelData.description || modelData.name || "Unknown Output"
              color: Colors.foreground
            }

            MouseArea {
              anchors.fill: parent
              onClicked: {
                Pipewire.preferredDefaultAudioSink = modelData
                onClicked: menuOpen = !menuOpen
              }
            }
          }
        }
      }
    }
  }
}
