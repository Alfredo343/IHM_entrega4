import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz
    signal irAZonas()
    signal irAAlarmas()

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        ColumnLayout {
            spacing: 2
            Label { text: "Resumen de los invernaderos"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
            Label { text: "Estado general de los 3 invernaderos (tomate y pimiento)"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Estilo.separacion
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Tª interior media"; valor: "8.7"; unidad: "°C"; estado: Estilo.peligro }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Humedad aire"; valor: "67"; unidad: "%" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Humedad suelo"; valor: "42"; unidad: "%" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Radiación"; valor: "85"; unidad: "W/m²" }
            Indicador { Layout.fillWidth: true; Layout.preferredWidth: 1; titulo: "Tª exterior"; valor: "9.8"; unidad: "°C" }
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
                    spacing: 8
                    Label { text: "Invernaderos"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaZona { Layout.fillWidth: true; nombre: "Invernadero 1 · Tomate"; detalle: "12.4 °C · humedad 63 %"; estado: "Normal"; colorEstado: Estilo.ok; onPulsado: raiz.irAZonas() }
                    FilaZona { Layout.fillWidth: true; nombre: "Invernadero 2 · Pimiento"; detalle: "1.8 °C · humedad 78 %"; estado: "Helada crítica"; colorEstado: Estilo.peligro; onPulsado: raiz.irAZonas() }
                    FilaZona { Layout.fillWidth: true; nombre: "Invernadero 3 · Tomate"; detalle: "11.9 °C · humedad 60 %"; estado: "Normal"; colorEstado: Estilo.ok; onPulsado: raiz.irAZonas() }
                    Item { Layout.fillHeight: true }
                    Button { text: "Ver todos los invernaderos"; flat: true; Material.foreground: Estilo.primario; onClicked: raiz.irAZonas() }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 2
                spacing: Estilo.separacion

                Tarjeta {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 8
                        Label { text: "Alarmas activas"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        FilaAlarma { Layout.fillWidth: true; mostrarBoton: false; severidad: Estilo.peligro; titulo: "Helada en Invernadero 2"; detalle: "Inv. 2 · 1.8 °C (umbral 2 °C)"; hora: "03:12" }
                        FilaAlarma { Layout.fillWidth: true; mostrarBoton: false; severidad: Estilo.aviso; titulo: "Sensor sin datos"; detalle: "Inv. 3 · Humedad suelo S1"; hora: "03:20" }
                        Item { Layout.fillHeight: true }
                        Button { text: "Ir a alarmas"; flat: true; Material.foreground: Estilo.primario; onClicked: raiz.irAAlarmas() }
                    }
                }
                Tarjeta {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 8
                        Label { text: "Actuadores en marcha"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        Label { text: "Bomba principal · Inv. 1"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase }
                        Label { text: "Ventanas cenitales · Inv. 2"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase }
                        Label { text: "Calefacción · Inv. 2"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase }
                        Item { Layout.fillHeight: true }
                    }
                }
            }
        }
    }
}