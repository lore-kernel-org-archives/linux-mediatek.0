Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1E4606A336
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ir+2x0Dy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISDInU/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ibhviajW24Um/Z1NrrehirWupl54gCj9R1GUybjnxo4=; b=ir+2x0DyPWIpG1
	rDQt03kiRwanFYA8YhZiPAxDR5NJfElbFbVQFqplHBON3wOyZ8RY7WPkuME55Rm4ZxrSETID6rT/o
	LKIC4BdzoOnDj96mawj76Rc/NUrps+mka/mBZC105xpOLeS8iqqPPTbRIDd4BwxgJEh0OX6CMnB2J
	gtm8vBxWh2Tc4HTYZcGjGD7LYu0yTrzbwswdwupjEY9jekZi+CaHo1M4WcPOmJJ6U+Oa4kLC3vWmH
	AK/upA7A7mBwSaI6isULFEM3mt6hQ28uqQZ+FmoHnquLz4qGtPO9kGTeXphoirzxE2+qcEVSSuxK6
	wI1LpQDsje7Vq9UM1c5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabmd-00000006VNl-0YAC;
	Mon, 07 Dec 2026 16:41:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabmb-00000006VNJ-1PwU;
	Mon, 07 Dec 2026 16:41:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D2DA843C3C;
	Mon,  7 Dec 2026 16:41:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69C71F0093B;
	Mon,  7 Dec 2026 16:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661704;
	bh=ibhviajW24Um/Z1NrrehirWupl54gCj9R1GUybjnxo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ISDInU/PymnDqHqvNfrtdBBMymZurFJ+jBtYsjFTd/wlUbvYPnVgCLOnHBu80DAsj
	 zd7s34snbfNHnR90i8Bw0YvXNKDH8h8YnaSPrtJZgdlWcHWQfKWR77lAlqqLrU2S6i
	 MjnP/39zNll30iQ9/NEA4zauwKecA+QzE41/GbAHm6NIkELHnbAV7rvVdy7p5cyVIi
	 oeAe0JJsDquhciiFOY9TR6BH9izxF/i4kMOOZVzokOi26E9//t9ECffp9+lY/ycXcZ
	 lY/6rh+MBgNmTdUjqjUV0F0RdQ13dYGRwPYkz2I2zRKRugs/G1ytyjb6gyM8DVIcK6
	 JbCFvZumgBEaQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:39 +0100
Subject: [PATCH RFT 02/19] clk: aspeed: Pass struct device * in clock
 registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-topic-clk_chore_nulldev-v1-2-c6e928b44ea4@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
In-Reply-To: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=4090;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=lEFI9nG0D+54+wfK3tadVRosY4is0mugUImC/jD+zTM=;
 b=OMAdMA7uQWZsHdeu5vlY4DTvZ2xlYtsLPeI3wNhVrkY1hiJ/6yQJkP+Rkovh9Gk0GJXkYly8f
 zbpCbIj7IEgCTHVhOcZRmuZhpM+roevpEcdMCsGknIScJ4NaBQHlbLj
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

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Clock registration functions allow the clocks to be associated with
their provider, e.g. to track their runtime PM state. Pass the nearby
struct device ptr to enable that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/clk/aspeed/clk-aspeed.c | 16 ++++++++--------
 drivers/clk/aspeed/clk-aspeed.h |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/aspeed/clk-aspeed.c b/drivers/clk/aspeed/clk-aspeed.c
index fe9058edd9e8..a0901da955ca 100644
--- a/drivers/clk/aspeed/clk-aspeed.c
+++ b/drivers/clk/aspeed/clk-aspeed.c
@@ -126,7 +126,7 @@ static const struct clk_div_table ast2500_div_table[] = {
 	{ 0 }
 };
 
-static struct clk_hw *aspeed_ast2400_calc_pll(const char *name, u32 val)
+static struct clk_hw *aspeed_ast2400_calc_pll(struct device *dev, const char *name, u32 val)
 {
 	unsigned int mult, div;
 
@@ -142,11 +142,11 @@ static struct clk_hw *aspeed_ast2400_calc_pll(const char *name, u32 val)
 		mult = (2 - od) * (n + 2);
 		div = d + 1;
 	}
-	return clk_hw_register_fixed_factor(NULL, name, "clkin", 0,
+	return clk_hw_register_fixed_factor(dev, name, "clkin", 0,
 			mult, div);
 };
 
-static struct clk_hw *aspeed_ast2500_calc_pll(const char *name, u32 val)
+static struct clk_hw *aspeed_ast2500_calc_pll(struct device *dev, const char *name, u32 val)
 {
 	unsigned int mult, div;
 
@@ -163,7 +163,7 @@ static struct clk_hw *aspeed_ast2500_calc_pll(const char *name, u32 val)
 		div = p + 1;
 	}
 
-	return clk_hw_register_fixed_factor(NULL, name, "clkin", 0,
+	return clk_hw_register_fixed_factor(dev, name, "clkin", 0,
 			mult, div);
 }
 
@@ -437,7 +437,7 @@ static int aspeed_clk_probe(struct platform_device *pdev)
 	 * bootloader, and is exposed to Linux as a read-only clock rate.
 	 */
 	regmap_read(map, ASPEED_MPLL_PARAM, &val);
-	hw = soc_data->calc_pll("mpll", val);
+	hw = soc_data->calc_pll(dev, "mpll", val);
 	if (IS_ERR(hw))
 		return PTR_ERR(hw);
 	aspeed_clk_data->hws[ASPEED_CLK_MPLL] =	hw;
@@ -508,7 +508,7 @@ static int aspeed_clk_probe(struct platform_device *pdev)
 	aspeed_clk_data->hws[ASPEED_CLK_BCLK] = hw;
 
 	/* Fixed 24MHz clock */
-	hw = clk_hw_register_fixed_rate(NULL, "fixed-24m", "clkin",
+	hw = clk_hw_register_fixed_rate(dev, "fixed-24m", "clkin",
 					0, 24000000);
 	if (IS_ERR(hw))
 		return PTR_ERR(hw);
@@ -618,7 +618,7 @@ static void __init aspeed_ast2400_cc(struct regmap *map)
 	 */
 	regmap_read(map, ASPEED_HPLL_PARAM, &val);
 	if (val & AST2400_HPLL_PROGRAMMED)
-		hw = aspeed_ast2400_calc_pll("hpll", val);
+		hw = aspeed_ast2400_calc_pll(NULL, "hpll", val);
 	else
 		hw = clk_hw_register_fixed_rate(NULL, "hpll", "clkin", 0,
 				hpll * 1000000);
@@ -669,7 +669,7 @@ static void __init aspeed_ast2500_cc(struct regmap *map)
 	 * and we assume that it is enabled
 	 */
 	regmap_read(map, ASPEED_HPLL_PARAM, &val);
-	aspeed_clk_data->hws[ASPEED_CLK_HPLL] = aspeed_ast2500_calc_pll("hpll", val);
+	aspeed_clk_data->hws[ASPEED_CLK_HPLL] = aspeed_ast2500_calc_pll(NULL, "hpll", val);
 
 	/* Strap bits 11:9 define the AXI/AHB clock frequency ratio (aka HCLK)*/
 	regmap_read(map, ASPEED_STRAP, &val);
diff --git a/drivers/clk/aspeed/clk-aspeed.h b/drivers/clk/aspeed/clk-aspeed.h
index 5296b15b1c88..2bc17ff607da 100644
--- a/drivers/clk/aspeed/clk-aspeed.h
+++ b/drivers/clk/aspeed/clk-aspeed.h
@@ -72,11 +72,11 @@ struct aspeed_reset {
  * @div_table: Common divider lookup table
  * @eclk_div_table: Divider lookup table for ECLK
  * @mac_div_table: Divider lookup table for MAC (Ethernet) clocks
- * @calc_pll: Callback to maculate common PLL settings
+ * @calc_pll: Callback to calculate common PLL settings; dev is NULL on early init
  */
 struct aspeed_clk_soc_data {
 	const struct clk_div_table *div_table;
 	const struct clk_div_table *eclk_div_table;
 	const struct clk_div_table *mac_div_table;
-	struct clk_hw *(*calc_pll)(const char *name, u32 val);
+	struct clk_hw *(*calc_pll)(struct device *dev, const char *name, u32 val);
 };

-- 
2.56.1


