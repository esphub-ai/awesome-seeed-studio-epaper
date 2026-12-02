# Seeed Studio TRMNL 7.5" (OG) DIY Kit uses ESP32-S3 USB-Serial-JTAG (ARDUINO_USB_MODE=1).
# Apply the same USB macros to arduino-esp32 so Serial matches the application.
idf_build_get_property(_trmnl_components BUILD_COMPONENTS)
if(espressif__arduino-esp32 IN_LIST _trmnl_components)
    idf_component_get_property(_trmnl_arduino espressif__arduino-esp32 COMPONENT_LIB)
    target_compile_definitions(${_trmnl_arduino} PUBLIC ARDUINO_USB_MODE=1 ARDUINO_USB_CDC_ON_BOOT=1)
endif()
