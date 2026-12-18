import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Tarjeta {
    id: raiz
    property var pila
    property string nombre
    property string cultivo
    property string temp
    property string aire
    property string suelo
    property string luz
    property string estado
    property color colorEstado: Estilo.ok
    property bool ventilacion: false
    property bool riego: false
    property bool led: false
    property var barras: []

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 10

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 0
                Label { Layout.fillWidth: true; text: raiz.nombre; color: Estilo.texto; font.pixelSize: 20; font.bold: true }
                Label { Layout.fillWidth: true; text: raiz.cultivo; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
            }
            Etiqueta { texto: raiz.estado; colorBase: raiz.colorEstado }
        }

        GridLayout {
            Layout.fillWidth: true
            Layout.topMargin: 8
            columns: 2
            rowSpacing: 14
            columnSpacing: 10
            ColumnLayout { spacing: 0
                Label { text: "Temperatura"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
                Label { text: raiz.temp + " °C"; color: Estilo.texto; font.pixelSize: 20; font.bold: true } }
            ColumnLayout { spacing: 0
                Label { text: "Humedad del aire"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
                Label { text: raiz.aire + " %"; color: Estilo.texto; font.pixelSize: 20; font.bold: true } }
            ColumnLayout { spacing: 0
                Label { text: "Humedad del suelo"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
                Label { text: raiz.suelo + " %"; color: Estilo.texto; font.pixelSize: 20; font.bold: true } }
            ColumnLayout { spacing: 0
                Label { text: "Radiación"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
                Label { text: raiz.luz + " W/m²"; color: Estilo.texto; font.pixelSize: 20; font.bold: true } }
        }

        Item { Layout.fillHeight: true }

        Button {
            Layout.fillWidth: true
            text: "Ver detalle"
            Material.background: Estilo.primario
            Material.foreground: "white"
            onClicked: raiz.pila.push("qrc:/ZonaDetalle.qml", {
                nombre: raiz.nombre, cultivo: raiz.cultivo,
                temp: raiz.temp, aire: raiz.aire, suelo: raiz.suelo, luz: raiz.luz,
                estado: raiz.estado, colorEstado: raiz.colorEstado,
                ventilacion: raiz.ventilacion, riego: raiz.riego, led: raiz.led,
                barras: raiz.barras })
        }
    }
}
