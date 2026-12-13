pragma Singleton
import Quickshell
import QtQuick

Singleton {
    readonly property int barHeight: 32
    readonly property int radius: 4

    readonly property color cream:         "#fffcf1"
    readonly property color black:         "#171717"
    readonly property color coral:         "#FF8552"
    readonly property color custard:       "#F8F4A6"
    readonly property color greentea:      "#BDF7B7"
    readonly property color cyan:          "#9BF3F0"
    readonly property color thistle:       "#B7ADCF"
    readonly property color cherryblossom: "#DFA4AB"

    readonly property color light: cream;
    readonly property color dark: black;
    
    readonly property color accent1: coral;
    readonly property color accent2: custard;
    readonly property color accent3: greentea;
    readonly property color accent4: cyan;
    readonly property color accent5: thistle;
    readonly property color accent6: cherryblossom;
    
    readonly property color accent1bg: Qt.rgba(accent1.r,accent1.g, accent1.b, 0.15);
    readonly property color accent2bg: Qt.rgba(accent2.r,accent2.g, accent2.b, 0.15);
    readonly property color accent3bg: Qt.rgba(accent3.r,accent3.g, accent3.b, 0.15);
    readonly property color accent4bg: Qt.rgba(accent4.r,accent4.g, accent4.b, 0.15);
    readonly property color accent5bg: Qt.rgba(accent5.r,accent5.g, accent5.b, 0.15);
    readonly property color accent6bg: Qt.rgba(accent6.r,accent6.g, accent6.b, 0.15);

    readonly property color taskbarColor: Qt.rgba(black.r, black.g, black.b, 0.75)
    readonly property color activeBorder: light
    readonly property color activeBg: Qt.rgba(light.r,light.g, light.b, 0.15);

    readonly property string fontFamily: "0xProto Nerd Font"
    readonly property int fontSize: 12
    readonly property int fontSizeSmall: 10
    readonly property int fontWeight: Font.Normal
    readonly property color text: cream
}