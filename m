Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29317606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iiEcITDj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYhgI3ut
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/iObMg6p5WcQr8GjZL0kEx2Z/7dvy0hV3kKMVEhO0kc=; b=iiEcITDj07U6d8
	D9FQoWEm5iISRKyMkdmxaB3GhmbvscdgIf19C89uvHB63XN7f58862zwtMVKJVJ6Z0AO4rP0LcmOQ
	jOEuzl1IGzF8+iv5nOZYfOBzDdxGh3ULHm7Qzw+fRsXHtDZS2TA8Rw46lQwh0Go/7yfSnkzQyPBq7
	X0OEBSP6Onj7bzEReEkFoE+enhiU4y0sQQ6bMYG1U7yxz1dgRXJvyQ1bwuN2+B01W4PbcDPos0BhC
	5bTACj+8WFFb34Brwu7fbLo1qZ/j5szWJRtN5Wy2tAr4dUSvpQafCSQJopyIn7NPOs0AySs6DzqMP
	YCLDvV59dYCzeWQYNTCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabmM-00000006VIK-3fe6;
	Mon, 07 Dec 2026 16:41:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabmK-00000006VI1-0oah;
	Mon, 07 Dec 2026 16:41:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DD6161285;
	Mon,  7 Dec 2026 16:41:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170171F0093B;
	Mon,  7 Dec 2026 16:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661687;
	bh=/iObMg6p5WcQr8GjZL0kEx2Z/7dvy0hV3kKMVEhO0kc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GYhgI3utHfiebYp5MlAogRlMUcKMD3BMsb2VMqnoOEF3oevfT76x8vbZ4YBYXCZ6k
	 o/neEtSi79rOlNktYtC/SPK+0QnvqJGZb0OsLbb3zeE6MCavbqn0oZKOEqLJpmEkVI
	 X5uY/VlOfFN3W8ddtKOrsWX0eXz7WGGEwHubwUevRVqT0jOPB8TJRTvDwK16Ee83d2
	 GdXoPPGZAhjmTqLmde7sU6jptN6tjHiCABtSw/zY+cBqOwlD9sMk/Amvn9XS90FWlB
	 EoPjnYEF5ai0O+oUkGiXWH6uBeTLVieZdtTu6HMI3lcWGwDMCXO5T3MX5UXkTIWK8U
	 KkN2kwN8xLoPw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Mon, 07 Dec 2026 17:40:38 +0100
Subject: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661650; l=1849;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=yGOV5pBZKyk2JHTYo2bCXKKeABUb1VosmM72TkviGhE=;
 b=nMl5PU7tKv/LLtXkB7SYCvncISGj3UpGOiSxgq9oWfVQyF0Lp4bGLtD/Twpu0AtTaShVaZ6pA
 oRu9XV7n6fPBhC0eMAGKbYj48TIGGNNRdmrJml8RsqRvDeJ+CMVv5Jb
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
 drivers/acpi/x86/lpss.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/acpi/x86/lpss.c b/drivers/acpi/x86/lpss.c
index fa0f1b61614d..b5cbcdeb45d7 100644
--- a/drivers/acpi/x86/lpss.c
+++ b/drivers/acpi/x86/lpss.c
@@ -431,13 +431,13 @@ static int register_device_clock(struct acpi_device *adev,
 	prv_base = pdata->mmio_base + dev_desc->prv_offset;
 
 	if (pdata->fixed_clk_rate) {
-		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
+		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
 					      pdata->fixed_clk_rate);
 		goto out;
 	}
 
 	if (dev_desc->flags & LPSS_CLK_GATE) {
-		clk = clk_register_gate(NULL, devname, parent, 0,
+		clk = clk_register_gate(&adev->dev, devname, parent, 0,
 					prv_base, 0, 0, NULL);
 		parent = devname;
 	}
@@ -450,7 +450,7 @@ static int register_device_clock(struct acpi_device *adev,
 		clk_name = kasprintf(GFP_KERNEL, "%s-div", devname);
 		if (!clk_name)
 			return -ENOMEM;
-		clk = clk_register_fractional_divider(NULL, clk_name, parent,
+		clk = clk_register_fractional_divider(&adev->dev, clk_name, parent,
 						      0, prv_base, 1, 15, 16, 15,
 						      CLK_FRAC_DIVIDER_POWER_OF_TWO_PS,
 						      NULL);
@@ -461,7 +461,7 @@ static int register_device_clock(struct acpi_device *adev,
 			kfree(parent);
 			return -ENOMEM;
 		}
-		clk = clk_register_gate(NULL, clk_name, parent,
+		clk = clk_register_gate(&adev->dev, clk_name, parent,
 					CLK_SET_RATE_PARENT | CLK_SET_RATE_GATE,
 					prv_base, 31, 0, NULL);
 		kfree(parent);

-- 
2.56.1


