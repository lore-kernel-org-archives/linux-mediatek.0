Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E03606A6B7
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q1Kx7gOI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ayo6/LnH4Mi2FTOhN+YViNMECJ1MO/SrHF6TCgAI2/Y=; b=Q1Kx7gOISoPzxpENWRHw/qf99n
	NaKYRYa3rJezs2wvTxCtx2KTozaVFYpzJw1DyPp8j4TnlZXGP08ars+qFDoeB+4Y9F8CiH8iXfwUX
	PGILp7uCSIe/qHZYJ/mkSftl5wCNTyiLwHUUAEPLFQRkyXndKX3uqOuwCjglrI3b57AV00BxSICzg
	Sj06qlbHOPZil8WuZDcJkwyV2J5REbVsVCe72MYGlqBK9UvFHAZiMHODyjbA2X+bXcRplSCS6EikU
	zJ2vyzt1aZ39HuBz0DfafnBFP6KPH3fJsVzsKAPrhhDOUzPd2eVaJCY8CPr9ofJILvKQeOXb2mOCx
	CG7HdFEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPyh-00000000fdW-1jDh;
	Thu, 31 Dec 2026 23:54:39 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPyd-00000000fYg-2D07;
	Thu, 31 Dec 2026 23:54:36 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 78EF820224;
	Thu, 31 Dec 2026 23:54:33 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jiri Slaby <jirislaby@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 0/7] arm64: mediatek: Initial MT6877 and Volla Phone Quintus support
Date: Fri,  1 Jan 2027 01:54:18 +0200
Message-ID: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155435_734990_7377B06C 
X-CRM114-Status: GOOD (  13.32  )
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

Please consider this series for initial support for the MediaTek MT6877
and the Volla Phone Quintus (Algiz). It describes the Cortex-A55 and
Cortex-A78 cores, PSCI, GICv3, architected timer, watchdog and two
UARTs.

The board reserves 2 MiB for Arm Trusted Firmware. The Quintus enables
UART0 as serial0 and leaves UART1 disabled.

Booting the board requires the RAM banks and fixed reservations from
the stock bootloader (LK). The U-Boot revision in [1] preserves no-map
on these regions. Older builds that pass all reservations through the
FDT reservation table lose that property.

I checked the identification and cache registers on all eight CPUs.
CPUs 6 and 7 report part 0xd41 (Cortex-A78). The vendor tree lists
Cortex-A76 for those two CPUs. The A55s have 128 KiB of L2 each and
the A78s have 256 KiB each. All eight cores share a 2 MiB L3
in one DynamIQ cluster.

The series describes the CPU and DSU performance monitors. CPU and
cluster power-down remain disabled pending firmware verification.

The watchdog patches can be picked up separately. The connectivity
and GPU resets use different registers on MT6877. The driver maps
both lines and observes the GPU reset timing. The SoC description
also includes the watchdog pretimeout interrupt.

The board binding depends on the Volla vendor prefix introduced in
patch 1 of the MT6763 series [2]. This series adds the DARIA prefix
because the Volla Phone Quintus and the DARIA bond share the same ODM
design.

I tested the device tree on the Volla Phone Quintus using an earlier
build of my staging tree [3]. That tree also supports display, storage
and input.

The board DTB built with W=1 on next-20261229 with the prefix above and
passed schema validation.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi/
[3] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Erik Inkinen (7):
  dt-bindings: vendor-prefixes: Add DARIA
  dt-bindings: arm: mediatek: Add Volla Phone Quintus
  dt-bindings: serial: mediatek: Add MT6877 UART
  dt-bindings: watchdog: mediatek: Add MT6877 watchdog
  watchdog: mediatek: Add MT6877 support
  arm64: dts: mediatek: Add initial MT6877 support
  arm64: dts: mediatek: Add Volla Phone Quintus

 .../devicetree/bindings/arm/mediatek.yaml     |   4 +
 .../bindings/serial/mediatek,uart.yaml        |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml   |   1 +
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../boot/dts/mediatek/mt6877-volla-algiz.dts  |  37 ++
 arch/arm64/boot/dts/mediatek/mt6877.dtsi      | 423 ++++++++++++++++++
 drivers/watchdog/mtk_wdt.c                    |  73 ++-
 .../dt-bindings/reset/mediatek,mt6877-wdt.h   |   9 +
 9 files changed, 530 insertions(+), 21 deletions(-)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6877-volla-algiz.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6877.dtsi
 create mode 100644 include/dt-bindings/reset/mediatek,mt6877-wdt.h


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
prerequisite-patch-id: e20e502c77977f3c60685053fa604d10b64ddde0

