Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E541C606A333
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TkKLOUit;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYNy/bia
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=; b=TkKLOUitGMbCM34CLvh++mgYBR
	EgnWwO6LKI8XFzSsrVlT7D2YCgBqMoObXEF1Eg0ucCNtlpcvt4drVsBqQ6ow14LWjOq09a87097PY
	Kojj9qY6e8xFwFM4x5Lqod/6m5dIud2CcJs5e3CmgCFWhMSNtgLKETtW12yZILp8aHfCquoT2bwNm
	/Zm9L5M2kmnrhpq01aekr5bl0B5sxnl2OJyli92Ct9W9aTddbjd8BVfoUnrXl+yhs/L5pWyShOY/M
	VMhATaILZ/LtZpvsqX6b/8iO/nR7Ptbi4K7xDBxallIB/vE+9bx67UicK8yS6gcOEoHP/4Jqxzvfr
	GyfFq+Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBC-00000009Ik8-2HU4;
	Tue, 01 Dec 2026 20:10:22 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUB8-00000009Iic-20VW
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 20:10:20 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c4322d310e7so1096297966b.0
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 12:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155816; x=1796760616; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=;
        b=LYNy/biaGSg+hGpk5p3hX/+6R+0CB/NfMgJMjjGM69BngGffN+06WLgSaIiRra5qTW
         5FNbVXjVCdwKp7/fsnYXVG+aRuhBwlup6cF7UcP9zBcHPAn7KyQIXqzccqpMIeRwVMS6
         EHJubThShoW4kQEzQ8gqYG4lG5XvSs8/op+QY0/KEtmEnVjEkdtzEBFbmmB0U24sSP7B
         aoG96CU05vGx9J14d0V8A0xAhVjqFKKultNDBTd/7uR0ZMCQUcTCgcP/z2rk2p39hxC2
         SNA1OQt0CFpWW71BSbSR4v8IcMp8tvZKuQRsj5GIO+H9lNaWmpVWI+LHQrqRkT9FEZKC
         Cx8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155816; x=1796760616;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E8rQ+f8C/ltv8IzA3mljUPZmgP+jOXNolU/e5zsyuz8=;
        b=cyzdgg+CStLcuIzccFD0doM9KEutBr1Azw3ewq0eGVLPsYGFJUX3AedOJsQqhLl0iF
         v6ieeQHAzHHsLjPM3NcP3WHWpObVQdeBmzOayE5NKJPspmr3AJasfRhwkovLKZijE/PL
         Y7AoVd9tNuy0jIKptJCtPnYsqlGcFguJKM9PfUFCa7Q4C4mA5HJKhUmPlQsdnAL9Q7jE
         XthIjgZlEbv/rCvNUQOsqVN9LReT8+Y1OWNb+g4YgLBE9vVGtjexZoT4zroC3KcfGr1t
         bFYDD04OUpd3S0whjdEFTzRjyQNkEcBgle21Mx2Q3OpK+piNYQ63kmAUuvO6wAU1Ql0z
         dQwA==
X-Forwarded-Encrypted: i=1; AL+hErFkrSH8RZy+jM3h6IzUIAQOvgx7odiKedu1ZQ8I0yCYfyw9kgYySq2qIZff1q6CTDiYxozJ2GhDNZFontmslQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9xrhobDOyVpSFiMCo6b85gpy+LsQhcf2lHDLEVsLuEQkxYQQNJ
	4kqh3PIOebR2wUPzPM+l20z7JCxmWDLtqAY9RDFHrtzOBWSqgDA4hjofF1Al35jwTPVXT7NN
X-Gm-Gg: AZFdTZeXla5C5oyChEp/wjhY/FEvESRXtU7P5FmZHJU+XR3TD4wZVvSzKBrw7qRCoFx
	SIXtFgFcxMn0CGHXg7HYEdoPwXlX4EtZFTMGFj2G10cnK5qKVDyYnP6Ir4rZP3XpX1WNdbpCwfG
	XFAX0SQnX13L6HxKJn+w394KsjpPqdiiaQe8X2dNmGcMb1TBypfNZAolW/IsgJC6UhtLTPUMFwZ
	im/BsUw+kMqy3tAQjM6XzpFzZ+8nxNZ5fLgZ/3IKyeBA/wHMViQ1PRKcjmVWgz2csqxYG6G8JXK
	c+YHK2yKpjNFrHtrX2CuKXYOK1CqHLCVb58PG4KiN1y4zefIMsQEVdyuzwQ3U68EaxYA53VSx6d
	Uq9Dq9/iNktg9d4M8iG1CoTVcTjkhTvEbRA9YVNy7gIVXQqLFwWM3kNhjaVgyKXGtTPKYPP+HHv
	1x65LPGM+qVry/TWLhFonkpRIyRu/WhBeJAVrp6ErVaTJdGDV7vCqi8WTdPWY+5kvNsO/5Jzl5d
	qJjrp0qMxcWXaUgoPN4cUP4/XFtGMzL+wZvYuo+T/J8yczFQm/YnhooRAL1R+zT6cjVtt3Mp4g0
	BvlAJrh3XuAnFO3xOQ6EiSDH6O/cg84sYJyoFgSskDlgnMOdKtWywTFZwvC8k/SX
X-Received: by 2002:a17:906:c1d3:b0:c2a:34fe:ea4d with SMTP id a640c23a62f3a-c513aafb433mr2300225866b.25.1796155815971;
        Tue, 01 Dec 2026 12:10:15 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:14 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Subject: [PATCH v4 0/6] arm64: mediatek: Add initial MT6895 and Xiaomi Poco
 X4 GT support
Date: Tue, 01 Dec 2026 23:10:03 +0300
Message-Id: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WQSW7DMAxFr2JoXRkSNdjKqvcouqBlKlHhobUUo
 0WQu1eOuzCa5Qf5HocbS7RESuxU3dhCa0xxnkrQLxXzF5zOxGNfMgMBVkopeJxijjjwMdvWGS4
 tBdlJpGAMK9DnQiF+P4Rv73tO1+6DfN4sW8clpjwvP4+Jq9z6/uTCgBQWoDagGt1wyTHh0FM9k
 Hw9jxiH2s8j26wrHDip/i+1AhdcYycQXUDlnnB1wOEZVwV3xmtrXENW9Uf8vh+10Ne1PCvvl7I
 OE/FSH2M+Vb1UrXGWXGgBhFLaiQ7INA15ILQ6ACJo64vs/gtTZ323gQEAAA==
X-Change-ID: 20261110-initial-mt6895-16ef1b1aef55
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121018_582713_082FED6A 
X-CRM114-Status: GOOD (  22.68  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for the MediaTek MT6895 (Dimensity
8000/8100) SoC and the Xiaomi xaga board, sold as Xiaomi Poco X4 GT, Redmi
Note 11T Pro/Pro+ and Redmi K50i. It is enough to boot to an initramfs
with a serial console, CPU idle, the CPU and DSU PMUs and the volume down
key.

Bootloader dependency
---------------------
This was tested with a modified LK bootloader that is not public.
The stock LK cannot boot this DT, as its Android fixups expect nodes
that are not present here.

The DT relies on the bootloader to:

 - update the /memory node
 - add all firmware carveouts to /reserved-memory
 - pass the command line from the boot image

The carveout addresses are therefore not listed in the DT, as the
bootloader allocates some of them dynamically. I can describe the
fixed ones in the DT if that is preferred.

Firmware behaviour
------------------
Two things in the stock TF-A affect what the DT describes, but not the
DT itself:

 - TF-A rejects CPU_SUSPEND for about the first 40 seconds after boot.
   The vendor kernel lifts this earlier with a SiP call, so with this
   series the idle states only start to be used after that time.
 - The DSU PMU registers are lost when the cluster powers down. TF-A
   can preserve them (PRESERVE_DSU_PMU_REGS), but the MediaTek firmware
   does not, so DSU PMU counts are only reliable while the cluster stays
   powered up.

Testing
-------
Tested on a Poco X4 GT with 8 GiB of RAM, using a minimal config and a
script in the initramfs. The results were:

 - All 8 CPUs come up and match the DT (A55 on 0-3, A78 on 4-7), and
   CPUs 1-7 can be taken offline and brought back through PSCI.
 - The cache sizes and geometry in sysfs match the CCSIDR registers on
   every CPU.
 - The redistributor is found for each CPU, and timer interrupts reach
   every CPU.
 - Once TF-A accepts CPU_SUSPEND, every CPU enters the CPU and cluster
   power down states, and the system timer wakes them up as the
   broadcast timer.
 - Each core PMU counts only on its own CPUs, and its overflow interrupt
   arrives on the right CPU through its PPI partition.
 - The DSU PMU counts, and its overflow interrupt arrives on SPI 18.
 - The pin configuration of the UART0 and keypad pins matches the DT.
 - The volume down key reports presses and releases, with no bounce
   through the 32 ms debounce.
 - UART0 output works at 921600 baud, and its TX interrupt fires on the
   expected line.
 - About 7 GiB of RAM was written and verified with no errors, with the
   carveouts added by the bootloader.
 - The watchdog resets the board once it is no longer pinged, and the
   ramoops console log survives that reset.

UART1 is disabled and was not tested. Only a minimal config was tested
on the device, not defconfig.

Tool use
--------
The commit messages, this cover letter and the test script were
drafted with Claude Code (Claude Opus 5.5). I reviewed them
and tested the result on the device.

Based on next-20261201.

---
Changes in v4:
- SoC DT: add the EL2 virtual timer interrupt (PPI 12) to the
  architected timer.
- SoC DT: wrap lines longer than 80 columns.
- Board DT: move the keypad pinctrl properties before the
  vendor-specific ones, as required by the DTS coding style.
- Drop the keypad binding patch, it was applied to the input tree and
  is in linux-next.
- Drop the dependency on the MT6895 pinctrl series, as it is now in
  linux-next.
- Rebase onto next-20261201.
- Link to v3: https://patch.msgid.link/20261123-initial-mt6895-v3-0-95c46597e63d@gmail.com

Changes in v3:
- Drop the watchdog binding and driver patches, they are now in
  linux-next (next-20261119).
- Board DT: use a zero-size placeholder for the memory node,
  instead of hardcoding the size.
- Board DT: order properties alphabetically.
- Board DT: drop Angelo's Reviewed-by, as the memory node was changed
  beyond the requested property reordering.
- Rebase onto next-20261120.
- Link to v2: https://patch.msgid.link/20261113-initial-mt6895-v2-0-4ab0aa9fa391@gmail.com

Changes in v2:
- Describe MT6895 as Dimensity 8000/8100 in the commit messages.
- watchdog binding: drop the mediatek,mt6589-wdt fallback, as the
  MT6895 reset layout is not known, and drop Conor's Acked-by.
- New patch: add the MT6895 compatible to the mtk_wdt driver.
- New patches: system timer and keypad bindings, pinmux header.
- SoC DT: add the cache nodes, CPU capacities and idle states, the CPU
  PMUs with PPI partitions, the DSU PMU, the system timer with a 13 MHz
  clock, the pin controller and the keypad.
- SoC DT: use IRQ_TYPE_LEVEL_HIGH for the architected timer PPIs.
- SoC DT: order the nodes as required by dt-check-style.
- Board DT: add the UART0 pins and the volume down key.
- The series now depends on the MT6895 pinctrl series.
- Link to v1: https://patch.msgid.link/20261105210622.523747-1-asalde.le1@gmail.com

---
Alexander Letuchiy (6):
      dt-bindings: arm: mediatek: Add MT6895 and Xiaomi Poco X4 GT
      dt-bindings: serial: mediatek,uart: Add compatible for MT6895
      dt-bindings: timer: mediatek,timer: Add compatible for MT6895
      arm64: dts: mediatek: Add MT6895 pinmux macro header file
      arm64: dts: mediatek: Add MT6895 SoC
      arm64: dts: mediatek: Add Xiaomi Poco X4 GT

 .../devicetree/bindings/arm/mediatek.yaml          |    4 +
 .../devicetree/bindings/serial/mediatek,uart.yaml  |    1 +
 .../devicetree/bindings/timer/mediatek,timer.yaml  |    1 +
 arch/arm64/boot/dts/mediatek/Makefile              |    1 +
 arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h      | 1524 ++++++++++++++++++++
 .../arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts |   87 ++
 arch/arm64/boot/dts/mediatek/mt6895.dtsi           |  465 ++++++
 7 files changed, 2083 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261110-initial-mt6895-16ef1b1aef55

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>


