# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/home/ashutosh_vaidya/esp/ESP8266_RTOS_SDK/components/bootloader/subproject")
  file(MAKE_DIRECTORY "/home/ashutosh_vaidya/esp/ESP8266_RTOS_SDK/components/bootloader/subproject")
endif()
file(MAKE_DIRECTORY
  "/mnt/h/gg/GPIO_External_Hardware_Interrupt/build/bootloader"
  "/mnt/h/gg/GPIO_External_Hardware_Interrupt/build/bootloader-prefix"
  "/mnt/h/gg/GPIO_External_Hardware_Interrupt/build/bootloader-prefix/tmp"
  "/mnt/h/gg/GPIO_External_Hardware_Interrupt/build/bootloader-prefix/src/bootloader-stamp"
  "/mnt/h/gg/GPIO_External_Hardware_Interrupt/build/bootloader-prefix/src"
  "/mnt/h/gg/GPIO_External_Hardware_Interrupt/build/bootloader-prefix/src/bootloader-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/mnt/h/gg/GPIO_External_Hardware_Interrupt/build/bootloader-prefix/src/bootloader-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/mnt/h/gg/GPIO_External_Hardware_Interrupt/build/bootloader-prefix/src/bootloader-stamp${cfgdir}") # cfgdir has leading slash
endif()
