import QtQuick
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.clarkesp.files-double-doc"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  readonly property string script: decodeURIComponent(String(Qt.resolvedUrl("bin/files-double-doc")).replace(/^file:\/\//, ""))

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰉓"
    tooltipText: strings.t("tooltip")
    onPressed: function(mouseButton) {
      if (mouseButton === Qt.LeftButton) root.bar.run("bash " + Util.shellQuote(root.script))
    }
  }
}
