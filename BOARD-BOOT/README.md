<div align="center">

# 🔌 Board Boot — VSDSquadron (VSD0255)

### I powered up the real board and flashed Sir's `blink_led` example onto it

![Board](https://img.shields.io/badge/board-VSDSquadron%20VSD0255-blue?style=for-the-badge)
![Compile](https://img.shields.io/badge/blink__led-compiled-brightgreen?style=for-the-badge)
![Flash](https://img.shields.io/badge/flash-written%20and%20verified-brightgreen?style=for-the-badge)
![LEDs](https://img.shields.io/badge/blue%20LEDs-4%20lit-informational?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 5 – 7 Dec 2026
**Example:** `blink_led` · **Part:** `VSD0255` · **Host:** WSL2 Ubuntu 24.04
**Firmware repository:** [vsdip/vsdsquadron](https://github.com/vsdip/vsdsquadron)

<img width="756" height="380" alt="image" src="https://github.com/user-attachments/assets/43243c71-691c-43a2-b38a-5f772497f7d7" />

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Environment](#2--environment) |
| 3 | [Results at a glance](#3--results-at-a-glance) |
| 4 | [Flow in one picture](#4--flow-in-one-picture) |
| 5 | [How to reproduce](#5--how-to-reproduce) |
| 6 | [Commands used](#6--commands-used) |
| 7 | [Comparison with my simulation tests](#7--comparison-with-my-simulation-tests-weeks-3-and-5) |
| 8 | [Problems I ran into](#8--problems-i-ran-into) |
| 9 | [Checklist and evidence](#9--checklist-and-evidence) |
| 10 | [What I learned](#10--what-i-learned) |

---

## 1 · 🎯 Objective

For six weeks my designs ran only in simulation. In this last task I wanted to power up the real VSDSquadron board, follow Sir's video, and run the `blink_led` example from his `vsdip/vsdsquadron` repo on it. The aim was to see my first program go onto the real chip and be checked there.

## 2 · 🖥️ Environment

| Item | Value |
|---|---|
| Board | VSDSquadron, part number VSD0255 (Caravel chip with VexRISC-V, FTDI USB chip, 10 MHz oscillator, four user LEDs L1 to L4 on GPIO 0, 1, 36 and 37) |
| Laptop | Windows, with WSL2 Ubuntu 24.04 |
| Compiler | RISC-V gcc 13.2.0 (`riscv64-unknown-elf-gcc`) |
| USB library | pyftdi 0.57.2 |
| USB sharing into WSL | usbipd-win 5.3.0 |
| Serial terminal | picocom |
| Firmware | `vsdip/vsdsquadron`, folder `firmware/blink_led` |

## 3 · 📊 Results at a glance

| Check | Result |
|---|---|
| Board powers up on USB | ✅ red LEDs on |
| Board seen by Windows | ✅ `usbipd list` shows `0403:6014` at bus ID `2-2` |
| Board seen by Ubuntu | ✅ `lsusb` shows the FT232H USB-UART chip |
| `blink_led` compiled with `PART=VSD0255` | ✅ `main.hex` created |
| Flash write | ✅ 2552 bytes, every page from `0x0` to `0x900` written |
| Read-back compare | ✅ `read compare successful` for every address |
| Blue LEDs after flashing | ✅ four blue LEDs (L1 to L4) lit in my photo |

The flash script read the Caravel data as `mfg = 0456`, `product = 11` and `project ID = 00000000`, and the flash JEDEC ID as `ef4016`. My output ended the same way as Sir's video.

**📸 SS B.1 — board powered by USB (red LEDs)**

<img width="753" height="385" alt="image" src="https://github.com/user-attachments/assets/1035a8d8-eb27-48bd-8f81-f8d6d9045f01" />


**📸 SS B.2 — board after flashing (four blue LEDs lit)**

<img width="1236" height="836" alt="image" src="https://github.com/user-attachments/assets/c2058a1a-496f-4a28-9535-f79ac2a70a38" />


**📸 SS B.3 — `make flash` output with `read compare successful`**

<img width="936" height="1599" alt="image" src="https://github.com/user-attachments/assets/0f0d4050-bb47-42e0-9447-59e518cce1b6" />

<img width="756" height="380" alt="image" src="https://github.com/user-attachments/assets/43243c71-691c-43a2-b38a-5f772497f7d7" />

## 4 · 🔄 Flow in one picture

```mermaid
flowchart LR
    A["main.c (blink_led)"] --> B["make PART=VSD0255"]
    B --> C["main.hex"]
    C --> D["make flash"]
    D --> E["USB cable and FTDI chip"]
    E --> F["Caravel housekeeping SPI"]
    F --> G["Program written to flash"]
    G --> H["Read back and compare"]
```

## 5 · ▶️ How to reproduce

<details>
<summary><b>Click to expand</b></summary>

**1. Get Sir's firmware (WSL)**
```bash
cd ~/work
git clone https://github.com/vsdip/vsdsquadron.git
cd vsdsquadron/firmware/blink_led
```

**2. Install the tools.** Sir's `setup.sh` was written for a Mac, so I installed its tools by hand. Ubuntu 24.04 has no apt package for pyftdi, so I used pip.
```bash
sudo apt-get install -y python3-pip python3-setuptools picocom libusb-1.0-0
pip3 install --user --break-system-packages pyftdi
```

**3. Compile for my part number.** The Makefile fails without `PART=`, and my board has VSD0255 printed on it.
```bash
make clean
make PART=VSD0255
```

**📸 SS B.4 — `make PART=VSD0255` output with `main.hex`**

<img width="1090" height="299" alt="image" src="https://github.com/user-attachments/assets/1526dbb8-6df3-4351-9998-4f3dceafaa8b" />


**4. Share the board with WSL (admin PowerShell)**
```powershell
winget install --exact dorssel.usbipd-win
& "C:\Program Files\usbipd-win\usbipd.exe" list
& "C:\Program Files\usbipd-win\usbipd.exe" bind --busid 2-2
& "C:\Program Files\usbipd-win\usbipd.exe" attach --wsl Ubuntu-24.04 --busid 2-2
```

**📸 SS B.5 — `usbipd list` showing the board as `0403:6014`**

<img width="1362" height="315" alt="image" src="https://github.com/user-attachments/assets/0ecfadd7-6e5c-4e2c-97b4-c702d12f38c9" />


**5. Check in Ubuntu and flash**
```bash
lsusb
sudo chmod -R a+rw /dev/bus/usb
make flash
```

**📸 SS B.6 — `lsusb` in Ubuntu**

<img width="1090" height="568" alt="image" src="https://github.com/user-attachments/assets/dec5813c-20cb-42d2-ad0d-df27839197dd" />

<img width="901" height="287" alt="image" src="https://github.com/user-attachments/assets/eee53b46-33e6-4735-b9e6-1b8bc1e68e2d" />


</details>

## 6 · 💻 Commands used

| Command | What it does |
|---|---|
| `git clone <url>` | downloads Sir's firmware repo |
| `sudo apt-get install -y ...` | installs the tools from Ubuntu's list, answering yes automatically |
| `pip3 install --user --break-system-packages pyftdi` | installs the Python USB library for my user only, on Ubuntu 24.04 |
| `make clean` | deletes old generated files |
| `make PART=VSD0255` | builds `main.hex` for my part number |
| `winget install --exact dorssel.usbipd-win` | installs the tool that shares USB devices with WSL |
| `usbipd list` | lists the USB devices and their bus IDs |
| `usbipd bind --busid 2-2` | marks the board as shareable |
| `usbipd attach --wsl Ubuntu-24.04 --busid 2-2` | connects the board to Ubuntu |
| `lsusb` | lists the USB devices Ubuntu can see |
| `sudo chmod -R a+rw /dev/bus/usb` | lets my user talk to USB devices |
| `make flash` | writes `main.hex` to the board, then verifies it |

## 7 · 📊 Comparison with my simulation tests (Weeks 3 and 5)

| | Weeks 3 and 5 (simulation) | This task (real board) |
|---|---|---|
| Where it ran | in a simulator on my laptop | on the VSDSquadron board |
| What I ran | Caravel tests and the `user_project_wrapper` | `blink_led` from Sir's repo |
| How I knew it worked | the testbench printed PASS or FAIL, and I compared RTL with GLS | the flash script printed `read compare successful` for every page, and I saw the LEDs |
| Result | Caravel GLS: 10 PASS and 2 FAIL, all 12 matching Week 3 RTL. Standalone GLS: 4 PASS | all 2552 bytes written and verified, four blue LEDs lit |

This is not a PASS or FAIL comparison with my earlier tests, because `blink_led` is a different program from the ones I simulated. In simulation I checked the design with a testbench that I wrote myself. On the board, the check is the read-back after writing, and I also look at the LEDs. The real board also needed extra setup that simulation never asked for, like a data cable, USB sharing into WSL and file permissions.

## 8 · ⚠️ Problems I ran into

The first cable I used was a white phone-charger cable. The board powered on with red LEDs, but Windows did not show it as a USB device. After I changed to a data cable, `usbipd list` showed `0403:6014 Single RS232-HS`. After installing usbipd, PowerShell said the `usbipd` command was not recognised, because the window was already open before the install. I ran it with its full path, `C:\Program Files\usbipd-win\usbipd.exe`, and that worked.

Sir's setup line installs `python3-pyftdi`, but Ubuntu 24.04 has no such package. apt stopped with an error, and the other tools in the same command were not installed either. I installed them again without that package and installed pyftdi with pip.

The flash itself failed on my first tries. The script found the FTDI chip, but the Caravel data came back as `0000 / ff / ffffffff` or all zeros, and `make flash` stopped with `Error 2`. At one point the board dropped out of Ubuntu and the script said `No matching FTDI devices on USB bus`. I unplugged the board, plugged it back in and ran `usbipd attach` again each time. The flash worked on a later try. I did not find the exact reason for the failures.

**📸 SS B.7 — failed `make flash` try (zeros and `ff`)**

<img width="584" height="485" alt="image" src="https://github.com/user-attachments/assets/6c4f30b7-736f-4a76-9262-5796389f158c" />


## 9 · ✅ Checklist and evidence

- [x] Board powered up and photographed
- [x] Board detected in Windows (`usbipd list`)
- [x] Board detected in Ubuntu (`lsusb`)
- [x] `blink_led` compiled for VSD0255
- [x] Program flashed to the board (2552 bytes)
- [x] Read-back compare passed for every address
- [x] Problems written down
- [x] Compared with my Week 3 and Week 5 simulation tests

| Evidence | Where |
|---|---|
| Board powered, red LEDs | SS B.1 |
| Board after flash, blue LEDs | SS B.2 |
| Flash and verify output | SS B.3 |
| Compile output and `main.hex` | SS B.4 |
| `usbipd list` | SS B.5 |
| `lsusb` | SS B.6 |
| Failed flash try | SS B.7 |

## 10 · 💡 What I learned

- A board with LEDs on can still be on a power-only cable, so a data cable matters.
- "Found one matching FTDI device" only means the USB chip works. The Caravel chip can still fail to answer, so I read the printed Caravel data before trusting a flash.
- The read-back compare is the real proof that the program is on the board.
- The `usbipd attach` and the USB permission step must be repeated each time the board is unplugged and plugged back in.
- Sir's Mac steps needed small changes on Ubuntu 24.04, mainly the pip install and the USB sharing.

<div align="center">

**Board boot complete · `blink_led` flashed and verified on the VSDSquadron board**

</div>
