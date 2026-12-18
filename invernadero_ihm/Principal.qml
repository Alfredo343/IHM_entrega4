import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "estilo"

Item {
    id: principal
    property string title: "Invernaderos · Supervisión"
    readonly property var pila: StackView.view

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        TabBar {
            id: pestanas
            Layout.fillWidth: true
            TabButton { text: "Resumen" }
            TabButton { text: "Invernaderos" }
            TabButton { text: "Actuadores" }
            TabButton { text: "Alarmas" }
            TabButton { text: "Ajustes" }
        }

        SwipeView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: pestanas.currentIndex
            interactive: false

            ResumenView {
                onIrAZonas: pestanas.currentIndex = 1
                onIrAAlarmas: pestanas.currentIndex = 3
            }
            ZonasView { pila: principal.pila }
            ActuadoresView {}
            AlarmasView {}
            AjustesView {}
        }
    }
}