Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A7260A3822
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LCRyKzMr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Qcisdbvz0C1sLZ2/0XOQmycCfByeCdEqyu6YYmVFJ18=; b=LCRyKzMrSQsRrtdrCjvvpABMPr
	AzEWtmiFbMGv9XsaZvcQlx82Hv9RXkQEySGu1DeBOo6RAp7ho5AdLf0/Y2QL9wOfoN7j3M2eGbf/F
	b2R1o5RS+c+b+svaO6t1IRffvH+WYm4gEEM+nyP2Ql7UK113a2VcN7Lxv8tCQEYZieub95PWp9ayu
	MLK7A0wyg3ruZCTo8Xo6Z+LJk3HcZNV/SkA65CXF0SUGcslLA7jHzrCqTWLr3Ll0MD3JtEJB/RWzc
	I4ac9Y/v/PfVWaxuTBRfBJtB9+TnJpwVmd5vZms84bQ0pLTD0vKG2kjAY7F/GhGsnyDb3kwDohSzG
	o+rTZi7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPxR-00000000ejL-3kJC;
	Thu, 31 Dec 2026 23:53:21 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPxO-00000000egd-3iyU;
	Thu, 31 Dec 2026 23:53:20 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id DB6D120224;
	Thu, 31 Dec 2026 23:53:16 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Arseniy Velikanov <me@adomerle.pw>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jiri Slaby <jirislaby@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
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
Subject: [PATCH 0/8] arm64: mediatek: Initial MT6789 and MT8781 support
Date: Fri,  1 Jan 2027 01:53:00 +0200
Message-ID: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155319_080096_72BBE4A1 
X-CRM114-Status: GOOD (  14.09  )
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

Please consider this series for the MediaTek MT6789 and its MT8781
tablet variant. It adds the Volla Phone X23 (Vidofnir) and Volla Tablet
(Mimir).

Both boards share the CPU topology, PSCI interface, interrupt
controller, timers, watchdog and UARTs. Each board reserves 2 MiB for
Arm Trusted Firmware. Both enable UART0 as serial0 and leave UART1
disabled.

Booting either board requires the RAM banks and fixed reservations
from the stock bootloader (LK). The U-Boot revision in [1] preserves
no-map on these regions.

I read the cache registers on all eight CPUs on both devices. The
readings agree on private L2 caches of 128 KiB per Cortex-A55 and
256 KiB per Cortex-A76. All eight cores share a 1 MiB L3 in one
DynamIQ cluster.

The CPU and cluster idle states need platform firmware initialization
and remain disabled. The Cortex-A55 and Cortex-A76 PMUs share PPI 7
with separate interrupt partitions for each CPU type.

The watchdog patches can be picked up separately. They expose the
connectivity MCU reset at bit 12 of WDT_SWSYSRST. The vendor drivers
for both devices use this bit. On the Volla Phone X23, I tested the
reset callbacks in a temporary module with the connectivity domain
powered off. The reset was initially asserted. Releasing it and
asserting it again changed only bit 12 and restored the original
register value.

The board bindings depend on the Volla and Gigaset vendor prefixes
introduced in patches 1 and 2 of the MT6763 series [2].

I tested the device trees on the Volla Phone X23 and Volla Tablet
using an earlier build of my staging tree [3]. That tree also supports
storage, display and input on both devices.

The series is based on next-20261229. The board DTBs built with W=1 and
passed schema validation. The watchdog driver also compiled for arm64.

Kind regards,
Erik Inkinen

[1] https://github.com/erikinkinen/u-boot/tree/55bbac9da30c3e050a78dee2fb62dbb81d0049e2
[2] https://lore.kernel.org/r/20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi/
[3] https://github.com/erikinkinen/linux/tree/b4b37d625975ff8d8d04888a45dfd29c3c993685

Arseniy Velikanov (1):
  arm64: dts: mediatek: Add initial MT6789 support

Erik Inkinen (7):
  dt-bindings: arm: mediatek: Add Volla Phone X23 and Tablet
  dt-bindings: serial: mediatek: Add MT6789 UART
  dt-bindings: timer: mediatek: Add MT6789 system timer
  dt-bindings: watchdog: mediatek: Add MT6789 watchdog
  watchdog: mediatek: Add MT6789 support
  arm64: dts: mediatek: Add Volla Phone X23
  arm64: dts: mediatek: Add Volla Tablet

 .../devicetree/bindings/arm/mediatek.yaml     |   8 +
 .../bindings/serial/mediatek,uart.yaml        |   1 +
 .../bindings/timer/mediatek,timer.yaml        |   1 +
 .../bindings/watchdog/mediatek,mtk-wdt.yaml   |   1 +
 arch/arm64/boot/dts/mediatek/Makefile         |   2 +
 .../dts/mediatek/mt6789-volla-vidofnir.dts    |  37 ++
 arch/arm64/boot/dts/mediatek/mt6789.dtsi      | 434 ++++++++++++++++++
 .../boot/dts/mediatek/mt8781-volla-mimir.dts  |  37 ++
 drivers/watchdog/mtk_wdt.c                    |  11 +
 .../dt-bindings/reset/mediatek,mt6789-wdt.h   |   8 +
 10 files changed, 540 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6789-volla-vidofnir.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6789.dtsi
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8781-volla-mimir.dts
 create mode 100644 include/dt-bindings/reset/mediatek,mt6789-wdt.h


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
prerequisite-patch-id: e20e502c77977f3c60685053fa604d10b64ddde0
prerequisite-patch-id: 5c5f77adbf428ab1d7f7d3ed4c6b37aadff03562

