import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.modules
import "."

ColumnLayout {
    id: page
    spacing: 14

    Component.onCompleted: {
        TasksService.loadStatus();
    }

    // Account & OAuth Credentials Card
    Rectangle {
        Layout.fillWidth: true
        implicitHeight: authCol.implicitHeight + 28
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.color: Theme.outlineVariant
        border.width: 1

        ColumnLayout {
            id: authCol
            anchors { fill: parent; margins: 14 }
            spacing: 10

            Text {
                text: "Google Tasks & Calendar Account"
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeTitle
                font.weight: Font.DemiBold
                color: Theme.textPrimary
            }

            Text {
                text: TasksService.authenticated
                    ? ("Signed in as " + (TasksService.userEmail || "Google User"))
                    : (TasksService.configured
                        ? "OAuth credentials saved. Sign in with Google to sync tasks and calendar."
                        : "Enter your Google Cloud Desktop OAuth Client ID (stored in ~/.config/rushell/tasks/).")
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textSecondary
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }

            // Credentials form (when not configured)
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 8
                visible: !TasksService.configured

                TextField {
                    id: cidInput
                    Layout.fillWidth: true
                    placeholderText: "Google OAuth Client ID"
                    color: Theme.textPrimary
                    placeholderTextColor: Theme.textMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeNormal
                    background: Rectangle {
                        radius: 8
                        color: Theme.surfaceContainerHigh
                        border.color: cidInput.activeFocus ? Theme.accent : Theme.outlineVariant
                    }
                }

                TextField {
                    id: csecInput
                    Layout.fillWidth: true
                    placeholderText: "Client Secret (if required)"
                    echoMode: TextInput.Password
                    color: Theme.textPrimary
                    placeholderTextColor: Theme.textMuted
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeNormal
                    background: Rectangle {
                        radius: 8
                        color: Theme.surfaceContainerHigh
                        border.color: csecInput.activeFocus ? Theme.accent : Theme.outlineVariant
                    }
                }

                Rectangle {
                    implicitWidth: saveCredsText.implicitWidth + 24
                    implicitHeight: 32
                    radius: 8
                    color: Theme.accent

                    Text {
                        id: saveCredsText
                        anchors.centerIn: parent
                        text: "Save Credentials"
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeSmall
                        font.weight: Font.Medium
                        color: Theme.onPrimary
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: TasksService.saveCredentials(cidInput.text, csecInput.text)
                    }
                }
            }

            // Sign In / Sign Out & Sync actions
            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                Rectangle {
                    visible: TasksService.configured && !TasksService.authenticated
                    implicitWidth: loginText.implicitWidth + 24
                    implicitHeight: 32
                    radius: 8
                    color: TasksService.loggingIn ? Theme.surfaceContainerHigh : Theme.accent

                    Text {
                        id: loginText
                        anchors.centerIn: parent
                        text: TasksService.loggingIn ? "Waiting for Browser..." : "Sign in with Google"
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeSmall
                        font.weight: Font.Medium
                        color: TasksService.loggingIn ? Theme.textPrimary : Theme.onPrimary
                    }

                    MouseArea {
                        anchors.fill: parent
                        enabled: !TasksService.loggingIn
                        cursorShape: Qt.PointingHandCursor
                        onClicked: TasksService.login()
                    }
                }

                Rectangle {
                    visible: TasksService.authenticated
                    implicitWidth: syncText.implicitWidth + 24
                    implicitHeight: 32
                    radius: 8
                    color: Theme.accent

                    Text {
                        id: syncText
                        anchors.centerIn: parent
                        text: TasksService.syncing ? "Syncing..." : "Sync Now"
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeSmall
                        font.weight: Font.Medium
                        color: Theme.onPrimary
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: TasksService.syncNow()
                    }
                }

                Rectangle {
                    visible: TasksService.authenticated
                    implicitWidth: logoutText.implicitWidth + 24
                    implicitHeight: 32
                    radius: 8
                    color: Theme.surfaceContainerHigh
                    border.color: Theme.red
                    border.width: 1

                    Text {
                        id: logoutText
                        anchors.centerIn: parent
                        text: "Sign Out"
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.red
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: TasksService.logout()
                    }
                }
            }

            Text {
                visible: TasksService.errorMessage.length > 0
                text: TasksService.errorMessage
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.red
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }
        }
    }

    // Sync Preferences Card
    Rectangle {
        Layout.fillWidth: true
        implicitHeight: syncCol.implicitHeight + 28
        radius: Theme.cornerRadius
        color: Theme.surfaceContainer
        border.color: Theme.outlineVariant
        border.width: 1

        ColumnLayout {
            id: syncCol
            anchors { fill: parent; margins: 14 }
            spacing: 8

            Text {
                text: "Sync Status"
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeTitle
                font.weight: Font.DemiBold
                color: Theme.textPrimary
            }

            Text {
                text: TasksService.lastSync ? ("Last synced: " + TasksService.lastSync) : "Not synced yet"
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textSecondary
            }

            Text {
                text: "Configuration directory: ~/.config/rushell/tasks/"
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textMuted
            }
        }
    }
}
