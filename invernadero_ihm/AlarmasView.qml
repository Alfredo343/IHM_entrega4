import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts
import "estilo"

Item {
    id: raiz

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Estilo.margen
        spacing: Estilo.separacion

        ColumnLayout {
            spacing: 2
            Label { text: "Alarmas"; color: Estilo.texto; font.pixelSize: Estilo.fuenteTitulo; font.bold: true }
            Label { text: "Activas e histórico de eventos de los invernaderos"; color: Estilo.textoSuave; font.pixelSize: Estilo.fuenteBase }
        }

        RowLayout {
            Layout.fillWidth: true
            TabBar {
                Layout.preferredWidth: 280
                TabButton { text: "Activas (2)"; focusPolicy: Qt.NoFocus }
                TabButton { text: "Histórico y eventos"; focusPolicy: Qt.NoFocus }
                Inerte {}
            }
            Item { Layout.fillWidth: true }
            Button {
                text: "Reconocer todas"
                Material.background: Estilo.primario
                Material.foreground: "white"
                focusPolicy: Qt.NoFocus
                Inerte {}
            }
        }

        Tarjeta {
            Layout.fillWidth: true
            Layout.fillHeight: true
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 18
                spacing: 0
                FilaAlarma { Layout.fillWidth: true; severidad: Estilo.peligro; titulo: "Helada en Invernadero 2"; detalle: "Inv. 2 · 1.8 °C (umbral 2 °C) · Reconocida"; hora: "03:12" }
                FilaAlarma { Layout.fillWidth: true; severidad: Estilo.aviso; titulo: "Sensor sin datos"; detalle: "Inv. 3 · Humedad suelo S1 (valor atenuado)"; hora: "03:20" }
                FilaAlarma { Layout.fillWidth: true; activa: false; severidad: Estilo.aviso; titulo: "Ventanas en manual"; detalle: "Inv. 1 · 35 min en modo manual"; hora: "03:21" }
                FilaAlarma { Layout.fillWidth: true; activa: false; severidad: Estilo.peligro; titulo: "Sin conexión con la instalación"; detalle: "AL-06 · comunicación restablecida"; hora: "06:31" }
                Item { Layout.fillHeight: true }
            }
        }
    }
}