//@ pragma UseQApplication
//@ pragma Env QS_NO_RELOAD_POPUP=1
//@ pragma Env QT_QUICK_CONTROLS_STYLE=Basic
//@ pragma Env QT_QUICK_FLICKABLE_WHEEL_DECELERATION=10000

import "modules/common"
import "panelFamilies"
import "services"

import QtQuick
import Quickshell

// This is deliberately not the end-4 shell. It loads only the upstream
// Windows-like Waffle family and leaves wallpaper/session setup to Caelestia.
ShellRoot {
    ReloadPopup {}

    Component.onCompleted: {
        // Clipboard history is optional, but refreshing it is harmless when
        // cliphist is present and keeps Start search useful.
        Cliphist.refresh()
    }

    WaffleFamily {}
}
