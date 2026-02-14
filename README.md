# Bare Metal Timer Guide

## Target Hardware

This project targets a development board based on the STM32F030F4P6.

TIM3 is used to generate a 1 kHz periodic event that drives an onboard LED.

---

## Overview

This repository contains a minimal bare metal example demonstrating how to configure and use a general purpose timer.

The project uses:

- CMSIS for register definitions and core support  
- Direct peripheral register access  
- No HAL or vendor abstraction layers  

The purpose is to provide a clear reference for:

- Enabling peripheral clocks  
- Configuring TIM3 prescaler and auto reload registers  
- Generating update events at 1 kHz  
- Driving a GPIO from a timer event  

---

## What This Example Does

- Enables the TIM3 peripheral clock  
- Configures TIM3 as an upcounter  
- Sets the timer to overflow at 1 kHz  
- Toggles an LED on each update event  

All configuration is performed at the register level using CMSIS definitions.

---

## Project Structure

The project includes:

- Startup code  
- Linker script  
- Application source files  
- CMSIS headers  
- Makefile in the project root  

---

## Build Instructions

From the root directory of the project, run:

```
make all
```

This builds the firmware image.

---

## Flashing

Flashing is performed using OpenOCD. Ensure your debug probe is connected and OpenOCD is properly configured for the target.

---

## Requirements

- ARM GCC toolchain  
- Make  
- CMSIS headers  
- OpenOCD  
- ST-Link or compatible debug probe  

---

## Notes

This project is intended as a foundational example for understanding general purpose timers on STM32 devices using CMSIS and direct register access.


