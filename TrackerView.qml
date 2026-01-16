import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Page {
    title: qsTr("Tracker")

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            ToolButton {
                text: "Back"
                onClicked: goBack()
            }
            Label {
                text: "Habit Tracker"
                horizontalAlignment: Qt.AlignHCenter
                Layout.fillWidth: true
            }
        }
    }

    background: Rectangle { color: "#F5F7FA" }

    ListView {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15
        model: ListModel {
            ListElement { name: "Drink Water"; value: 0.8; colorCode: "#4A90E2" }
            ListElement { name: "Read"; value: 0.5; colorCode: "#50E3C2" }
            ListElement { name: "Meditate"; value: 0.3; colorCode: "#FF6F61" }
        }
        delegate: Rectangle {
            width: parent.width
            height: 100
            color: "white"
            radius: 12
            
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 15
                
                RowLayout {
                    Layout.fillWidth: true
                    Text { text: name; font.bold: true; Layout.fillWidth: true }
                    Text { text: Math.round(value * 100) + "%"; color: "#888" }
                }
                
                Rectangle {
                    Layout.fillWidth: true
                    height: 10
                    color: "#F0F0F0"
                    radius: 5
                    
                    Rectangle {
                        width: parent.width * value
                        height: parent.height
                        color: colorCode
                        radius: 5
                    }
                }
            }
        }
    }
}
