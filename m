Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B4C606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fZJlM799;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuD8W3Kq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PfOvifn/6g/zT5IdR66NtlzEIr6rzXwIUbOC11u+bss=; b=fZJlM799ZmeGMmBZvRNl3pmkcG
	XvA0EXm9kB1Tw6iD/0G5ANX12JM7MIuweMtX2kydLdrluoDhPf4TcTFnf44+fhPLTyuTFmCoAOgMs
	uZ/e0yyJYzkILvgayuhw3RSIV/VYe/sN6Vp9jY1whKA6uryxe6WUZJEqpr5IJv2d65GOkVccyeyYA
	spzQ1DBv1W5mTiCplnpEZ0OJGwh3swkHIPlhi3/W9kbDGt0WiIL6Kl/RyeRJB3awroVDSed2WBuO6
	nAAR1FDzK04YrnXBy4LTXC/Y1AKX81WTb1vHYbRHdogHDkJSkFkDOEU6x3lylQSB47BSgtlwohATU
	rva2tWvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcIJ-00000007yV2-2Rl8;
	Mon, 21 Dec 2026 12:15:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcGx-00000007y7j-35CE;
	Mon, 21 Dec 2026 12:13:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0DE661E81;
	Mon, 21 Dec 2026 12:13:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=DQiDq2Rfe6/M4KhyJA2tMjIm/CZdiKL9O2JshoPsqcP27rB3P+v6kkObhb1xLUFQvHnh
	 cn/UmOefpnh/6LTdOLhyPx3/VBzJA3p6Y4HUO3xLGeqKQ9CZjHxkLQaLjVnfASdDr4r3I
	 azjUyknJfP2JR0nEiWJLz/PcHGCcvqTPD36kgz8PFVZhVnj43neeLR0tS5hGAuqdeHkOn
	 vJwmRQXF4QeGwjWwZgtQnEYDhlokAJ/zxnXwAVx9r8XCFBl+Bmttw9UEBItAgQL5n8hus
	 cMihM/FKKuztc1M4nFBmlaNoVEbG7zmb+kn8oZYijwyYYlmQdCuuZBaE+F5VfcBbWWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PfOvifn/6g/zT5IdR66NtlzEIr6rzXwIUbOC11u+bss=;
	b=z84wAytT+ErHLySSrLCugxYy/3fuMyXm1gaGHYzHwXd8R5+KmGjq2SJ8oUaVFbx5FzvO
	 SoErXozR4AldzRGpOJtv5WvxZu3Ag0qvTwr7cr92Qrvs/tr/PWvQoK+aW9bTniMvZHjta
	 4s9YeMLJJWLAmVpxRjUF7LvdYhRryZ24viwjFRzspU4RIaj28dJqbNCnzgGxOFuM9jKNn
	 sWe+Tc2WIReQzl0K3sNq9mEkC97J+jv4gRf39m3Cnb01SXbOV6QlNOettgue2Hx7BF2mM
	 hCj2ygIUTssxVHL42Nx63tnb03iycCk7CGeaaZJnXYfVqVuu+kFKvacJMGnP4OKRgaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7535C1F000DC;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=PfOvifn/6g/zT5IdR66NtlzEIr6rzXwIUbOC11u+bss=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZuD8W3KqtG8rAarV34rADJA5MgjUaBUs82/XR0GJv6JqAQECGI5VTI0kjEmq1kB+C
	 gHBtDdWsGiszilTIXmQKHfagw8K/4J1LAHDbgW9tRtTBFogD9zLzA806RqgmzHxAqF
	 e/M3i/y3lC8o5GjvVusHgIsferPp3GndJ11kUbyjbR7gOjjTTugIFUKCqoEHCUA5Rs
	 5FYLbBsNxWEO+luj5o+mIYDcYyQnJbr0RvVKLyHaDnufr7OR6G7HwbxVLAcBKVum0E
	 pUEBUd1m78iwqsO7RgXjzvhSuPM/vegPWNdDxBZBQ1AF7fIpcU1QRWNpmyarW5yv/4
	 38qccxr/tgTXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F193056232;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:36 +0000
Subject: [PATCH v2 3/5] thermal/drivers/mediatek: Add support for setting
 sampling mode per SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-mt6797-thermal-support-v2-3-3ba853f2f264@protonmail.ch>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
In-Reply-To: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=2237;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=1udp9fFgmEKMl3WtSxupY7ayA5+531fkyGfBBYC5JSQ=;
 b=XZ+BCb/KCIt0V1akO0C5ulgoJ9WmUN3mFbNtCxEqfw4GCEggoQ7df9t3WLb3CYzne0TW9hfi0
 i8Wr4fiWgKgDT15EiQ731b/UCoZiU6XDDnmsVKl8oWlREceFUsf07TQ
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Grisdale <bengris32@protonmail.ch>

The auxadc thermal controllers on MediaTek SoCs support hardware
sampling, controlled via the TEMP_MSRCTL0 register.

The sensors on some SoCs may suffer from a certain amount of
jitter between readings. To mitigate this, especially on mobile
SoCs, MediaTek usually enables this sampling functionality [1].

Add a new member msr_sample to the compatible data for configuring
this on a per-SoC basis. No functional change intended for existing
SoCs as the default remains 0.

Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/mediatek/thermal/mt6797/src/mtk_tc.c#L898 [1]
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/thermal/mediatek/auxadc_thermal.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 4c8f155c8a50..2a1ddb94ef37 100644
--- a/drivers/thermal/mediatek/auxadc_thermal.c
+++ b/drivers/thermal/mediatek/auxadc_thermal.c
@@ -84,6 +84,14 @@
 
 #define TEMP_AHBPOLL_ADC_POLL_INTERVAL(x)	(x)
 
+#define TEMP_MSRCTL0_SAMPLE(x)		((x) | ((x) << 3) | ((x) << 6) | ((x) << 9))
+#define TEMP_MSRCTL0_1_SAMPLE		0
+#define TEMP_MSRCTL0_2_SAMPLES		1
+#define TEMP_MSRCTL0_2_OF_4_SAMPLES	2
+#define TEMP_MSRCTL0_4_OF_6_SAMPLES	3
+#define TEMP_MSRCTL0_8_OF_10_SAMPLES	4
+#define TEMP_MSRCTL0_16_OF_18_SAMPLES	5
+
 #define TEMP_ADCWRITECTRL_ADC_PNP_WRITE		BIT(0)
 #define TEMP_ADCWRITECTRL_ADC_MUX_WRITE		BIT(1)
 
@@ -332,6 +340,7 @@ struct mtk_thermal_data {
 	u32 apmixed_buffer_ctl_reg;
 	u32 apmixed_buffer_ctl_mask;
 	u32 apmixed_buffer_ctl_set;
+	u32 msr_sample;
 };
 
 struct mtk_thermal {
@@ -938,8 +947,9 @@ static void mtk_thermal_init_bank(struct mtk_thermal *mt, int num,
 	writel(TEMP_AHBPOLL_ADC_POLL_INTERVAL(768),
 	       controller_base + TEMP_AHBPOLL);
 
-	/* temperature sampling control, 1 sample */
-	writel(0x0, controller_base + TEMP_MSRCTL0);
+	/* temperature sampling control */
+	writel(TEMP_MSRCTL0_SAMPLE(conf->msr_sample),
+	       controller_base + TEMP_MSRCTL0);
 
 	/* exceed this polling time, IRQ would be inserted */
 	writel(0xffffffff, controller_base + TEMP_AHBTO);

-- 
2.56.1



