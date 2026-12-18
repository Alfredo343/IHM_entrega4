import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    property string title: nombre
    property string nombre: ""
    property string cultivo: ""
    property string temp: ""
    property string aire: ""
    property string suelo: ""
    property string luz: ""
    property string estado: ""
    property color colorEstado: Estilo.ok
    property bool ventilacion: false
    property bool riego: false
    property bool led: false
    property var barras: []

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2
                Label { Layout.fillWidth: true; text: raiz.nombre; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
                Label { Layout.fillWidth: true; text: raiz.cultivo; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
            }
            Etiqueta { texto: raiz.estado; colorBase: raiz.colorEstado }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Estilo.separacion
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Tª interior"; valor: raiz.temp; unidad: "°C"; estado: raiz.colorEstado }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Humedad aire"; valor: raiz.aire; unidad: "%" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Humedad suelo"; valor: raiz.suelo; unidad: "%" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Radiación"; valor: raiz.luz; unidad: "W/m²" }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: Estilo.separacion

            Tarjeta {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 3
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 10
                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: "Tendencia de temperatura"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true; Layout.fillWidth: true }
                        TabBar {
                            Layout.preferredWidth: 280
                            TabButton { text: "24 h"; focusPolicy: Qt.NoFocus }
                            TabButton { text: "7 días"; focusPolicy: Qt.NoFocus }
                            TabButton { text: "30 días"; focusPolicy: Qt.NoFocus }
                            Inerte {}
                        }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        spacing: 8
                        Repeater {
                            model: raiz.barras
                            Item {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Rectangle {
                                    anchors.bottom: parent.bottom
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    width: parent.width * 0.65
                                    height: parent.height * modelData / 20
                                    radius: 4
                                    color: modelData <= 2 ? Estilo.peligro : Estilo.primario
                                }
                            }
                        }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: "Hace 24 h"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena; Layout.fillWidth: true }
                        Label { text: "Ahora"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuentePequena }
                    }
                }
            }

            Tarjeta {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 2
                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 18
                    spacing: 8
                    Label { text: "Actuadores del invernadero"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Ventanas cenitales"; detalle: "Apertura / cierre"; activo: raiz.ventilacion }
                    FilaActuador { Layout.fillWidth: true; nombre: "Válvula de riego"; detalle: "Riego por sectores"; activo: raiz.riego }
                    FilaActuador { Layout.fillWidth: true; nombre: "Calefacción"; detalle: "Protección helada"; activo: raiz.led }
                    Item { Layout.fillHeight: true }
                }
            }
        }
    }
}