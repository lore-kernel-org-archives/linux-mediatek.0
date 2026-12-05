Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D268606A334
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 02:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xgvPWQju;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqnyTAD+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rWHsGy9As0tUmLsRguIjm01tdieQboim7wr43mFp/NU=; b=xgvPWQjuUbXk3jSUCdJ1EnNjzP
	n1TncXAc9AWat1GfJsYP35qdnlAlbvrMIA5cLSYYtozXQi0TEGHLNZc14SPUykBEamH1c7XeeR9hF
	yrK5LBNiLkgXL68nWTfutiohv4RpPNKhmcQboRJkVmxrftDcMGI1J2i1vXy//AddPjp6Du+jfpeio
	vU96YPaUeyuaj1bKD5JAO3UdY87oemSR3mh6Pc3iH+CxHnzU0YVugubGyDJgGu9hwp4bDU62GSC1f
	L4NHB0a9tJocPsJQJ/67WUSWIdXKCgKbQNJTM2Bz1kMi2cyVevCtv5Yc0PPCrWqrPygt5sVAEucFt
	b+DCn0fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfvs-00000001vZI-2r3l;
	Sat, 05 Dec 2026 02:55:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfvq-00000001vWc-07gF;
	Sat, 05 Dec 2026 02:55:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2674F60E12;
	Sat,  5 Dec 2026 02:55:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796439325;
	b=Bv6+6Af41LYtIrbsHX/ELEYspDPIKhYrsYa4+c6UfMnygkS76VkAI/Kci36V+RsTyQqb
	 rEjc6+MQjXW+36NWKlq/3BnC1Yp63eV0iFUeL+22yPraKTMdDEI6oKbpsn1Rt//9Sv7A4
	 mWNh8YZnqgPIVSpnec6L2WJr1EvvHIC0Lm3H/1Ppye9CrxUabO2CGsqOvFGlz+8BdOm5S
	 OUik2lzO+oZNCpZfJuL2BTKmKVIbM3fIYFChcaJjrOkDCFUjeHZIG4nh8WPy931jpkDgu
	 QbX91p0NDKiq2zV6Z3E9ZbGh5ZoJQBYOTYHp+ltHTsbQt6d9lNWziZbn//hfDHmB/3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796439325;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rWHsGy9As0tUmLsRguIjm01tdieQboim7wr43mFp/NU=;
	b=FzITKI04kXiUCES0pvdEGiUddWTSpkHe9dJFwL1RvoBLvqFAOvZ3Kp3kAW4o4KjQd0KR
	 XFMkLlyaXNoMjBRwIk0d7IcJstmZq0P3EDCI4ei2NXi3qcV/BjoderP2IrJgzgDtBaHfG
	 febnabuVI/4bXv90dlAiiiG+T0BBnQoyHZw2x4EIgkxwSniXOR1pG03fbc01IQWvPsKxf
	 QLsf/n6MgA6j4c/BvvVHsDUMrLONFZAJcJm4g4NYU+dqkuvk/4c1NnBnNcxD84ltcNeTg
	 QMvjaCdlrYhrC4XbO90ZhikqF539q78dp/94ffnWxlWJGCpblxZs1pstUbTDClDsfSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01A2C1F00A07;
	Sat,  5 Dec 2026 02:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439324;
	bh=rWHsGy9As0tUmLsRguIjm01tdieQboim7wr43mFp/NU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=mqnyTAD+XjAh8ss8PnHyHOAOQcPXQbVkipI9bp2hnPdXyn0I9ZYp7+K1/7PstdWtt
	 eURYTfWpC1j1u6QO0YXX3CFuld3PcsQvkDQlLomfzqHgoJteCd1mlaBzn10XgsVArq
	 EYoMZoOTBKuf5pohoYVir1eRbtRqM1GSaGjUZtaBy05n0l0VOlX5Y1j1y+oBGBZWqb
	 6OhaDozzY+gLlv5tcObjfhGOpnYw/ln+h0Sf4bht/AMEYWgbU6CijvQu9VAlIWP+kN
	 5sU+XMnCXi9FzIk4cGSXAJlX1vRSl0TDH7W/tZAKdWSh5FvPLVcaqKBDZp9Cjx7gd/
	 fFzNDHRoTq5bQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 867F15015D;
	Sat,  5 Dec 2026 02:55:23 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] soc: mediatek: mtk-pmic-pwrap: Add MT6789 support
Date: Sat, 05 Dec 2026 02:55:25 +0000
Message-Id: <20261205025522.1434-4-iasnezhkov@gmail.com>
In-Reply-To: <20261205025522.1434-1-iasnezhkov@gmail.com>
References: <20261205025522.1434-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796439322; l=3224;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=S01xo/U+apYUqPUkVyWviy5/p0nPf55n0WWey+i57qM=;
 b=lBiR/IuJ0/iOUdr0bAKVqq5SRN7kipHx5OPf3VxOP2yluxt5/bIniiP8bO7G6klcAs46i2ieR
 P2zBzcHVEr4ChRqrwOO00vn2foMQDlxdVfPH1a84+QInaI3pz79wDwx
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
Changes since v6:
- None.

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



