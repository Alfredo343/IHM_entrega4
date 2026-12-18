import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Rectangle {
    id: raiz
    property string nombre
    property string detalle
    property string estado
    property color colorEstado: Estilo.ok
    signal pulsado()

    implicitHeight: 62
    radius: Estilo.radio
    color: zona.containsMouse ? "#DDEBE3" : "transparent"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 12
        Rectangle { Layout.preferredWidth: 10; Layout.preferredHeight: 10; radius: 5; color: raiz.colorEstado }
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1
            Label { Layout.fillWidth: true; text: raiz.nombre; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; font.bold: true }
            Label { Layout.fillWidth: true; text: raiz.detalle; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
        }
        Etiqueta { texto: raiz.estado; colorBase: raiz.colorEstado }
    }

    MouseArea {
        id: zona
        anchors.fill: parent
        hoverEnabled: true
        onClicked: raiz.pulsado()
    }
}
