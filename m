Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F47606A338
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y119jg+o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFv+Rhfw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9a18Zac1ln5V5V/DmA3RXKiesBnK9IFQ9biU2BUbAgE=; b=y119jg+o6RG2+8
	oULwA9+KOcLJcNQvflwa47oPbcTpGgGG730sBjKb3G4jn8SpZarQft8sYteP6dNTi/+ycSFYsTD0A
	wEyYK2xpOwMYClc3+olMzI6CeASVsFxh8gPZxZ/hhGkb5PC42KW+sk70AEojIQ7xG6V7QgyjgS/OS
	TxK3a9bU+KFL57JUbjMj4HFiJjdjaKZPuibFboTLjthnnkHuBnb2Fa+LfYSpCiJd6nU9a8dbRxpXm
	3p3xc+sG/rIz0oyJ2w4xRpTA2mnynolBkQPSm6yq7U0YryGlpaiiUy2N7aUQgR4kJMBj3jrTEPQ0e
	O+eknir6t1eTzuR+2tBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabnm-00000006VeQ-3Sr5;
	Mon, 07 Dec 2026 16:42:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabnk-00000006Vdz-1MzA;
	Mon, 07 Dec 2026 16:42:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08862442BC;
	Mon,  7 Dec 2026 16:42:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE1B1F00936;
	Mon,  7 Dec 2026 16:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661775;
	bh=9a18Zac1ln5V5V/DmA3RXKiesBnK9IFQ9biU2BUbAgE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CFv+RhfwBBybFi579RJldd3XPKMxwz0ZeHJvd9idRjVmkA083xCkGRGg4eLBAYbcq
	 Ltw+IXUSS86hqzeMupLGArnzXg+vyuhrFFHsJB44INwzc2kdO44sGQDrcGZ19AGJpN
	 g0cJb/+MNAefxGbtafqd9oY2pNu0ExiA9HGdq/mbDWamv6rir1jEsO61tuJ4vtc5QQ
	 AtlE4S+fqrzNHhx5j+bhWXOadiWwUp2+SYNfgg4KFzPaZSDKbDKq7PJtE2nHJq8Ogu
	 8DQflPqApezwewOXGV0CfKsUBi02xp+Gb9SN/xa80svAK6SrhXLsqJMLYMLST0y294
	 l0yk6yGB55prg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:43 +0100
Subject: [PATCH RFT 06/19] clk: milbeaut: Pass struct device * in clock
 registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-topic-clk_chore_nulldev-v1-6-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=3808;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=RKJiYD3AF+kVQ6PujLly028dPKITUht+fB7gYvJt9Cc=;
 b=Vh7b4C1jTjN60qTzx66YkhHAlRXpq0N05pd0kI+jEGHxB6CSx0L355NRM0053TzbyOGUBeh+w
 IqtTrYtjTukDCseP8PPVTZUei5Bt872AqtW2gB0Hz0ma9MwOKvDQbeO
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
 drivers/clk/clk-milbeaut.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/clk-milbeaut.c b/drivers/clk/clk-milbeaut.c
index 29c1e5f68c7a..d786e2f4f1be 100644
--- a/drivers/clk/clk-milbeaut.c
+++ b/drivers/clk/clk-milbeaut.c
@@ -496,7 +496,8 @@ static struct clk_hw *m10v_clk_hw_register_divider(struct device *dev,
 	return hw;
 }
 
-static void m10v_reg_div_pre(const struct m10v_clk_div_factors *factors,
+static void m10v_reg_div_pre(struct device *dev,
+			     const struct m10v_clk_div_factors *factors,
 			     struct clk_hw_onecell_data *clk_data,
 			     void __iomem *base)
 {
@@ -512,7 +513,7 @@ static void m10v_reg_div_pre(const struct m10v_clk_div_factors *factors,
 	else
 		write_valid_reg = NULL;
 
-	hw = m10v_clk_hw_register_divider(NULL, factors->name,
+	hw = m10v_clk_hw_register_divider(dev, factors->name,
 					  factors->parent_name,
 					  CLK_SET_RATE_PARENT,
 					  base + factors->offset,
@@ -525,7 +526,8 @@ static void m10v_reg_div_pre(const struct m10v_clk_div_factors *factors,
 		clk_data->hws[factors->onecell_idx] = hw;
 }
 
-static void m10v_reg_fixed_pre(const struct m10v_clk_div_fixed_data *factors,
+static void m10v_reg_fixed_pre(struct device *dev,
+			       const struct m10v_clk_div_fixed_data *factors,
 			       struct clk_hw_onecell_data *clk_data,
 			       const char *parent_name)
 {
@@ -533,20 +535,21 @@ static void m10v_reg_fixed_pre(const struct m10v_clk_div_fixed_data *factors,
 	const char *pn = factors->parent_name ?
 				factors->parent_name : parent_name;
 
-	hw = clk_hw_register_fixed_factor(NULL, factors->name, pn, 0,
+	hw = clk_hw_register_fixed_factor(dev, factors->name, pn, 0,
 					  factors->mult, factors->div);
 
 	if (factors->onecell_idx >= 0)
 		clk_data->hws[factors->onecell_idx] = hw;
 }
 
-static void m10v_reg_mux_pre(const struct m10v_clk_mux_factors *factors,
-			       struct clk_hw_onecell_data *clk_data,
-			       void __iomem *base)
+static void m10v_reg_mux_pre(struct device *dev,
+			     const struct m10v_clk_mux_factors *factors,
+			     struct clk_hw_onecell_data *clk_data,
+			     void __iomem *base)
 {
 	struct clk_hw *hw;
 
-	hw = m10v_clk_hw_register_mux(NULL, factors->name,
+	hw = m10v_clk_hw_register_mux(dev, factors->name,
 				      factors->parent_names,
 				      factors->num_parents,
 				      CLK_SET_RATE_PARENT,
@@ -573,15 +576,15 @@ static int m10v_clk_probe(struct platform_device *pdev)
 	parent_name = of_clk_get_parent_name(np, 0);
 
 	for (id = 0; id < ARRAY_SIZE(m10v_div_factor_data); ++id)
-		m10v_reg_div_pre(&m10v_div_factor_data[id],
+		m10v_reg_div_pre(dev, &m10v_div_factor_data[id],
 				 m10v_clk_data, base);
 
 	for (id = 0; id < ARRAY_SIZE(m10v_div_fixed_data); ++id)
-		m10v_reg_fixed_pre(&m10v_div_fixed_data[id],
+		m10v_reg_fixed_pre(dev, &m10v_div_fixed_data[id],
 				   m10v_clk_data, parent_name);
 
 	for (id = 0; id < ARRAY_SIZE(m10v_mux_factor_data); ++id)
-		m10v_reg_mux_pre(&m10v_mux_factor_data[id],
+		m10v_reg_mux_pre(dev, &m10v_mux_factor_data[id],
 				 m10v_clk_data, base);
 
 	for (id = 0; id < M10V_NUM_CLKS; id++) {
@@ -644,7 +647,7 @@ static void __init m10v_cc_init(struct device_node *np)
 	 * fixed factor.
 	 */
 	for (id = 0; id < ARRAY_SIZE(m10v_pll_fixed_data); ++id)
-		m10v_reg_fixed_pre(&m10v_pll_fixed_data[id],
+		m10v_reg_fixed_pre(NULL, &m10v_pll_fixed_data[id],
 				   m10v_clk_data, parent_name);
 
 	/*

-- 
2.56.1


