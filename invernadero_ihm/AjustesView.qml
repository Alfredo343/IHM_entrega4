import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Item {
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        ColumnLayout {
            spacing: 2
            Label { text: "Ajustes"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
            Label { text: "Umbrales de helada, avisos e idioma"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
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
                    spacing: 12
                    Label { text: "Umbrales de helada"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }

                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: "Aviso preventivo de helada (°C)"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; Layout.fillWidth: true }
                        SpinBox { from: 0; to: 15; value: 5; focusPolicy: Qt.NoFocus; Inerte {} }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: "Helada crítica (°C)"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; Layout.fillWidth: true }
                        SpinBox { from: -5; to: 10; value: 2; focusPolicy: Qt.NoFocus; Inerte {} }
                    }
                    RowLayout {
                        Layout.fillWidth: true
                        Label { text: "Humedad del suelo mínima (%)"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase; Layout.fillWidth: true }
                        SpinBox { from: 10; to: 80; value: 35; focusPolicy: Qt.NoFocus; Inerte {} }
                    }
                    Label { text: "Volumen aviso hablado"; color: Estilo.texto; font.pixelSize: Estilo.fuenteBase }
                    Slider { Layout.fillWidth: true; from: 0; to: 100; value: 70; focusPolicy: Qt.NoFocus; Inerte {} }

                    Item { Layout.fillHeight: true }
                    Button {
                        text: "Guardar cambios"
                        Material.background: Estilo.primario
                        Material.foreground: "white"
                        focusPolicy: Qt.NoFocus
                        Inerte {}
                    }
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.preferredWidth: 2
                spacing: Estilo.separacion

                Tarjeta {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 230
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 8
                        Label { text: "Avisos"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        FilaActuador { Layout.fillWidth: true; nombre: "Aviso hablado"; detalle: "Alarmas críticas en caseta"; textoOn: "Activado"; textoOff: "Desactivado"; activo: true }
                        FilaActuador { Layout.fillWidth: true; nombre: "Aviso sonoro"; detalle: "Tono continuo en crítica"; textoOn: "Activado"; textoOff: "Desactivado"; activo: true }
                        Item { Layout.fillHeight: true }
                    }
                }
                Tarjeta {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 18
                        spacing: 10
                        Label { text: "Idioma"; color: Estilo.texto; font.pixelSize: Estilo.fuenteSubtitulo; font.bold: true }
                        ComboBox { Layout.fillWidth: true; model: ["Español", "English"]; focusPolicy: Qt.NoFocus; Inerte {} }
                        Item { Layout.fillHeight: true }
                    }
                }
            }
        }
    }
}