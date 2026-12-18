import QtQuick

// Prototipo SIN LÓGICA: se coloca dentro de un control (Switch, Slider, Button...)
// para que se vea igual pero no responda a clics, rueda ni teclado.
// Solo la navegación (pestañas principales, "Ver detalle", filas de zona, flecha atrás) funciona.
MouseArea {
    anchors.fill: parent
    z: 100
    acceptedButtons: Qt.AllButtons
    preventStealing: true
    onWheel: (wheel) => wheel.accepted = true
}
