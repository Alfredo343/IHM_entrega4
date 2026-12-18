// Estilo.qml — Singleton de estilos del prototipo del invernadero.
// Se usa desde cualquier QML (con import "estilo") como Estilo.primario, Estilo.fondo...
pragma Singleton
import QtQuick

QtObject {
    // Colores
    readonly property color fondo: "#EDF1EE"
    readonly property color superficie: "#FFFFFF"
    readonly property color borde: "#D6DFD9"
    readonly property color texto: "#16251D"
    readonly property color textoSuave: "#62736A"
    readonly property color primario: "#2F7D57"
    readonly property color acento: "#2F7D57"
    readonly property color ok: "#2F7D57"
    readonly property color aviso: "#C98A00"
    readonly property color peligro: "#B83A2E"

    // Métricas
    readonly property int radio: 8
    readonly property int radioGrande: 14
    readonly property int margen: 24
    readonly property int separacion: 14

    // Tipografía
    readonly property int fuentePequena: 12
    readonly property int fuenteBase: 14
    readonly property int fuenteSubtitulo: 17
    readonly property int fuenteTitulo: 24
    readonly property int fuenteValor: 30
}
