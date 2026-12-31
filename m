Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B155606A6BB
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=08usauN4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n+c0j0gjyifgo0tuyLnohHWNhwER819ftON9XKDIgB0=; b=08usauN4zWtIqihkvmcXb+HoC5
	EAY7BKC4RI7BOlFm3mQmaw5ocxTju+g8s1U8VnYq8Rbw6/R7HRVVGQXsH0fCgK1i0IhWrol9ZCP+O
	LdeQbpve/OYXaOcNarGZOfa5NzDqcJbMJRwSN4Rkx3/S7mTA6gfQ8iDOerP27O0qt1j7+f1pcg4Iv
	e4VJ1Mvt1tiKOWQkkriJnXvzCmh9lQaMf65EbZ7Rv03s7ENG+9T8ORpqp7kCj/cqW1zkZIxkL7sv2
	7cJkxMFxjaeQE3hLxV96FdMO/YQ4xW00fmoN984u1pcN+uc2YjvplkIntma4NRMAT0PMhpZXhk1gR
	uNdu68og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQ07-00000000gkA-04hA;
	Thu, 31 Dec 2026 23:56:07 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPzz-00000000gbf-2dky;
	Thu, 31 Dec 2026 23:56:03 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id A46B020227;
	Thu, 31 Dec 2026 23:55:57 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 0/6] arm64: mediatek: Initial MT6878 and Volla Phone Plinius support
Date: Fri,  1 Jan 2027 01:55:43 +0200
Message-ID: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155559_895084_8963A264 
X-CRM114-Status: GOOD (  15.34  )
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

Please consider this series for initial support for the MediaTek MT6878
and the Volla Phone Plinius (Ansuz). It describes the CPU topology,
PSCI, GICv3, architected timer, watchdog and three UARTs.

The CPU types and addresses follow the MIDR and MPIDR values read on the
Plinius. The first four CPUs are Cortex-A55s and the other four are
Cortex-A78s. The Plinius enables UART0 as serial0 and leaves UART1
and UART2 disabled.

The board reserves 2 MiB for Arm Trusted Firmware. Booting this DTB
requires a bootloader that passes the RAM banks and fixed firmware
reservations to Linux. The U-Boot revision in [1] imports these from
the stock bootloader (LK) and preserves no-map. Direct BL33 entry
bypasses LK and requires a separate, complete reservation map.

I read the cache registers on each CPU. The A55s have 64 KiB of L2
each and the A78s have 256 KiB each. All eight cores share a 2 MiB L3
in one DynamIQ cluster.
On the staging kernel, Linux registered the two CPU PMUs and the DSU
PMU, and the idle counters recorded CPU power-down on both CPU types.

Patches 3 and 4 can go through the watchdog tree. They add watchdog
timeout and system restart support. On MT6878, the system power manager
controls reset for the connectivity power domain. The individual radios
have separate reset controls within that domain. I could not verify any
subsystem reset assignments in the Top Reset Generation Unit (TOPRGU),
so the watchdog node omits #reset-cells.

The board binding depends on the Volla and Gigaset vendor prefixes
introduced in patches 1 and 2 of the MT6763 series [2].

I tested the device tree on the Volla Phone Plinius using an earlier
build of my staging tree [3]. That tree also supports display, storage
and input.

The board DTB built with W=1 on next-20261229 with the prerequisites
above and passed schema validation.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi/
[3] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Erik Inkinen (5):
  dt-bindings: arm: mediatek: Add Volla Phone Plinius
  dt-bindings: serial: mediatek: Add MT6878 UART
  dt-bindings: watchdog: mediatek: Add MT6878 watchdog
  watchdog: mediatek: Add MT6878 support
  arm64: dts: mediatek: Add Volla Phone Plinius

Igor Belwon (1):
  arm64: dts: mediatek: Add initial MT6878 support

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 .../bindings/serial/mediatek,uart.yaml        |   1 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml   |   1 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../boot/dts/mediatek/mt6878-volla-ansuz.dts  |  37 ++
 arch/arm64/boot/dts/mediatek/mt6878.dtsi      | 452 ++++++++++++++++++
 drivers/watchdog/mtk_wdt.c                    |   1 +
 7 files changed, 497 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6878.dtsi


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
prerequisite-patch-id: e20e502c77977f3c60685053fa604d10b64ddde0
prerequisite-patch-id: 5c5f77adbf428ab1d7f7d3ed4c6b37aadff03562

