Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A737606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QxfyRC6f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGqDdnJ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2BHA4eD2mm+3xM6GRsCh2Em4Apk6oVvwq/eW2OXb5Kw=; b=QxfyRC6fCR92f0uGm12fBDv3uG
	AaRuGcU74IEsv43yAMTseyOqbgS969TYB+xOhIlhOszr6zsVDw2Xqykzq9HbKTK/351Lhz0LYIIqw
	rJCgwejaXwRNgnPEzgXWZwo9Ps5iFw2MmhPdFUOMMk+056oRF0XwGdV98X9w0SWbd8qUccJwgXAvn
	qjeTr9tB2tTUMcanTwXrjZ5+oQ8MurXyvNJdnbsDy0tb+gq5OLIPoNp5hvJ2x2r0kmy6ABUUh63fU
	FKJ3BywbaqwUoDKOZBZ0AmJQonVqKOqftWw7BWt8iYTr7Upe+kI+LRS1aUpOw6T8Sb6S7VjZLAZa3
	eSmwDejg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabm5-00000006VFP-35DT;
	Mon, 07 Dec 2026 16:41:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabm3-00000006VF7-224o;
	Mon, 07 Dec 2026 16:41:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B3360609F4;
	Mon,  7 Dec 2026 16:41:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525941F00936;
	Mon,  7 Dec 2026 16:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661670;
	bh=2BHA4eD2mm+3xM6GRsCh2Em4Apk6oVvwq/eW2OXb5Kw=;
	h=From:Subject:Date:To:Cc;
	b=FGqDdnJ7tboZqj/ptFuzGCqGLVfAm6gcshCFn86UrXUd5De8J5gsfNixlR7eOnH7w
	 NTiF6SVwYdU0hsjAZr59wjbtldmIG6UDp/3ED3v6SX8pRGiXsiZ7IiMg2ECLFdKo5+
	 qUwvx/QZDS/exuxe9pqxqHNkhPGOEKuVwY82a4sZRuynaaKk60n8K9uY3M5qpWqJ5D
	 5A3FMR1Mos6fI5VctRG6vij26njkSCXiYU3imnah9aOCWdys+3couooKSPqdXfAJJx
	 ymTdSN79CmU3s5CHydmBIJK6wTqEhZWFC6nXnr5AQ+9ofHjspCoyKYU49T58dRmFDo
	 yev+iq3De4ROg==
From: Konrad Dybcio <konradybcio@kernel.org>
Subject: [RFT PATCH 00/19] Associate some clocks with a device
Date: Mon, 07 Dec 2026 17:40:37 +0100
Message-Id: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrBswY9Xaq5QidRx1akgkUSmId
 2/U5Vv8v0FgLxzgmWzgeZUgzkboWwI0fGzPStpowBQLjWmpZjcJKTJjTYPzXNvFmJZXVXUlYpN
 lj/yuIdaT505+5/n1vhyW5ss0HzvY9z8EJH/6ewAAAA==
X-Change-ID: 20261207-topic-clk_chore_nulldev-9f722b338541
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Tan Siewert <tan.siewert@9elements.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Taichi Sugaya <sugaya.taichi@socionext.com>, 
 Takao Orito <orito.takao@socionext.com>, 
 =?utf-8?q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>, 
 Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Martin Tuma <martin.tuma@digiteqautomotive.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Lee Jones <lee@kernel.org>, Jiawen Wu <jiawenwu@trustnetic.com>, 
 Mengyuan Lou <mengyuanlou@net-swift.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>
Cc: linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev, 
 netdev@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=5134;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=gK9z+tDwgaNFrQL0bsHjmn7ckJVX8meHspFzB8sHyuU=;
 b=eJidIXuoAdIdthauNP3X9QgcqDCcUyxN392kgWCN6UfBEImtHnZcyfjHoqKlDonhqG0QyBSFJ
 XlD2gZrzBHqDKA+Mk5oyCnDy8kYv5JgAqGj0GseIm/Xtpou9372R4Ql
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ideally, all clocks within the CCF would be associated with a device.
I asked an LLM to scout the tree and find any low-hanging fruits and
massaged the output a little.

Quite obviously not tested on HW, I expect sashiko to have some
concerns..

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Konrad Dybcio (19):
      ACPI: LPSS: Pass struct device * in clock registration
      clk: aspeed: Pass struct device * in clock registration
      clk: bm1880: Pass struct device * in clock registration
      clk: gemini: Pass struct device * in clock registration
      clk: mediatek: Pass struct device * in clock registration
      clk: milbeaut: Pass struct device * in clock registration
      clk: mmp: Pass struct device * in clock registration
      clk: mvebu: Pass struct device * in clock registration
      clk: visconti: Pass struct device * in clock registration
      clk: x86: Pass struct device * in clock registration
      clk: imx: Pass struct device * in clock registration
      media: mgb4: Pass struct device * in clock registration
      mfd: intel-lpss: Pass struct device * in clock registration
      net: txgbe: Pass struct device * in clock registration
      pinctrl: tegra: Pass struct device * in clock registration
      clk: renesas: Pass struct device * in clock registration
      clk: samsung: Pass struct device * in clock registration
      soc: tegra: Pass struct device * in clock registration
      soc: ti: Pass struct device * in clock registration

 drivers/acpi/x86/lpss.c                        |  8 +--
 drivers/clk/aspeed/clk-aspeed.c                | 16 +++---
 drivers/clk/aspeed/clk-aspeed.h                |  4 +-
 drivers/clk/clk-bm1880.c                       | 72 ++++++++++++++------------
 drivers/clk/clk-gemini.c                       | 19 +++----
 drivers/clk/clk-milbeaut.c                     | 27 +++++-----
 drivers/clk/imx/clk-composite-93.c             | 10 ++--
 drivers/clk/imx/clk-frac-pll.c                 |  7 ++-
 drivers/clk/imx/clk-fracn-gppll.c              | 18 +++----
 drivers/clk/imx/clk-imx8mm.c                   | 24 ++++++---
 drivers/clk/imx/clk-imx8mn.c                   | 24 ++++++---
 drivers/clk/imx/clk-imx8mp.c                   | 30 +++++++----
 drivers/clk/imx/clk-imx8mq.c                   | 28 ++++++----
 drivers/clk/imx/clk-imx8qxp.c                  | 21 +++++---
 drivers/clk/imx/clk-imx93.c                    | 12 +++--
 drivers/clk/imx/clk-scu.c                      |  8 +--
 drivers/clk/imx/clk-scu.h                      | 27 +++++-----
 drivers/clk/imx/clk-sscg-pll.c                 |  4 +-
 drivers/clk/imx/clk.h                          | 20 +++----
 drivers/clk/mediatek/clk-apmixed.c             |  7 +--
 drivers/clk/mediatek/clk-mt6765.c              |  4 +-
 drivers/clk/mediatek/clk-mt6795-apmixedsys.c   |  2 +-
 drivers/clk/mediatek/clk-mt7629.c              |  4 +-
 drivers/clk/mediatek/clk-mt8173-apmixedsys.c   |  2 +-
 drivers/clk/mediatek/clk-mt8188-topckgen.c     |  4 +-
 drivers/clk/mediatek/clk-mt8195-topckgen.c     |  4 +-
 drivers/clk/mediatek/clk-mt8196-vlpckgen.c     |  2 +-
 drivers/clk/mediatek/clk-mtk.c                 | 14 ++---
 drivers/clk/mediatek/clk-mtk.h                 | 11 ++--
 drivers/clk/mmp/clk-apbc.c                     |  6 +--
 drivers/clk/mmp/clk-pxa1908-apbc.c             | 11 ++--
 drivers/clk/mmp/clk-pxa1908-apmu.c             | 11 ++--
 drivers/clk/mmp/clk.h                          |  2 +-
 drivers/clk/mvebu/ap806-system-controller.c    |  4 +-
 drivers/clk/mvebu/armada-37xx-tbg.c            |  2 +-
 drivers/clk/mvebu/armada-37xx-xtal.c           | 10 +---
 drivers/clk/mvebu/cp110-system-controller.c    | 21 ++++----
 drivers/clk/renesas/r7s9210-cpg-mssr.c         |  2 +-
 drivers/clk/renesas/r8a77970-cpg-mssr.c        |  2 +-
 drivers/clk/renesas/r9a06g032-clocks.c         | 12 +++--
 drivers/clk/renesas/rcar-gen2-cpg.c            |  4 +-
 drivers/clk/renesas/rcar-gen3-cpg.c            |  4 +-
 drivers/clk/renesas/rcar-gen4-cpg.c            |  4 +-
 drivers/clk/renesas/renesas-cpg-mssr.c         |  6 +--
 drivers/clk/samsung/clk-cpu.c                  |  2 +-
 drivers/clk/samsung/clk-exynos-clkout.c        |  2 +-
 drivers/clk/samsung/clk-s5pv210-audss.c        | 45 ++++++++--------
 drivers/clk/visconti/clkc-tmpv770x.c           | 14 ++---
 drivers/clk/x86/clk-cgu.c                      | 12 ++---
 drivers/clk/x86/clk-fch.c                      | 21 ++++----
 drivers/media/pci/mgb4/mgb4_core.c             |  2 +-
 drivers/mfd/intel-lpss.c                       | 11 ++--
 drivers/net/ethernet/wangxun/txgbe/txgbe_phy.c |  2 +-
 drivers/pinctrl/tegra/pinctrl-tegra20.c        | 13 ++---
 drivers/soc/tegra/pmc.c                        |  4 +-
 drivers/soc/ti/pruss.c                         |  2 +-
 56 files changed, 366 insertions(+), 298 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-topic-clk_chore_nulldev-9f722b338541

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>


