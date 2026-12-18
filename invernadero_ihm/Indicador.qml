import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Rectangle {
    id: raiz
    property string titulo
    property string valor
    property string unidad
    property color estado: Estilo.ok

    implicitHeight: 88
    radius: Estilo.radioGrande
    color: Estilo.superficie
    border.color: Estilo.borde

    Rectangle {
        width: 5
        height: parent.height - 28
        anchors.verticalCenter: parent.verticalCenter
        radius: 3
        color: raiz.estado
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 14
        anchors.leftMargin: 20
        spacing: 2
        Label { text: raiz.titulo; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
        RowLayout {
            spacing: 5
            Label { text: raiz.valor; color: Estilo.texto; font.pixelSize: Estilo.fuenteValor; font.bold: true }
            Label { text: raiz.unidad; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase; Layout.alignment: Qt.AlignBottom; Layout.bottomMargin: 5 }
        }
    }
}
