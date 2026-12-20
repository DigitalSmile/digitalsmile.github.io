---
title: Raspberry Pi cluster, part 1
author: digitalsmile
description: Why I decided to build a miniature server rack at home, how I chose the Compute Module 4 and what went wrong with my first NVMe drives.
date: 2024-06-27
lang: en
feed_id: /en/posts/farm-intro/
image: /assets/img/farm.webp
thumbnail: /assets/img/farm-thumb.webp
width: 703
height: 637
categories: [RP4-farm]
tags: [hardware, raspberrypi, datacenters]
---

## Introduction

I got the idea to build a compute cluster at home after I joined the
[infrastructure team at Yandex](https://yandex-infrastructure.notion.site/).
With more than ten years in IT, I was familiar with data centers, networking,
power, virtualization and containers. What was new to me was seeing all those
things work together on such a huge scale.

Yandex runs [several data centers](https://yandex.ru/company/technologies/datacenter)
with tens of thousands of hosts between them. Someone has to manage all that
hardware! Restarting a stuck VM or container is just one small part of a
DevOps or SRE engineer’s day. There are host machines to update, servers to
power and cool, and network connections to keep running.

Seeing the scale of it all made me realize how much I still had to learn.
I wanted to get my hands on the hardware, too. I couldn’t think of a way to do
that without interrupting my colleagues, so I decided to build a rack of my
own at home. A full-size server rack was out of the question, at least if I
wanted my family to let me keep living there.

That led me to [systems on a chip (SoCs)](https://habr.com/ru/articles/417319/).
They’re compact and easy to maintain. Once I’d picked a manufacturer, I could
start designing the rack.

## Choosing the components

Since the whole point was to learn, my requirements were a little vague at
first. Here’s what I wanted from each host.

- At least four CPU cores, with one or two for the host and at least two for containers.
- Virtualization support and at least 8 GB of RAM, with 1–2 GB for the host and the rest for containers.
- An NVMe SSD connected over PCIe, since I expected disk I/O to be a bottleneck.
- At least Gigabit Ethernet to handle heavy traffic between hosts.
- Accessible GPIO pins for sensors and other peripherals.

My first decision was which processor architecture to use. I looked at three groups of boards.

- Mobile x86-64 processors from Intel, AMD and other manufacturers.
- Embedded Arm chips, including Cortex and Armv7 options from STMicroelectronics, Atmel and Texas Instruments.
- Arm64 boards from Raspberry Pi, Orange Pi and other vendors.

The trouble with the x86-64 options was the size of the supporting hardware
and the performance I’d get for my money. Take a modern Intel Pentium or
Celeron board. The smaller the board, the bigger the dent in my wallet.
The low-power chips I looked at had a modest thermal design power (TDP),
and I wanted to run some fairly demanding workloads. Finding a board with
accessible GPIO pins was an adventure in itself.

I’d had high hopes for the second group. The boards I found were expensive,
though, and aimed at embedded applications with very different workloads.
Most ran a real-time operating system or a stripped-down version of Linux.

The third group turned out to be the best fit. I’d always put Raspberry Pi
in the same category as an Arduino project. How much could you really do
beyond blinking a few LEDs? Quite a lot, it turns out. These chips have
plenty of industrial uses, and there were some good options at reasonable prices.

I settled on Raspberry Pi because it was so widely used and had a large
community. Let’s see what we can build with it.

## Raspberry Pi Compute Module 4 and carrier boards

I was surprised to learn that Raspberry Pi offered its hardware in two
forms. There’s the familiar development board for home projects, and there’s
the [Compute Module (CM)](https://www.raspberrypi.com/products/compute-module-4/),
an embedded module that gives you more flexibility in how you connect peripherals.

When I started planning the cluster, the latest model was the CM4, roughly
equivalent to a Raspberry Pi 4 Model B. By the time I wrote this in June 2024,
the Raspberry Pi 5 was out and we were still waiting for news of the CM5
later that year.

The CM4 is a small module that exposes its interfaces through connectors
on the underside. These are its main specifications.

- Broadcom BCM2711 64-bit SoC with four Arm Cortex-A72 cores running at 1.5 GHz
- H.265 (HEVC) decoding up to 4K at 60 fps, H.264 decoding up to 1080p at 60 fps and encoding up to 1080p at 30 fps
- OpenGL ES 3.1 and Vulkan 1.0

You can choose from several configurations.

- 1, 2, 4 or 8 GB of LPDDR4-3200 SDRAM
- 8, 16 or 32 GB of eMMC flash storage, or the Lite version without eMMC
- With or without wireless connectivity

I didn’t need Wi-Fi, so I went with the four-core, 8 GB Lite model without
wireless or onboard eMMC. In hindsight, skipping eMMC was probably a mistake.
It made firmware updates much more complicated for me.

The module needs a carrier board. There are plenty to choose from, including
several from [Waveshare](http://waveshare.com/). With the original requirements
in mind, here’s what one of their boards offers.

- Gigabit Ethernet with an RJ45 connector
- An M.2 M-key slot for a communications module or an NVMe SSD
- Two USB 2.0 Type-A ports and two more USB 2.0 connections via a flat flex cable
- One MIPI DSI display port and two MIPI CSI-2 camera ports, each with a 15-pin, 1 mm pitch connector
- Two HDMI outputs supporting 4K at 30 fps, one via a flat flex cable
- A real-time clock with a battery socket and the ability to wake the CM4
- A 5 V fan header
- A 40-pin GPIO header

The feature that caught my eye was the direct PCIe connection for an NVMe
drive. Almost every guide I found on alternatives to SD cards suggested a
USB-to-SATA III bridge. That was too slow for what I had in mind.

I could see why direct PCIe storage was less common. The CM4 exposes just
one PCIe lane, and Broadcom’s closed firmware made it difficult to work
through compatibility issues with different drives.

Power was another concern. I was looking at drives that could draw more
current than my setup could supply. Even if I found a lower-power SSD, it
was hard to tell in advance whether the firmware could boot from it.
Jeff Geerling maintains a [database of PCIe hardware tests](https://pipci.jeffgeerling.com).
I’d recommend checking it before buying peripherals for a Compute Module.

Choosing an SSD turned into quite an adventure. The carrier board took
drives in two sizes, 2230 and 2242. I didn’t know about the database yet,
so I bought several drives that physically fit and jumped straight into
debugging. Some worked, others didn’t, and sometimes a drive would disappear
altogether.

At first I suspected a bad batch or a mistake in my boot configuration.
I needed to boot directly from the SSD because the Lite module had no eMMC
to fall back on. In the end, switching to a drive model known to work with
the board solved the problem for me. If you’re curious about the debugging
process, I wrote it up in [a bug report for the firmware developers](https://github.com/raspberrypi/rpi-eeprom/issues/505).
