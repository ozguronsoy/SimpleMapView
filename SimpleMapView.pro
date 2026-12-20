QT *= core network positioning

SIMPLE_MAP_VIEW_VERSION_MAJOR = 1
SIMPLE_MAP_VIEW_VERSION_MINOR = 2
SIMPLE_MAP_VIEW_VERSION_PATCH = 2
SIMPLE_MAP_VIEW_QML_URI = com.github.ozguronsoy.SimpleMapView

DEFINES += SIMPLE_MAP_VIEW_VERSION_MAJOR=$$SIMPLE_MAP_VIEW_VERSION_MAJOR
DEFINES += SIMPLE_MAP_VIEW_VERSION_MINOR=$$SIMPLE_MAP_VIEW_VERSION_MINOR
DEFINES += SIMPLE_MAP_VIEW_VERSION_PATCH=$$SIMPLE_MAP_VIEW_VERSION_PATCH

isEmpty(SIMPLE_MAP_VIEW_BUILD_QML) {

    QT *= gui widgets

} else {

    QT *= quick
    DEFINES += SIMPLE_MAP_VIEW_USE_QML

    QML_IMPORT_NAME = $$SIMPLE_MAP_VIEW_QML_URI
    QML_DESIGNER_IMPORT_PATH = $$SIMPLE_MAP_VIEW_QML_URI
    QML_IMPORT_MAJOR_VERSION = $$SIMPLE_MAP_VIEW_VERSION_MAJOR
    QML_IMPORT_MINOR_VERSION = $$SIMPLE_MAP_VIEW_VERSION_MINOR
    # Generate the qmltypes/registrar artefacts for the QML_ELEMENT types
    # above, otherwise the engine cannot resolve the module at runtime
    # when this file is included into an application project.
    CONFIG += qmltypes
    # The generated registrar includes the QML_ELEMENT headers by base
    # name (e.g. <MapRect.h>), so this directory has to be on the include
    # path too, not just the parent include/ directory.
    INCLUDEPATH += $$PWD/include/SimpleMapView
}

INCLUDEPATH += $$PWD/include

HEADERS += $$files($$PWD/include/*.h) $$files($$PWD/include/SimpleMapView/*.h)
SOURCES += $$files($$PWD/src/*.cpp) $$files($$PWD/src/SimpleMapView/*.cpp)
