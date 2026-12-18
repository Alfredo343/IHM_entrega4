import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    property string nombre
    property string detalle
    property string textoOn: "En marcha"
    property string textoOff: "Parado"
    property bool activo: false

    implicitHeight: 58

    RowLayout {
        anchors.fill: parent
        spacing: 12
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1
            Label { Layout.fillWidth: true; text: raiz.nombre; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; font.bold: true }
            Label { Layout.fillWidth: true; text: raiz.detalle; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
        }
        Label {
            text: raiz.activo ? raiz.textoOn : raiz.textoOff
            color: raiz.activo ? Estilo.ok : Estilo.textoSuave
            font.pixelSize: Estilo.fuentePequena
        }
        Switch { checked: raiz.activo; focusPolicy: Qt.NoFocus; Inerte {} }
    }

    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 1
        color: Estilo.borde
    }
}
