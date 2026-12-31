Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6CA606A6A5
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WeodPLGW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uvxZQcGmi59+Cu3IAz2Lk81QcodjZwGoeltcYATBjdA=; b=WeodPLGW/aul6sTgcsZJ4t5hYE
	TjL7ZIN2UzW9b03HRlzRdnnySxcq365Whlf0lUuoR4AHNxs1oMEqyQLjChOKVzXAsmXzWMK2USKxR
	9WAbwv1rWs/X1/GAOJs0INECKV2phD1B43Zj4jej0gX/YrpKj6dseio8Mzr6kGZaMhRk3Rajtdror
	rEdmbKhDH+S2F23iDFCCFh3Kw15SJt+giVlTPu7aA9h9DQoRRHy04gVna2vhrETHtMXDTn0008Htc
	NSvbdWPbM01pH/3YxNROhxY+QZEo+xKR/Bf+tylBAhnVJ8PFSi3Xdkn1wS9o4BxVWUAPFrfeSmrvc
	C8gxpG7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPrD-00000000dXZ-0WjO;
	Thu, 31 Dec 2026 23:46:55 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPqa-00000000dDq-2gSp;
	Thu, 31 Dec 2026 23:46:19 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id B721C2005C;
	Thu, 31 Dec 2026 23:46:11 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jiri Slaby <jirislaby@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 00/10] arm64: mediatek: Initial MT6763 and Volla Phone support
Date: Fri,  1 Jan 2027 01:45:52 +0200
Message-ID: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_154616_839464_622671F3 
X-CRM114-Status: GOOD (  15.42  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Maintainers,

Please consider this series for initial support for the MediaTek MT6763,
the Volla Phone (Yggdrasil) and the Volla Phone X (Yggdrasil X). The two
phones use the MT6763V. Each board reserves 256 KiB for Arm Trusted
Firmware.

Both boards require a bootloader that passes the RAM size and fixed
firmware reservations to Linux. The U-Boot revision in [1] imports
these from the stock bootloader (LK) and preserves no-map. Older
builds that supply only the RAM size can leave firmware memory
available for allocation.

The SoC description includes both Cortex-A53 clusters. On the original
Volla Phone, the first four CPUs came online with PSCI, but CPU_ON
stalled when starting the second cluster. The stock firmware needs an
additional cluster power-up operation. The Volla Phone X uses a different
firmware call for this operation. Both board descriptions initially
expose only the first cluster. Feedback on this restriction would be
particularly welcome.

Roman Vivchar reported related PSCI limitations on MT6768 [2]. SMP
startup worked there, but entering CPU idle caused RCU stalls and taking
a CPU offline required an additional SiP call to power down the core.

The first two patches register the Volla and Gigaset vendor prefixes
used by several boards. The watchdog binding can go through the
watchdog tree. The MT6768 fallback lets the existing driver handle
all twelve subsystem resets on MT6763.

I tested both device trees on hardware using an earlier build of my
staging tree [3]. Both phones boot from eMMC with working displays,
touchscreens and USB networking. The staging kernel uses additional
firmware calls to bring all eight CPUs online. With the new CPU
description on the original phone, Linux reported a separate 512 KiB
L2 cache for each cluster. I also verified PMU overflow interrupts on
all eight CPUs.

On the original Volla Phone, I also tested dual-SIM operation, LTE data,
Wi-Fi, Bluetooth audio and both front and rear cameras. Incoming GSM
and VoLTE calls woke the phone from deep suspend, with two-way audio
after resume. The additional firmware calls and peripheral drivers are
outside the scope of this initial series.

The series is based on next-20261229. The board DTBs built with W=1 and
passed schema validation. The watchdog driver also compiled for arm64.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com/
[3] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Erik Inkinen (10):
  dt-bindings: vendor-prefixes: Add Volla Systeme GmbH
  dt-bindings: vendor-prefixes: Add Gigaset
  dt-bindings: arm: mediatek: Add Volla Phone and Phone X
  dt-bindings: interrupt-controller: mediatek: Add MT6763 SYSIRQ
  dt-bindings: serial: mediatek: Add MT6763 UART
  dt-bindings: timer: mediatek: Add MT6763 system timer
  dt-bindings: watchdog: mediatek: Add MT6763 watchdog
  arm64: dts: mediatek: Add initial MT6763 support
  arm64: dts: mediatek: Add Volla Phone
  arm64: dts: mediatek: Add Volla Phone X

 .../devicetree/bindings/arm/mediatek.yaml     |   8 +
 .../mediatek,mt6577-sysirq.yaml               |   5 +-
 .../bindings/serial/mediatek,uart.yaml        |   1 +
 .../bindings/timer/mediatek,timer.yaml        |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   4 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml   |   3 +
 arch/arm64/boot/dts/mediatek/Makefile         |   2 +
 .../dts/mediatek/mt6763-volla-yggdrasil.dts   |  48 +++
 .../dts/mediatek/mt6763-volla-yggdrasilx.dts  |  48 +++
 arch/arm64/boot/dts/mediatek/mt6763.dtsi      | 300 ++++++++++++++++++
 10 files changed, 419 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasilx.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763.dtsi


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c

