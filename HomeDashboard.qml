import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Page {
    title: qsTr("Dashboard")

    background: Rectangle { color: "#F5F7FA" }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        Text {
            text: "Visual Board"
            font.pixelSize: 28
            font.bold: true
            color: "#333"
        }

        // Focus Card
        Rectangle {
            Layout.fillWidth: true
            height: 120
            color: "white"
            radius: 15
            
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 15
                Text {
                    text: "Focus of the Day"
                    font.pixelSize: 18
                    font.bold: true
                    color: "#4A90E2"
                }
                Text {
                    text: "Complete the project proposal."
                    font.pixelSize: 16
                    color: "#555"
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                }
            }
            
            layer.enabled: true
        }

        GridLayout {
            columns: 2
            columnSpacing: 15
            rowSpacing: 15
            Layout.fillWidth: true
            Layout.fillHeight: true

            Repeater {
                model: [
                    { name: "Smart Goals", color: "#4A90E2", page: "goals" },
                    { name: "Plan", color: "#50E3C2", page: "plan" },
                    { name: "Tracker", color: "#FF6F61", page: "tracker" }
                ]

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 120
                    color: modelData.color
                    radius: 15

                    Text {
                        anchors.centerIn: parent
                        text: modelData.name
                        color: "white"
                        font.pixelSize: 18
                        font.bold: true
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: navigateTo(modelData.page)
                    }
                }
            }
        }
    }
}
