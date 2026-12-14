# Copyright Contributors to the MoonRay project.
# SPDX-License-Identifier: Apache-2.0
# https://github.com/OpenMoonRay

# Qt's CMake functions need variables set by find_package in the directory scope.
macro(omr_configure_qt_apps)
    if("${ARGN}" STREQUAL "")
        message(FATAL_ERROR "omr_configure_qt_apps requires Qt5 components")
    endif()

    find_package(Qt5 QUIET COMPONENTS ${ARGN})
    if(Qt5Core_FOUND)
        set_property(DIRECTORY PROPERTY Qt5Core_VERSION_MAJOR "${Qt5Core_VERSION_MAJOR}")
        set_property(DIRECTORY PROPERTY Qt5Core_VERSION_MINOR "${Qt5Core_VERSION_MINOR}")
    endif()

    option(BUILD_QT_APPS
        "Whether or not to build apps that require Qt 5"
        "${Qt5_FOUND}")

    if(BUILD_QT_APPS AND NOT Qt5_FOUND)
        string(JOIN ", " _qt5_components ${ARGN})
        message(FATAL_ERROR
            "BUILD_QT_APPS=ON requires Qt5 components: ${_qt5_components}")
    endif()
endmacro()
