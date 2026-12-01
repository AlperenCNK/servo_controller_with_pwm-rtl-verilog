# FPGA Servo Motor Controller – Verilog RTL

An FPGA-based servo motor control system designed using Verilog HDL. The project generates PWM signals to control an MG90S servo motor, while UART communication is used to receive position commands from a computer.

## Project Overview

The system combines UART communication and PWM generation to control a servo motor through an FPGA.

A UART receiver captures commands sent from a PC over a serial connection. Based on the received character, the servo controller selects the corresponding PWM pulse width. The PWM generator then produces the signal required to move the servo motor to the desired position.

## Features

- **PWM Generation:** Generates periodic PWM signals for servo motor control.
- **UART Communication:** Receives control commands from a computer.
- **Servo Position Control:** Changes the servo position according to received commands.

## System Configuration

| Parameter       | Value                   |
| --------------- | ----------------------- |
| FPGA Board      | Intel DE0 (Cyclone III) |
| Clock Frequency | 50 MHz                  |
| UART Baud Rate  | 9600                    |
| Servo Motor     | MG90S                   |
| PWM Period      | 20 ms                   |

## How It Works

1. The PC sends a character through a USB-to-TTL serial converter.
2. The FPGA receives the character using the UART RX module.
3. The servo controller decodes the received command.
4. The PWM generator adjusts the pulse width according to the selected position.
5. The resulting PWM signal drives the servo motor.

## How to Use

1. Compile the Verilog design and program the FPGA.
2. Connect a USB-to-TTL converter between the PC and FPGA UART interface:
   - USB-TTL TX → FPGA RX
   - USB-TTL RX → FPGA TX (if required)
   - GND → GND
3. Connect the MG90S servo signal wire to the FPGA PWM output.
4. Power the servo using a suitable external 5V supply. Connect the power supply ground to the FPGA ground.
5. Open a serial terminal (such as PuTTY) and configure:
   - Baud Rate: 9600
   - Data Bits: 8
   - Stop Bits: 1
   - Parity: None
6. Send the supported character commands to control the servo position.

### Control Commands

| Command | PWM Pulse Width |
| ------- | --------------- |
| `1`     | 1.0 ms          |
| `2`     | 1.5 ms          |
| `3`     | 2.0 ms          |

## Tools & Technologies

- Verilog HDL
- Intel Quartus Prime
- Cyclone III FPGA
- UART Communication
- PWM Signal Generation
- MG90S Servo Motor

---

# Türkçe

Verilog HDL kullanılarak tasarlanmış FPGA tabanlı bir servo motor kontrol sistemidir. Projede PWM sinyali üretilerek MG90S servo motor kontrol edilmekte, UART haberleşmesi üzerinden bilgisayardan gönderilen komutlarla servo motorun konumu değiştirilmektedir.

## Proje Hakkında

Sistem, UART haberleşmesi ve PWM sinyal üretimini bir araya getirir.

Bilgisayardan USB-TTL dönüştürücü aracılığıyla gönderilen komutlar FPGA tarafından UART RX modülü üzerinden alınır. Alınan karakter, servo kontrol modülünde çözümlenir ve buna uygun PWM darbe genişliği belirlenir. Böylece servo motorun konumu kontrol edilir.

## Özellikler

- **PWM Sinyal Üretimi:** Servo motor kontrolü için periyodik PWM sinyali üretimi.
- **UART Haberleşmesi:** Bilgisayardan seri haberleşme üzerinden komut alınması.
- **Servo Konum Kontrolü:** Gelen komutlara göre servo motor konumunun değiştirilmesi.

## Nasıl Çalışır?

1. Bilgisayardan USB-TTL dönüştürücü üzerinden bir karakter gönderilir.
2. FPGA, UART RX modülü aracılığıyla karakteri alır.
3. Servo kontrol modülü gelen komutu çözümler.
4. PWM modülü uygun darbe genişliğini belirler.
5. Üretilen PWM sinyali servo motoru istenen konuma hareket ettirir.

## Nasıl Kullanılır?

1. Verilog tasarımını derleyin ve FPGA'ya programlayın.
2. USB-TTL dönüştürücüyü FPGA'nın UART arayüzüne bağlayın:
   - USB-TTL TX → FPGA RX
   - USB-TTL RX → FPGA TX (gerekiyorsa)
   - GND → GND
3. MG90S servo motorun sinyal kablosunu FPGA PWM çıkışına bağlayın.
4. Servo motoru uygun harici 5V güç kaynağıyla besleyin. Güç kaynağının GND hattını FPGA GND ile ortaklayın.
5. PuTTY gibi bir seri terminal açarak haberleşme ayarlarını 9600 baud, 8 data bit, 1 stop bit ve parity none olarak yapılandırın.
6. Desteklenen karakter komutlarını göndererek servo motorun konumunu kontrol edin.

### Kontrol Komutları

| Komut | PWM Darbe Genişliği |
| ----- | ------------------- |
| `1`   | 1.0 ms              |
| `2`   | 1.5 ms              |
| `3`   | 2.0 ms              |

## Kullanılan Teknolojiler

- Verilog HDL
- Intel Quartus Prime
- Cyclone III FPGA
- UART Haberleşmesi
- PWM Sinyal Üretimi
- MG90S Servo Motor

---

**Author:** Alperen Çınkı
