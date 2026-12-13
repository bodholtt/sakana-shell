//@ pragma UseQApplication
import Quickshell
import qs.components
import qs.components.menus.notificationmenu
import qs.services

ShellRoot {
    NotificationToasts {}

    Variants {
        model: Quickshell.screens
        Bar {}
    }
}