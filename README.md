# HackRF-Minimodem-ImGui
Half-Duplex chatting using HackRF with GUI dearpygui.

![image](https://github.com/YD1RUH/HackRF-Minimodem-ImGui/blob/main/screen.jpg)

## Requirement
- Linux Operating System 
- python3 : `sudo apt install python3`
- minimodem : `sudo apt install minimodem`
- xterm : `sudo apt install xterm`
- DearPyGUI : `pip3 install dearpygui`
- HackRF library : `sudo apt-get install hackrf libhackrf-dev`
- GNURadio3.10 : [Installation guide](https://wiki.gnuradio.org/index.php/LinuxInstall)
- SoapySDR : [Installation guide](https://github.com/pothosware/SoapySDR/wiki/BuildGuide#get-the-source-code)
- SoapySDR HackRF : [Installation guide](https://github.com/pothosware/SoapyHackRF/wiki#building-soapy-hack-rf)

## How To Use
- clone the source using `git clone https://github.com/YD1RUH/HackRF-Minimodem-ImGui`
- go into the directory `cd HackRF-Minimodem-ImGui`
- make all file executable `chmod +x *`
- Open terminal, then run `./Minimodem-ImGUI`

## Running with Docker

Build and run on Linux:

```bash
./docker-run.sh
```

Or manually:

```bash
docker build -t hackrf-minimodem-imgui .
docker run --rm -it \
  --privileged \
  --net=host \
  -e DISPLAY=$DISPLAY \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v /run/user/$(id -u)/pulse:/run/user/1000/pulse \
  -e PULSE_SERVER=unix:/run/user/1000/pulse/native \
  hackrf-minimodem-imgui
```

### Docker Limitations

- **Linux only** — Docker on macOS cannot pass through USB devices, so HackRF will not be detected
- **x86-64 only** — `Minimodem-ImGUI` is a pre-built PyInstaller binary for x86-64 Linux; it will not run on ARM
- **Requires X11** — a running X11 display server is needed for the GUI; Wayland users may need `XWayland`
- **PulseAudio required** — the receiver uses PulseAudio for audio output; PipeWire users should enable the PulseAudio compatibility layer
- **`--privileged` flag** — needed to access the HackRF USB device from inside the container

## Next TODO
- ~~adding sending file support (only txt file)~~
- ~~loopback audio while transmitting~~
