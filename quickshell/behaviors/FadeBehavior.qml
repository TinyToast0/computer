import QtQuick 2.15

Behavior {
  id: root
  property Item fadeTarget: targetProperty.object
  SequentialAnimation {
    NumberAnimation {
      target: root.fadeTarget
      property: "opacity"
      to: 0
      easing.type: Easing.InQuad
    }
    PropertyAction { } // applies the actual color change between the two opacity animations
    NumberAnimation {
      target: root.fadeTarget
      property: "opacity"
      to: 1
      easing.type: Easing.OutQuad
    }
  }
}
