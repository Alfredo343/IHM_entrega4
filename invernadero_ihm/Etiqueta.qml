import QtQuick
import QtQuick.Controls
import "estilo"

Rectangle {
    id: raiz
    property string texto
    property color colorBase: Estilo.ok

    implicitWidth: lbl.implicitWidth + 22
    implicitHeight: 24
    radius: 12
    color: Qt.rgba(colorBase.r, colorBase.g, colorBase.b, 0.14)

    Label {
        id: lbl
        anchors.centerIn: parent
        text: raiz.texto
        color: raiz.colorBase
        font.pixelSize: Estilo.fuentePequena
        font.bold: true
    }
}
