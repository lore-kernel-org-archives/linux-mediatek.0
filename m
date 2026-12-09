Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65100606A339
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 23:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uF4cRCVv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBQ0RPtT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B1AoIy+pOPyPfjQ7uqoo2DQxvosLcM7f2RZIyP5OiRo=; b=uF4cRCVvVYyWPFceiZ+K2DCdFh
	cF55Ijp7VjWBRCgiI3IKWBWKnHvLspWBraUki063q8qlCRJYu4MGOf2MFDDPIA2lmz3obBoUNiP1V
	47t6bUMzNhS76TF5gRYx8UGaFnOmPPvn5VOiLcsKCqsKh/fiZVEumLJQ1Kgwok/cICJ9UMiDY9Y+p
	xnrxceNCFh2xWTD1lUQpJGNLl6Eq3YbgSbywDHUroO0Dq8NgaXFbN5VOcPcZvktgCMUbfxWn0+/Kr
	JC2kIOrS26AU9ZkJRbusES6NLn2cUrt1sy+p1MbXkKaPtqkWUMOD/5hnI9WfmD+SI8rYFVUpB+F1d
	E278V8tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQh0-0000000DQAV-0Qwg;
	Wed, 09 Dec 2026 23:03:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQgy-0000000DQ7j-0MWw;
	Wed, 09 Dec 2026 23:03:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81DCE61F21;
	Wed,  9 Dec 2026 23:03:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796857399;
	b=YyqHzr9FGAqTPjEKZYb6RNAuVPWiTpiYznG4be8FMt5DS/pwi6LMbW5Wp8v4ZMZ2Cse4
	 WXsaY0LzXsGrpY11FQNdKMwhzjqbr/e2HH36OSvy3D2FnFBlty1chvXVwpP/v/EpSYb60
	 KwuxCe4oD8F0FcaTjv7bebkBE9YrKqO42LYaYbHnSFI7+Ntt2mBuvvKY5GXsxIqUJ0g8u
	 vVrWIuY2gdZQvBxEaQ67y754uoEStzIhDKr5dNeXzdFEAmZlKdMr9CKwNAgEqKySk2owk
	 3JfiIEUzZbVtirzEpoqO26pQBqKv64hGf1feChWkke851mbXnKNK9VGM1BxdUIGCyDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796857399;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1AoIy+pOPyPfjQ7uqoo2DQxvosLcM7f2RZIyP5OiRo=;
	b=Wt2CiyJGqAqpKt7uoKP4MjyO/ersI4IWfz+bhnqJn9DE9RoU4CE4a9xuuf9Z4ZldCGaK
	 nljI0KtiaMv4HU4ijHBTUVMVFyF8x+hq3UWLfAQvqqb5cMSj71FCC3FULbuDBxTxSotZU
	 UqIkXKJ3o8k4yNcQ8T16YmqHov+zrDjyzTunFums+kXtIjrGwt778lfeUTo4LyjnrfU4c
	 xtMLuWAtPzDm5pEL3zVzR32JQ81lxMigbNCOhqPzk4oQerm7Op66KpeMUrQlaAV/gPzjY
	 ddAodxOFW0IahwUSMGjeRX38CDzxMvswQNSHYiMbcZrsj8WiYnIsL0wwk4y0jdZltig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D02191F00A06;
	Wed,  9 Dec 2026 23:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857399;
	bh=B1AoIy+pOPyPfjQ7uqoo2DQxvosLcM7f2RZIyP5OiRo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oBQ0RPtTUpVNeumzDSgfIjIUTC1X8wv2gYRBtF1jSpmqNMahsh/6aCpiGCabFZqDc
	 9si26lNddDxTKzU6fQe+vV5d/cXps/7BrMpzQiiGW3w7P8n4dWDsVpQiPUtUov0ATz
	 oTHmraJoOjV/f2oxk3TN8Q1Z6JU7N6ZfYYDaI/BUC2L3+O5k8JqdArZa1eMgC15YrC
	 o51Odbi5aFkRXMWFsTGPLhaMNaQqeeEvhgVNy9XUTwKEmwvUPYkojnCdpydwP9gBgv
	 ozmcMDXfrbfPTGpca+KLVUJQd34zHKs3nrP9cAwxpJwgCIC4d74y3FuaoErVZb4y4S
	 qrg6ujMbid0sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6091751C46;
	Wed,  9 Dec 2026 23:03:18 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Thu, 10 Dec 2026 01:03:16 +0200
Subject: [PATCH 2/2] iommu/mediatek: add mt6797 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-6797-iommu-v1-2-773147f5c53d@protonmail.com>
References: <20261210-6797-iommu-v1-0-773147f5c53d@protonmail.com>
In-Reply-To: <20261210-6797-iommu-v1-0-773147f5c53d@protonmail.com>
To: Yong Wu <yong.wu@mediatek.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796857396; l=1903;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=/T4tccJackR7k84YO6XJ738sVunIwbi17Q82ZC+USVY=;
 b=ZUHVIJQa1EeFAZDoQltL+Mr93IiwEnu7LpQfhzHtQzdQJbwiSX3GyN8pS2WRQFdLBfDjwDWr4
 Z6cAwBR6RWlAKElcf8QDCIifY/IliFKeXvOsiiNyZ6m61iJl0eU+7I2
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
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
Reply-To: rva333@protonmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

Add platform data and compatible string for the mt6797 M4U.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/iommu/mtk_iommu.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iommu/mtk_iommu.c b/drivers/iommu/mtk_iommu.c
index e3d471701c2f..d1b0fe803ce1 100644
--- a/drivers/iommu/mtk_iommu.c
+++ b/drivers/iommu/mtk_iommu.c
@@ -169,6 +169,7 @@ enum mtk_iommu_plat {
 	M4U_MT2712,
 	M4U_MT6779,
 	M4U_MT6795,
+	M4U_MT6797,
 	M4U_MT8167,
 	M4U_MT8173,
 	M4U_MT8183,
@@ -1602,6 +1603,18 @@ static const struct mtk_iommu_plat_data mt6795_data = {
 	.larbid_remap = {{0}, {1}, {2}, {3}, {4}}, /* Linear mapping. */
 };
 
+static const struct mtk_iommu_plat_data mt6797_data = {
+	.m4u_plat     = M4U_MT6797,
+	.flags        = HAS_4GB_MODE | RESET_AXI | WR_THROT_EN |
+			HAS_LEGACY_IVRP_PADDR | MTK_IOMMU_TYPE_MM,
+	.inv_sel_reg  = REG_MMU_INV_SEL_GEN1,
+	.banks_num    = 1,
+	.banks_enable = {true},
+	.iova_region  = single_domain,
+	.iova_region_nr = ARRAY_SIZE(single_domain),
+	.larbid_remap = {{0}, {1}, {2}, {3}, {4}, {5}, {6}}, /* Linear mapping. */
+};
+
 static const unsigned int mt8192_larb_region_msk[MT8192_MULTI_REGION_NR_MAX][MTK_LARB_NR_MAX] = {
 	[0] = {~0, ~0},				/* Region0: larb0/1 */
 	[1] = {0, 0, 0, 0, ~0, ~0, 0, ~0},	/* Region1: larb4/5/7 */
@@ -1903,6 +1916,7 @@ static const struct of_device_id mtk_iommu_of_ids[] = {
 	{ .compatible = "mediatek,mt2712-m4u", .data = &mt2712_data},
 	{ .compatible = "mediatek,mt6779-m4u", .data = &mt6779_data},
 	{ .compatible = "mediatek,mt6795-m4u", .data = &mt6795_data},
+	{ .compatible = "mediatek,mt6797-m4u", .data = &mt6797_data},
 	{ .compatible = "mediatek,mt6893-iommu-mm", .data = &mt6893_data},
 	{ .compatible = "mediatek,mt8167-m4u", .data = &mt8167_data},
 	{ .compatible = "mediatek,mt8173-m4u", .data = &mt8173_data},

-- 
2.56.1



