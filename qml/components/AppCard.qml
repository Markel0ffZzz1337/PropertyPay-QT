import QtQuick

Rectangle {
    property var theme: null
    property int cardRadius: 24

    radius: cardRadius
    color: theme ? theme.surface : "#FFFFFF"
    border.color: theme ? theme.borderSubtle : "#E5E5EA"
    border.width: 1
}
