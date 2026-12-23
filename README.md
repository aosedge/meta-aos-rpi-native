# AosCore Yocto metalayer for Raspberry Pi 5 (Native)

This repository contains AosEdge Yocto layers for building the native (non-Xen) AosCore example image for
Raspberry Pi 5. Instructions below cover all necessary steps to use published prebuilt release images of AosCore,
if you are interested in building images yourself, please refer to [Manual build](doc/build.md) or
[Build with docker](doc/docker.md) documents. Note that you still need to secure prerequisites, setup and provision
your Raspberry Pi 5 as described in the corresponding sections below.

Some useful info such as remote access, retrieving logs etc. can be found in [troubleshooting](doc/troubleshooting.md)
document.

**NOTE:** Here, "native" means Linux runs directly on Raspberry Pi 5 hardware with no Xen hypervisor,
unlike [meta-aos-rpi](https://github.com/aosedge/meta-aos-rpi), which uses a Xen-based virtualization setup.

**NOTE:** This requires user registration on [AosEdge](https://aosedge.tech/), if you are not registered, please
[sign up](https://aosedge.tech/en/sign-up).

**NOTE:** Rootfs and boot updates are not supported in this release. To update them,
[flash a new image](#flash-aoscore-image-to-sd-card-using-raspberry-pi-imager) to the SD card. This erases all data on
the card, so the device must be provisioned again.

## What is inside the image

The image contains a reference system that allows implementation of services orchestration on on bare-metal Linux
without a hypervisor.
To learn more about the approach, please check out [AosEdge documentation](https://docs.aosedge.tech).

## Differences between images

Currently, single and dynamic nodes unit setups are supported:

* `single` unit consists of one Raspberry Pi 5 that obtains IP address by DHCP.
  Use `AosCore single node for SD card` image for this configuration,
* `dynamic node` unit consists of one or several Raspberry Pi 5 devices that require
  static network configuration. One Raspberry Pi 5 acts as the main node, whereas others act as secondary nodes.
  Use `AosCore main node for SD card` image for main node and `AosCore secondary node for SD card` image for
  secondary nodes.
  Please refer to the [dynamic nodes](doc/dynamicnodes.md) document for details.

### System configuration

The system runs our [Yocto](https://www.yoctoproject.org)-based Linux distribution natively on Raspberry Pi 5 hardware,
running AosCore services and container runtimes directly in Linux without Xen hypervisor or Zephyr RTOS guest domains.

## Installing AosCore release image

### Table of contents

* [Hardware prerequisites](#hardware-prerequisites)
* [Setup Raspberry Pi 5](#setup-raspberry-pi-5)
* [Flash AosCore image to SD card using Raspberry Pi Imager](#flash-aoscore-image-to-sd-card-using-raspberry-pi-imager)
* [Boot AosCore image on your device](#boot-aoscore-image-on-your-device)
* [Provision device with AosCloud](#provision-device-with-aoscloud)

### Hardware prerequisites

The SD card is the main block device of the system: a single AosCore image contains the boot, rootfs, var and Aos
partitions and is flashed directly to the SD card. In order to run this demo, the following hardware is required:

1. Raspberry Pi 5 board with a proper power supply;
2. It is not strictly necessary to have the following parts, but we **strongly recommend** adding:
   * [Pi RTC Battery](https://www.raspberrypi.com/products/rtc-battery/) to avoid issues with AosEdge certificates;
   * [Pi Active Cooler](https://www.raspberrypi.com/products/active-cooler/) so we can put some real CPU load;
3. [Pi UART Debugger](https://www.waveshare.com/wiki/Pi_UART_Debugger), or any other serial console suitable for
   Raspberry Pi 5. Note that we **require** using SH1.0 3PIN UART Debug port to free up GPIO pins;
4. SD card 32GB or bigger. A fast card (A2, UHS-I U3 or better) is recommended because the whole system runs from it.
   If unsure, please check out [Raspberry Pi official SD cards](https://www.raspberrypi.com/documentation/accessories/sd-cards.html)
   or [SanDisk Extreme SD cards](https://shop.sandisk.com/en-ua/products/memory-cards/microsd-cards/sandisk-extreme-uhs-i-microsd?sku=SDSQXAF-032G-GN6MA).
   Make sure to back up the SD card content because the card will be overwritten.

**NOTE:** Images with rootfs on USB or NVMe drive are not published but can be built manually, see
[Manual build](doc/build.md).

Ensure your PC or laptop has a 1G Ethernet port, a USB-A port, and a micro SD card adapter.
If you do not have those please consider getting a [docking station](https://eu.ugreen.com/products/ugreen-usb-c-7-in-1-hub-with-4k-60hz-hdmi).

### Setup Raspberry Pi 5

1. Prepare your Raspberry Pi 5 device to be ready to start. You can check how to connect power, ethernet SD card and
   other peripherals in the official
   [getting started](https://www.raspberrypi.com/documentation/computers/getting-started.html) manual;
2. Make sure no other bootable USB or NVMe drive is connected, so the device boots from the SD card;
3. Connect Pi UART Debugger (or other serial console) and set up your favorite terminal program to work with debug UART
   (see [this instruction](https://www.waveshare.com/wiki/Pi_UART_Debugger) as reference);
4. Connect Raspberry Pi 5 device to your host PC or laptop with an Ethernet cable. To access AosEdge, Raspberry Pi 5
   requires an Internet connection. Ensure your PC or laptop is online and create a bridge between the Ethernet port
   connected to the device and the Internet interface. Instructions for setting up a network bridge are available on the
   Internet, e.g. for
   [Windows](https://www.thewindowsclub.com/create-a-network-bridge-windows), Ubuntu 22.04
   [Linux](https://chrisjhart.com/Bridge-Network-Interfaces-on-Ubuntu-22.04) and
   [MacOS](https://support.apple.com/guide/mac-help/share-internet-connection-mac-network-users-mchlp1540/mac).
   Optionally, you can connect the device to your Ethernet LAN or (for advanced users) use your PC as a router by
   bringing up a DHCP server on the interface connected to the device and setting up IP forwarding between interfaces.

### Flash AosCore image to SD card using Raspberry Pi Imager

1. Download and install [Raspberry Pi Imager](https://www.raspberrypi.com/software) version 2.1.0 or newer. Older
   versions don't support the `rpi-preseed` init format used by AosCore images and can't apply the user account
   settings to the image;
2. Insert the SD card into a card reader on your host PC;
3. Run Raspberry Pi Imager with `repo` parameter to retrieve the latest AosCore image:

   ```console
   rpi-imager --repo https://raw.githubusercontent.com/aosedge/meta-aos-rpi-native/main/os_list.json
   ```

4. **Device** step: select **Raspberry Pi 5** and press **NEXT**:  
   ![Step 1](doc/pictures/imager_step_1.png)

5. **OS** step:

   * select **AosCore image**:  
      ![Step 2](doc/pictures/imager_step_2.png)
   * select the image for your setup and press **NEXT**: **AosCore single node for SD card** for a single node unit,
     **AosCore main node for SD card** or **AosCore secondary node for SD card** for a
     [dynamic nodes](doc/dynamicnodes.md) unit:  
      ![Step 3](doc/pictures/imager_step_3.png)

6. **Storage** step: select your SD card and press **NEXT**. The image is about 20 GB, so the SD card must be at
   least 32 GB:  
   ![Step 4](doc/pictures/imager_step_4.png)

7. **Customisation** step:

   * **Hostname**, **Localisation**, **Wi-Fi** and **Remote access**: AosCore image ignores these settings. Leave them
     as they are and press **NEXT**. SSH server is always enabled in AosCore image;
   * **User**: enter the username and password that will be used to log in to the system on the device and press
     **NEXT**.
     **ATTENTION:** username and password are required, otherwise you will not be able to log into the device:  
      ![Step 5](doc/pictures/imager_step_5.png)

8. **Writing** step:

   * review the summary and press **WRITE**:  
      ![Step 6](doc/pictures/imager_step_6.png)
   * press **I UNDERSTAND, ERASE AND WRITE** to confirm erasing the SD card. Your host OS may ask for your password
     to allow writing to the SD card:  
      ![Step 7](doc/pictures/imager_step_7.png)
   * wait until writing and verification are finished:  
      ![Step 8](doc/pictures/imager_step_8.png)

9. **Done** step: Raspberry Pi Imager ejects the SD card automatically. Remove the SD card from the card reader and
   press **FINISH**:  
   ![Step 9](doc/pictures/imager_step_9.png)

### Boot AosCore image on your device

1. Insert SD card with AosCore image into your Raspberry Pi 5 device;
2. Power on the device;
3. Observe the boot process in your favorite terminal program using debug serial console. The device boots directly
   into Linux with AosCore services running, see debug console output:

   ```console
   [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x414fd0b1]
   [    0.000000] Linux version 6.18.33-v8-16k (oe-user@oe-host) (aarch64-aos-linux-gcc (GCC) 15.3.0, GNU ld (GNU Binutils) 2.46.1.20260718) #1 SMP PREEMPT Thu May 28 02:31:14 UTC 2026
   [    0.000000] KASLR enabled
   [    0.000000] random: crng init done
   [    0.000000] Machine model: Raspberry Pi 5 Model B Rev 1.0
   ...
   ```

### Provision device with AosCloud

1. Install Aos provisioning script according to [Aos get started](https://docs.aosedge.tech/docs/quick-start/set-up)
   instruction;
2. Obtain Raspberry Pi 5 IP address using your network DHCP server information or by checking the IP address by using
   `ip r` command directly on the Linux console:

   * once booted, a standard Linux login prompt appears on the serial:

      ```console
      main login:
      ```

   * enter your user name and password that was set during flashing the AosEdge image to the SD card:

      ```console
      main login: pi
      Password:

      main:~$
      ```

   * Input `ip r` command to get your device IP address. The address is the `src` field of the `default via` line,
     `192.168.1.115` in the example below:

      ```console
      main:~$ ip r
      default via 192.168.1.1 dev eth0  src 192.168.1.115  metric 1024
      10.0.0.0/24 dev eth0 scope link  src 10.0.0.100
      192.168.1.0/24 dev eth0 scope link  src 192.168.1.115  metric 1024
      192.168.1.1 dev eth0 scope link  src 192.168.1.115  metric 1024
      ```

3. Execute provisioning script on your host PC and pass obtained IP address as parameter:

   ```console
   aos-prov provision -u 192.168.1.115 --nodes 1
   ```

4. Once provisioning is finished successfully, you should see your unit online on `AosCloud` following link provided by
   the provisioning script as in example below:

   ```console
   Finished successfully!
   You may find your unit on the cloud here: https://aoscloud.io/oem/units/33520
   ```

5. AosEdge image requires internet connection with the cloud for normal operation. To ensure that internet connection
   available on the device, login via the serial console as described in
   [previous chapter](#provision-device-with-aoscloud). Ping `google.com`:

   ```console
   ping google.com
   ```
