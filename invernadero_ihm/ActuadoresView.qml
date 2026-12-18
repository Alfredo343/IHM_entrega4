import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        RowLayout {
            Layout.fillWidth: true
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2
                Label { text: "Control de actuadores"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
                Label { text: "Estado y modo AUTO/MANUAL de los equipos"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
            }
            RadioButton { text: "Automático"; checked: true; focusPolicy: Qt.NoFocus; Inerte {} }
            RadioButton { text: "Manual"; focusPolicy: Qt.NoFocus; Inerte {} }
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: Estilo.separacion

            Tarjeta {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 1
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 18; spacing: 8
                    Label { text: "Invernadero 1 · Tomate"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Bomba principal"; detalle: "Grupo de riego"; activo: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Válvula Sector 2"; detalle: "Riego por sectores"; activo: false }
                    FilaActuador { Layout.fillWidth: true; nombre: "Ventanas cenitales"; detalle: "Apertura 40 %"; activo: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Mallas de sombreo"; detalle: "Protección solar"; activo: false }
                    Item { Layout.fillHeight: true }
                }
            }
            Tarjeta {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 1
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 18; spacing: 8
                    Label { text: "Invernadero 2 · Pimiento"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Ventanas cenitales"; detalle: "Cerradas (protección)"; activo: false }
                    FilaActuador { Layout.fillWidth: true; nombre: "Calefacción"; detalle: "Protección helada"; activo: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Válvula Sector 1"; detalle: "Riego por sectores"; activo: false }
                    FilaActuador { Layout.fillWidth: true; nombre: "Mallas de sombreo"; detalle: "Recogidas"; activo: false }
                    Item { Layout.fillHeight: true }
                }
            }
            Tarjeta {
                Layout.fillWidth: true; Layout.fillHeight: true; Layout.preferredWidth: 1
                ColumnLayout {
                    anchors.fill: parent; anchors.margins: 18; spacing: 8
                    Label { text: "Invernadero 3 · Tomate"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Bomba principal"; detalle: "Grupo de riego"; activo: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Válvula Sector 1"; detalle: "Riego por sectores"; activo: false }
                    FilaActuador { Layout.fillWidth: true; nombre: "Ventanas cenitales"; detalle: "Apertura 30 %"; activo: true }
                    FilaActuador { Layout.fillWidth: true; nombre: "Calefacción"; detalle: "Apagada"; activo: false }
                    Item { Layout.fillHeight: true }
                }
            }
        }
    }
}