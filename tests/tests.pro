# Builds the C++ tests with qmake, including the library the same way an application does.
#   qmake tests.pro                                -> widgets
#   qmake tests.pro SIMPLE_MAP_VIEW_BUILD_QML=1    -> QML
# Run the tests with "make check" ("nmake check" on Windows).

TEMPLATE = app
TARGET = SimpleMapViewTests

CONFIG += testcase cmdline
CONFIG -= debug_and_release debug_and_release_target

msvc: QMAKE_CXXFLAGS += /MP

include(../SimpleMapView.pro)
RESOURCES += ../Resources.qrc

isEmpty(SIMPLE_MAP_VIEW_BUILD_QML) {

    QT *= testlib
    SOURCES += widgets/SimpleMapViewTest.cpp

} else {

    QT *= qmltest
    DEFINES += QUICK_TEST_SOURCE_DIR=\\\"$$PWD/qml\\\"
    SOURCES += qml/SimpleMapViewTest.cpp

}
