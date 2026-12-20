---
layout: farm
title: Raspberry Pi cluster
description: Inside my four-node Raspberry Pi Compute Module 4 Lite cluster, including the NVMe drives that booted over USB but failed on PCIe.
image: /assets/img/farm.webp
---

I wanted to understand how a server rack works, so I built a desktop version. Each node uses a Raspberry Pi Compute Module 4 Lite with 8 GB of RAM. I chose NVMe for storage and gigabit Ethernet to connect the nodes.

## What I learned during the build

All six drives of the same model worked over USB. Only two booted when connected directly to the Waveshare board. Switching to Transcend TS256GMTE300S drives solved the problem for me. I shared the experiment and the boot logs in [a discussion with the firmware developers](https://github.com/raspberrypi/rpi-eeprom/issues/505).

Controlling these boards from Java led to my [talk on the FFM API](/speaking/java-ffm/) and my work on [a Pi4J plugin](/projects/#pi4j).
