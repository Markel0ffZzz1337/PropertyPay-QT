import QtQuick
import QtQuick.Layouts

import "."

AppCard {
    id: chart

    property var trendModel: null
    property string selectedMetric: "水"
    property color barColor: theme && theme.darkMode ? "#F5F5F7" : "#111111"

    readonly property int axisLeft: 58
    readonly property int axisRight: 22
    readonly property int axisTop: 26
    readonly property int axisBottom: 46

    Layout.fillWidth: true
    Layout.preferredHeight: 400

    onTrendModelChanged: resetToLatest()
    onSelectedMetricChanged: resetToLatest()
    onThemeChanged: {
        axisCanvas.requestPaint()
        barCanvas.requestPaint()
    }

    function currentSeries() {
        if (!trendModel) {
            return null
        }

        for (let i = 0; i < trendModel.count; i++) {
            const item = trendModel.get(i)
            if (item.name === selectedMetric) {
                return {
                    name: item.name,
                    unit: item.unit,
                    months: item.months.split(","),
                    values: item.values.split(",").map(function(v) { return Number(v) })
                }
            }
        }
        return null
    }

    function maxValue() {
        const series = currentSeries()
        if (!series || series.values.length === 0) {
            return 1
        }
        return Math.ceil(Math.max.apply(Math, series.values) * 1.2)
    }

    function groupWidth(viewWidth) {
        return Math.max(78, viewWidth / 5)
    }

    function contentWidth(viewWidth) {
        const series = currentSeries()
        return Math.max(viewWidth, series ? series.values.length * groupWidth(viewWidth) : viewWidth)
    }

    function resetToLatest() {
        Qt.callLater(function() {
            trendFlickable.contentX = Math.max(0, trendFlickable.contentWidth - trendFlickable.width)
            axisCanvas.requestPaint()
            barCanvas.requestPaint()
        })
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        RowLayout {
            Layout.fillWidth: true

            Column {
                spacing: 4

                Text {
                    text: selectedMetric + "使用趋势"
                    color: chart.theme ? chart.theme.textPrimary : "#0A0A0A"
                    font.pixelSize: 22
                    font.bold: true
                }

                Text {
                    text: "柱状图 · 默认显示最近 5 个月，可左右滑动"
                    color: chart.theme ? chart.theme.textSecondary : "#6E6E73"
                    font.pixelSize: 13
                }
            }

            Item {
                Layout.fillWidth: true
            }

            Repeater {
                model: chart.trendModel

                AppFilterChip {
                    theme: chart.theme
                    text: model.name
                    selected: chart.selectedMetric === model.name
                    onClicked: chart.selectedMetric = model.name
                }
            }
        }

        Item {
            id: chartBody

            Layout.fillWidth: true
            Layout.fillHeight: true

            Canvas {
                id: axisCanvas

                anchors.fill: parent

                onWidthChanged: requestPaint()
                onHeightChanged: requestPaint()

                onPaint: {
                    const ctx = getContext("2d")
                    ctx.reset()

                    const plotH = height - chart.axisTop - chart.axisBottom
                    const axisColor = chart.theme ? chart.theme.borderSubtle : "#E5E5EA"
                    const textColor = chart.theme ? chart.theme.textSecondary : "#6E6E73"
                    const series = chart.currentSeries()
                    const unit = series ? series.unit : ""
                    const max = chart.maxValue()

                    ctx.strokeStyle = axisColor
                    ctx.lineWidth = 1
                    ctx.beginPath()
                    ctx.moveTo(chart.axisLeft, chart.axisTop)
                    ctx.lineTo(chart.axisLeft, chart.axisTop + plotH)
                    ctx.lineTo(width - chart.axisRight, chart.axisTop + plotH)
                    ctx.stroke()

                    ctx.font = "12px sans-serif"
                    ctx.fillStyle = textColor
                    ctx.textAlign = "right"
                    ctx.fillText(max + unit, chart.axisLeft - 8, chart.axisTop + 4)
                    ctx.fillText("0" + unit, chart.axisLeft - 8, chart.axisTop + plotH)

                    ctx.save()
                    ctx.translate(16, chart.axisTop + plotH / 2)
                    ctx.rotate(-Math.PI / 2)
                    ctx.textAlign = "center"
                    ctx.fillText("单位：" + unit, 0, 0)
                    ctx.restore()

                    ctx.textAlign = "right"
                    ctx.fillText("月份", width - chart.axisRight, chart.axisTop + plotH + 38)
                }
            }

            Flickable {
                id: trendFlickable

                anchors.left: parent.left
                anchors.leftMargin: chart.axisLeft
                anchors.right: parent.right
                anchors.rightMargin: chart.axisRight
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                contentWidth: chart.contentWidth(width)
                contentHeight: height
                clip: true
                boundsBehavior: Flickable.StopAtBounds
                Component.onCompleted: chart.resetToLatest()
                onWidthChanged: chart.resetToLatest()

                Canvas {
                    id: barCanvas

                    width: trendFlickable.contentWidth
                    height: trendFlickable.height

                    function drawRoundedBar(ctx, x, y, w, h, r) {
                        const radius = Math.min(r, w / 2, h)
                        ctx.beginPath()
                        ctx.moveTo(x, y + h)
                        ctx.lineTo(x, y + radius)
                        ctx.quadraticCurveTo(x, y, x + radius, y)
                        ctx.lineTo(x + w - radius, y)
                        ctx.quadraticCurveTo(x + w, y, x + w, y + radius)
                        ctx.lineTo(x + w, y + h)
                        ctx.closePath()
                        ctx.fill()
                    }

                    onWidthChanged: requestPaint()
                    onHeightChanged: requestPaint()

                    onPaint: {
                        const ctx = getContext("2d")
                        ctx.reset()

                        const series = chart.currentSeries()
                        if (!series || series.values.length === 0) {
                            return
                        }

                        const plotH = height - chart.axisTop - chart.axisBottom
                        const max = chart.maxValue()
                        const groupW = chart.groupWidth(trendFlickable.width)
                        const barW = Math.min(42, groupW * 0.46)
                        const textColor = chart.theme ? chart.theme.textSecondary : "#6E6E73"
                        const primaryText = chart.theme ? chart.theme.textPrimary : "#0A0A0A"

                        ctx.font = "12px sans-serif"
                        ctx.textAlign = "center"

                        for (let i = 0; i < series.values.length; i++) {
                            const value = series.values[i]
                            const barH = value / max * plotH
                            const x = i * groupW + groupW / 2 - barW / 2
                            const y = chart.axisTop + plotH - barH

                            ctx.fillStyle = chart.barColor
                            barCanvas.drawRoundedBar(ctx, x, y, barW, barH, 10)

                            ctx.fillStyle = primaryText
                            ctx.fillText(String(value), x + barW / 2, y - 8)

                            ctx.fillStyle = textColor
                            ctx.fillText(series.months[i] || String(i + 1) + "月", x + barW / 2, chart.axisTop + plotH + 24)
                        }
                    }
                }
            }
        }
    }
}
