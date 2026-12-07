Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38825606A322
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uoJhmFXM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfGuDNej
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mX8NmCKCQWUvnC2h6fisg51Mthf/7Ik9HBHEEoeEpmg=; b=uoJhmFXMtsb4h4
	YAJ15Q9XI0CxR9CCiClskmSW2o/xowmkJWYApRFJjzlnIIOPbG0imZxFFMnR77thnCeZL6M/lbrpK
	JfNDQaJJci+SnsYpJPUsoTIjn4vOXy8HoM8/Be/F3v+yisI6lI8oAr1AYk6UwM7zY4hOJ4cmhkrBm
	EvtI3wdAMrIcTowISE8SkDmmCU/12c6YfZAi6SEHLhAAvrtdhrTOt5Mh6ZKetlnIFoNwval+HW7Hr
	djKkObGt4tH2slAc5/fxou4lOF1K1GBEXPXEYMw++15t9PmTIDPzY3ge8KjII+14l2F/QhWZpvrAC
	+Aln/PhvynaL3gaI2AVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabog-00000006VpH-3wtv;
	Mon, 07 Dec 2026 16:43:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabof-00000006Vos-10Dv;
	Mon, 07 Dec 2026 16:43:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F9D6622DE;
	Mon,  7 Dec 2026 16:43:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3729F1F00936;
	Mon,  7 Dec 2026 16:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661832;
	bh=mX8NmCKCQWUvnC2h6fisg51Mthf/7Ik9HBHEEoeEpmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mfGuDNejFiKc6GnkHf0hRA6nDLgd7PEMbJGtoFB0WRS8EPoDHHQ8M66LhofLiPTr/
	 F1FpCGxg19SbP8sUOhKVVeVpqE7KyAyJ34w65B0wgrIFirfaJRZwQu71l05xFABc24
	 qZBnjGkLibMHpHbRTYpanflr8Hh3D4r7cDoaa+lF09kMWvxtkviWapRoxqSz8GpQSt
	 axOnfvVvjgV+hQZFYNnMYerXA9EIX5Ffs4xs4eBfgEdfZC9A9YvcEqMCs8bBhhPvfD
	 7msFf9sExgjk6AgzMAVNwypGAILv4Shapa/p7nPUuQEeBn5zt8V5fejj4vWsG9vA3x
	 BqyuwkGF+amJg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:46 +0100
Subject: [PATCH RFT 09/19] clk: visconti: Pass struct device * in clock
 registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-topic-clk_chore_nulldev-v1-9-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=1695;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=S2bF7yDNCDY5kevJZEVcqjl+IYrRuDDrADN5NyRmbbU=;
 b=dpXFn7Y8QOS5ZsYrXFSyXLzapEuNzVEx8C4kXEfxmwsjB+THuhDcYFqFAw1NBRz/+fKVdf2s7
 zciN+VczDjkD0kPSOAeBJm9fIO1zN/bVu8obegHIpyNuZKs8NI9Kw9l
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
 drivers/clk/visconti/clkc-tmpv770x.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/visconti/clkc-tmpv770x.c b/drivers/clk/visconti/clkc-tmpv770x.c
index 1e2e8d6437fe..a8a3e4e4b127 100644
--- a/drivers/clk/visconti/clkc-tmpv770x.c
+++ b/drivers/clk/visconti/clkc-tmpv770x.c
@@ -316,12 +316,12 @@ static int visconti_clk_probe(struct platform_device *pdev)
 
 	for (i = 0; i < (ARRAY_SIZE(fixed_clk_tables)); i++)
 		ctx->clk_data.hws[fixed_clk_tables[i].id] =
-			clk_hw_register_fixed_factor(NULL,
-						     fixed_clk_tables[i].name,
-						     fixed_clk_tables[i].parent,
-						     fixed_clk_tables[i].flag,
-						     fixed_clk_tables[i].mult,
-						     fixed_clk_tables[i].div);
+			devm_clk_hw_register_fixed_factor(dev,
+							  fixed_clk_tables[i].name,
+							  fixed_clk_tables[i].parent,
+							  fixed_clk_tables[i].flag,
+							  fixed_clk_tables[i].mult,
+							  fixed_clk_tables[i].div);
 
 	ret = visconti_clk_register_gates(ctx, clk_gate_tables,
 				    ARRAY_SIZE(clk_gate_tables), clk_reset_data,
@@ -347,7 +347,7 @@ static int visconti_clk_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, &ctx->clk_data);
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, &ctx->clk_data);
 }
 
 static const struct of_device_id visconti_clk_ids[] = {

-- 
2.56.1


