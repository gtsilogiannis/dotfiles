-- qt6-declarative installs qmlls outside of PATH.
return {
    cmd = { "/usr/lib/qt6/bin/qmlls" },
    filetypes = { "qml", "qmljs" },
    root_markers = { ".qmlls.ini", ".git" },
}
