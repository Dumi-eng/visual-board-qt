import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Page {
    title: qsTr("Smart Goals")

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            ToolButton {
                text: "Back"
                onClicked: goBack()
            }
            Label {
                text: "Smart Goals"
                elide: Label.ElideRight
                horizontalAlignment: Qt.AlignHCenter
                verticalAlignment: Qt.AlignVCenter
                Layout.fillWidth: true
            }
        }
    }

    background: Rectangle { color: "#F5F7FA" }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        // Input Area
        Rectangle {
            Layout.fillWidth: true
            height: 160
            color: "white"
            radius: 10
            
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 10
                
                TextField {
                    Layout.fillWidth: true
                    placeholderText: "Goal Title"
                }
                TextArea {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    placeholderText: "Specific, Measurable, Achievable..."
                    background: Rectangle { border.color: "#ccc"; radius: 5 }
                }
                Button {
                    text: "Add Goal"
                    Layout.alignment: Qt.AlignRight
                    onClicked: console.log("Add Goal Clicked")
                }
            }
        }

        // List
        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 10
            model: ListModel {
                ListElement { title: "Learn Qt Quick"; desc: "Build a demo app in 2 days." }
                ListElement { title: "Exercise"; desc: "Run 5k three times a week." }
            }
            delegate: Rectangle {
                width: parent.width
                height: 80
                color: "white"
                radius: 10
                
                Column {
                    anchors.centerIn: parent
                    width: parent.width - 30
                    Text { text: title; font.bold: true; font.pixelSize: 16 }
                    Text { text: desc; color: "#666" }
                }
            }
        }
    }
}
