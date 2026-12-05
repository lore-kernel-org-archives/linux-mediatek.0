Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A4B606A32C
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 01:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jwxJZJkH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki6RJu0t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YGUQMAhEsHL6oZa9gl3+afu1S21X5JdMBHbVJGecwEc=; b=jwxJZJkHkrgqg+NY4EIyqAitj4
	SGd3oUo4/4qtYh4kH0jV1aeX61+d0U8yopXRF8mjWASljcId8MVajHBwGfdI3SFjsUIdhQnQ7LeAE
	Ivt/0uIULea/B5CylDHa3lPvMU6PldCOIr1bVW7KrpRMWt89dYUlx+Dnlp/W+dFeC2FsEaKkk369J
	i5ZYZiaflSQcyIT11gtVyIJofBJ9mOj9TuV9tvFjk6zSIiYP4TTX/fcl3boq08L9wnwBQw/iAf+tG
	tpxBK0OT5+mS0dsOIaSRhWWxqHq3xX/6499qh7h+AYrG82iPhXaSWTQ4T9pWXW2sI7LP34Xm9NNVC
	+dUH1W7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZeuB-00000001sm4-2QEM;
	Sat, 05 Dec 2026 01:49:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZeu1-00000001sje-3jAP;
	Sat, 05 Dec 2026 01:49:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4446A4622C;
	Sat,  5 Dec 2026 01:49:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796435369;
	b=XC6FXLDIxyPiSHkiLsUJVeY4+r+onWKrLPvYFbkAIl4WG7bUABO6j+MGjrTKLCydlEfy
	 GHHAfOiLe4d9n1yE/sLtBgfzjWgucZZItGuoI5uDm/vFidsHVsmn6vQGFPBE7sFmfpE8W
	 vwomGX7ud2hORK1C3u6Bi3W6iIyqh9r/5kp/wzY4iu1E1bpElXalx0cAoRZ5rcDCCEavv
	 Zxox/olqr8E3cBWTFXav02Wuq8n+BZlZW+xC3y37IJ6rfiYq0jWwi7UARb2IvJZYRb3zq
	 PxbOq0Gmws6SHKcOyUeh+LBfF1p/T36EY+Pe2yUjufLlVUeglHRDhpaVv4T/8pJXBSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796435369;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YGUQMAhEsHL6oZa9gl3+afu1S21X5JdMBHbVJGecwEc=;
	b=WTFh327viJ6jEy5yKHtwKLPhrrMO2JzKWPL3oNQsZ930uz46jHt7hCTppkwzaC3GduDQ
	 Ffai6lNBZKuxdLD046r2v2CyVsCv3p3wHymcK1FZOQStc5tMu/GpYAUOeyyRMI4JIPeBA
	 qyiJ/f9iyGhKcPZk4Q7RZ4y1IkbU4vKB3+k+3ZX47ce5kspAVIL84IGw7UbGtgo5jKX4L
	 bFiRY52NseWYiFKtyNZ5i1jIj5V70vNnGRBlH1FRNqjNQSYlRaloMu8K9JZ3Lg7XUk6Ks
	 +O54zvDIgmQdtTCQVouJeMCOe/lVRy5KPpA+IcUpG4QPcAmFFdBf6Cw4ASCiCwLGhrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 750151F00A10;
	Sat,  5 Dec 2026 01:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796435369;
	bh=YGUQMAhEsHL6oZa9gl3+afu1S21X5JdMBHbVJGecwEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=Ki6RJu0tsISBTOt2y6fWFC3kOCtmo3El1es5ip90eAWbmqdWncd2w9gaowWJoFsMk
	 1dBqjcbj2YP5P/DRvcv/7JWl5vn4TBljvN2m86NU1vdq+gbKfDLq8N76jkeY086ZY9
	 iGPPaLhrFxsA5BvOTk6+1m60lrM5W0WGW1e8ZwtkAsEyO76Ut9ypZ+SU0fGwaemGuE
	 efkWhjCPAUsFG2t4FGbbzZIoiawlQz386OoE4NsIDUi8qnV/epqvNmLC8oAMPW7nNU
	 bYzgUnM0i190aRNDl7nEG7FmEnEic3fJbPDuxggZLpDztZevyB1tzEOfsMkzOocRdA
	 ThqrrXqVxduMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 063CA5012D;
	Sat,  5 Dec 2026 01:49:28 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/3] soc: mediatek: mtk-pmic-pwrap: Add MT6789 support
Date: Sat, 05 Dec 2026 01:49:29 +0000
Message-Id: <20261205014926.58916-4-iasnezhkov@gmail.com>
In-Reply-To: <20261205014926.58916-1-iasnezhkov@gmail.com>
References: <20261205014926.58916-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796435366; l=3381;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=7rJnWF/CDIwSZLgPYxGuGvyNxin5LJlY/z+2nUj3Z2o=;
 b=xprLpLT9cz8FQstj7PAbS1pQwRlxgKYbFbz2oDA4W12LFfW30uGGFVK8Y8cUPUzzL+MzGFd7o
 FdbeYLz0RTgA8jadc44Vn4aZncQKEj/yrtadEIXEhTTt3bJdkKF5YQr
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: iasnezhkov@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arseniy Velikanov <me@adomerle.pw>

Add PMIC-Wrapper support for the MediaTek MT6789 (Helio G99/G99+/G100/
G200 and tablet/IoT variant MT8781) SoC.

MT6789 uses the PMIF-SPI arbiter interface with a register layout
similar to MT8195 (TIMER_EN at 0x3E4 and WACS2 software interface at
0x880..0x8A8), using PMIF bank 3 for its primary interrupt registers
(INT_EN at 0x450, INT_FLG at 0x458, INT_CLR at 0x45C, mask 0x180000,
matching PWRAP_INT1_* on MT8195 and PMIF_IRQ_*_3 in
drivers/spmi/spmi-mtk-pmif.c). Register offsets and wrapper parameters
were verified on MT6789 hardware (iKKO MindOne, MT6366 PMIC).

Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes since v5:
- Reworded the commit message to remove the non-upstream MT6833
  reference and describe the MT8195 layout as similar rather than
  identical (per Roman Vivchar).

Updated with an AI coding assistant.

 drivers/soc/mediatek/mtk-pmic-wrap.c | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/soc/mediatek/mtk-pmic-wrap.c b/drivers/soc/mediatek/mtk-pmic-wrap.c
index bdc0f90..a395b96 100644
--- a/drivers/soc/mediatek/mtk-pmic-wrap.c
+++ b/drivers/soc/mediatek/mtk-pmic-wrap.c
@@ -640,6 +640,19 @@ static const int mt6779_regs[] = {
 	[PWRAP_WACS2_VLDCLR] =		0xC28,
 };
 
+static const int mt6789_regs[] = {
+	[PWRAP_INIT_DONE2] =		0x0,
+	[PWRAP_TIMER_EN] =		0x3E4,
+	[PWRAP_INT_EN] =		0x450,
+	[PWRAP_INT_FLG] =		0x458,
+	[PWRAP_INT_CLR] =		0x45C,
+	[PWRAP_WACS2_CMD] =		0x880,
+	[PWRAP_SWINF_2_WDATA_31_0] =	0x884,
+	[PWRAP_SWINF_2_RDATA_31_0] =	0x894,
+	[PWRAP_WACS2_VLDCLR] =		0x8A4,
+	[PWRAP_WACS2_RDATA] =		0x8A8,
+};
+
 static const int mt6795_regs[] = {
 	[PWRAP_MUX_SEL] =		0x0,
 	[PWRAP_WRAP_EN] =		0x4,
@@ -1317,6 +1330,7 @@ enum pwrap_type {
 	PWRAP_MT6572,
 	PWRAP_MT6765,
 	PWRAP_MT6779,
+	PWRAP_MT6789,
 	PWRAP_MT6795,
 	PWRAP_MT6797,
 	PWRAP_MT6873,
@@ -1859,6 +1873,7 @@ static int pwrap_init_cipher(struct pmic_wrapper *wrp)
 	case PWRAP_MT7622:
 		pwrap_writel(wrp, 0, PWRAP_CIPHER_EN);
 		break;
+	case PWRAP_MT6789:
 	case PWRAP_MT6873:
 	case PWRAP_MT8183:
 	case PWRAP_MT8195:
@@ -2327,6 +2342,19 @@ static const struct pmic_wrapper_type pwrap_mt6779 = {
 	.init_soc_specific = NULL,
 };
 
+static const struct pmic_wrapper_type pwrap_mt6789 = {
+	.regs = mt6789_regs,
+	.type = PWRAP_MT6789,
+	.arb_en_all = 0x777f,
+	.int_en_all = 0x180000,
+	.int1_en_all = 0,
+	.spi_w = PWRAP_MAN_CMD_SPI_WRITE,
+	.wdt_src = PWRAP_WDT_SRC_MASK_ALL,
+	.caps = PWRAP_CAP_ARB,
+	.init_reg_clock = pwrap_common_init_reg_clock,
+	.init_soc_specific = NULL,
+};
+
 static const struct pmic_wrapper_type pwrap_mt6795 = {
 	.regs = mt6795_regs,
 	.type = PWRAP_MT6795,
@@ -2474,6 +2502,7 @@ static const struct of_device_id of_pwrap_match_tbl[] = {
 	{ .compatible = "mediatek,mt6572-pwrap", .data = &pwrap_mt6572 },
 	{ .compatible = "mediatek,mt6765-pwrap", .data = &pwrap_mt6765 },
 	{ .compatible = "mediatek,mt6779-pwrap", .data = &pwrap_mt6779 },
+	{ .compatible = "mediatek,mt6789-pwrap", .data = &pwrap_mt6789 },
 	{ .compatible = "mediatek,mt6795-pwrap", .data = &pwrap_mt6795 },
 	{ .compatible = "mediatek,mt6797-pwrap", .data = &pwrap_mt6797 },
 	{ .compatible = "mediatek,mt6873-pwrap", .data = &pwrap_mt6873 },
-- 
2.54.0 (Apple Git-157)



