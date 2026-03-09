FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC

# System dependencies
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    gnuradio \
    gr-osmosdr \
    hackrf \
    libhackrf-dev \
    minimodem \
    xterm \
    python3-pyqt5 \
    pulseaudio \
    libusb-1.0-0 \
    usbutils \
    && rm -rf /var/lib/apt/lists/*

# Python GUI library
RUN pip3 install dearpygui

WORKDIR /app
COPY . .
RUN chmod +x Minimodem-ImGUI tx_fm.py rx_fm.py

# X11 display (passed in via docker run -e DISPLAY)
ENV DISPLAY=:0

CMD ["./Minimodem-ImGUI"]
