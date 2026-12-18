# Software stack 

Toolchain that runs between PC and Pluto SDR hardware, such as drivers, libraries, tools and what runs on the Pluto's hardware itself. 


## Drivers 

| Pluto USB function | What it does | Windows | Linux | Used for | Introduced in |
|---|---|---|---|---|---|
| USB network (RNDIS) | Pluto appears as a network card, default IP 192.168.2.1 | RNDIS driver (ADI package) | Kernel modules `rndis_host`, `cdc_ether`, `usbnet` | SSH and pyadi-iio over `ip:192.168.2.1` | M0 |
| Serial console (CDC ACM) | Pluto's Linux console over USB serial | COM port (usbser driver) | `/dev/ttyACM0` (`cdc-acm` module) | Backup login if the network link fails | M0 |
| Direct USB (libiio) | libiio talks to the Pluto without the network | WinUSB driver | libusb + udev rules | `usb:` URIs in libiio | M0 |
| DFU | USB firmware-update mode | DFU driver (ADI package) | `dfu-util` + udev rules | Recovering a Pluto with broken firmware | M0 |
| Mass storage | Pluto appears as a USB drive | Built in | Built in (auto-mount) | `info.html`, `config.txt`, firmware update by copying `pluto.frm` | M0 |


## Libraries

| Name | What it does | Install | Introduced in |
|---|---|---|---|
| `iio_info` | Scans for devices (`-s`) and lists channels and attributes; part of the libiio project | Windows: libiio installer · Linux: `libiio-utils` package | M0 |
| `iio_attr` | Reads or writes a single device attribute; part of the libiio project | Windows: libiio installer · Linux: `libiio-utils` package | M0 |
| OpenSSH client (`ssh`) | Logs in to the Pluto's Linux shell | Windows 10/11: built in · Linux: usually preinstalled, else `openssh-client` | M0 |


## Tools

| Name | What it does | Install | Introduced in |
|---|---|---|---|
| `iio_info` | Scans for devices (`-s`) and lists channels and attributes; part of the libiio project | Windows: libiio installer · Linux: `libiio-utils` package | M0 |
| `iio_attr` | Reads or writes a single device attribute; part of the libiio project | Windows: libiio installer · Linux: `libiio-utils` package | M0 |
| OpenSSH client (`ssh`) | Logs in to the Pluto's Linux shell | Windows 10/11: built in · Linux: usually preinstalled, else `openssh-client` | M0 |


## On Pluto 

| Name | What it does | Introduced in |
|---|---|---|
| Pluto firmware (`pluto.frm`) | Image containing the FPGA bitstream, Linux kernel with drivers, and the root file system | M0 |
| iiod | IIO server: receives requests over the network and passes them to the radio drivers | M0 |
| Dropbear (`sshd`) | SSH server, accepts logins as `root` | M0 |