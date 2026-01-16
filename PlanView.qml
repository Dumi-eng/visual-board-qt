import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Page {
    title: qsTr("Plan")

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            ToolButton {
                text: "Back"
                onClicked: goBack()
            }
            Label {
                text: "Daily Plan"
                horizontalAlignment: Qt.AlignHCenter
                Layout.fillWidth: true
            }
        }
    }

    background: Rectangle { color: "#F5F7FA" }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 15

        RowLayout {
            Layout.fillWidth: true
            TextField {
                Layout.fillWidth: true
                placeholderText: "Add new task..."
            }
            Button {
                text: "+"
            }
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 8
            model: ListModel {
                ListElement { task: "Research Market"; completed: false }
                ListElement { task: "Draft Proposal"; completed: false }
            }
            delegate: Rectangle {
                width: parent.width
                height: 50
                color: "white"
                radius: 8

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    CheckBox {
                        checked: completed
                    }
                    Text {
                        text: task
                        font.strikeout: completed
                        Layout.fillWidth: true
                        font.pixelSize: 16
                    }
                }
            }
        }
    }
}
