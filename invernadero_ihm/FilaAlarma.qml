import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    property color severidad: Estilo.peligro
    property string titulo
    property string detalle
    property string hora
    property bool activa: true
    property bool mostrarBoton: true

    implicitHeight: 62

    RowLayout {
        anchors.fill: parent
        spacing: 12
        Rectangle { Layout.preferredWidth: 10; Layout.preferredHeight: 10; radius: 5; color: raiz.severidad }
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 1
            Label { Layout.fillWidth: true; text: raiz.titulo; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; font.bold: true }
            Label { Layout.fillWidth: true; text: raiz.detalle; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
        }
        Label { text: raiz.hora; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
        Button { visible: raiz.activa && raiz.mostrarBoton; text: "Reconocer"; flat: true; Material.foreground: Estilo.primario; focusPolicy: Qt.NoFocus; Inerte {} }
        Label { visible: !raiz.activa; text: "Cerrada"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
    }

    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 1
        color: Estilo.borde
    }
}
