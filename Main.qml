import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    width: 360
    height: 640
    visible: true
    title: qsTr("Visual Board")

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: HomeDashboard {}
    }

    Component {
        id: homeComponent
        HomeDashboard {}
    }
    Component {
        id: goalsComponent
        GoalsView {}
    }
    Component {
        id: planComponent
        PlanView {}
    }
    Component {
        id: trackerComponent
        TrackerView {}
    }

    function navigateTo(page) {
        if (page === "home") stackView.push(homeComponent)
        else if (page === "goals") stackView.push(goalsComponent)
        else if (page === "plan") stackView.push(planComponent)
        else if (page === "tracker") stackView.push(trackerComponent)
    }

    function goBack() {
        stackView.pop()
    }
}
