# ESP8266 Bare-Metal C Firmware Projects

Register-level bare-metal C firmware projects for the ESP8266 using ESP8266_RTOS_SDK in WSL2.

## 1. File Structure
- CMakeLists.txt: Root ESP-IDF project config
- main/CMakeLists.txt: Registers main.c source file
- main/bm.h: Register macros (REG32), GPIO macros, and delays
- main/bm_uart.h: Register-level UART0 driver and mini_printf()
- main/main.c: Application entry point (app_main)

## 2. Attach USB Port from Windows to WSL2
Run in Windows PowerShell (Administrator):
```powershell
usbipd list
usbipd bind --busid <BUSID>
usbipd attach --wsl --busid <BUSID>
```
Verify in WSL2:
```bash
ls -l /dev/ttyUSB*
```

## 3. Activate Python venv & Build/Flash
```bash
source ~/esp/venv/bin/activate
export IDF_PATH=~/esp/ESP8266_RTOS_SDK
export PATH="$PATH:$HOME/esp/xtensa-lx106-elf/bin"

cd <project_folder>
idf.py build
idf.py -p /dev/ttyUSB0 flash monitor
```
- Exit monitor: Ctrl + ]
- Raw terminal: picocom -b 115200 /dev/ttyUSB0 (exit: Ctrl+A then Ctrl+X)
