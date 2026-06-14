# Digital Modulation and BER Simulation

This repository presents a MATLAB-based digital communication simulation for comparing different passband modulation schemes over an AWGN channel.

The project implements digital modulators, channel modeling, demodulator-detector blocks, and bit error rate analysis for BPSK, QPSK, 8-PSK, and 16-QAM modulation schemes.

## Project Overview

The aim of this project is to analyze the trade-off between noise robustness, bit error performance, and spectral efficiency in different digital modulation schemes.

A random binary input sequence is modulated, transmitted through a complex AWGN channel, and then detected at the receiver. The transmitted and detected bit sequences are compared to calculate the bit error rate.

## Implemented Modulation Schemes

* BPSK: Binary Phase Shift Keying
* QPSK: Quadrature Phase Shift Keying
* 8-PSK: 8 Phase Shift Keying
* 16-QAM: 16 Quadrature Amplitude Modulation

## System Model

The overall discrete-time communication system consists of:

1. Binary input bit generation
2. Digital modulation
3. AWGN channel modeling
4. Digital demodulation and detection
5. Bit error rate calculation

```text
Binary Input Bits
        ↓
Digital Modulator
        ↓
AWGN Channel
        ↓
Digital Demodulator / Detector
        ↓
Detected Bits
```

## Key Features

* MATLAB implementation of BPSK, QPSK, 8-PSK, and 16-QAM modulators
* Digital demodulator and detector implementation for each modulation scheme
* Complex AWGN channel model
* BER simulation under noisy channel conditions
* Spectral efficiency comparison
* Modulation performance comparison in terms of robustness and data rate

## Performance Comparison

In general, lower-order modulation schemes such as BPSK provide better noise robustness and lower BER, while higher-order schemes such as 16-QAM provide higher spectral efficiency at the cost of increased sensitivity to noise.

| Modulation | Bits per Symbol | Spectral Efficiency | General Behavior                                  |
| ---------- | --------------: | ------------------: | ------------------------------------------------- |
| BPSK       |               1 |            1 bps/Hz | Most noise tolerant                               |
| QPSK       |               2 |            2 bps/Hz | Balanced performance                              |
| 8-PSK      |               3 |            3 bps/Hz | Higher data rate, more noise sensitive            |
| 16-QAM     |               4 |            4 bps/Hz | Highest spectral efficiency, most noise sensitive |

## Repository Structure

```text
digital-modulation-ber-simulation/
├── README.md
├── src/
│   ├── main.m
│   ├── bpsk_modulator.m
│   ├── qpsk_modulator.m
│   ├── eight_psk_modulator.m
│   ├── sixteen_qam_modulator.m
│   ├── awgn_channel.m
│   ├── bpsk_detector.m
│   ├── qpsk_detector.m
│   ├── eight_psk_detector.m
│   └── sixteen_qam_detector.m

```

## Tools

* MATLAB
* Digital communication simulation
* AWGN channel modeling
* BER analysis

## Note

The original laboratory report is not included in this repository to avoid sharing student numbers and personal information. This repository contains selected MATLAB implementations and summarized project results.
