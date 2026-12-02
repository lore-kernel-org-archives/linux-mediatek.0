Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F33606A690
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 18:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AjiNcbH+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdVxk+IC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZoH6FmiOKs7fEAl3rGiNASO3NT0tgdxjR6YQYtCbb8g=; b=AjiNcbH+KeTtXAsQW2BRE7krfC
	BPGRIltwumcqVj924iKK187xJdDCUFMzpr0vII/ufEyMr/HcggGHJM2Ye4ti8zokhEeB4smxil+68
	/9Nzkx92ly5EPm90ZQf25LhGTHXao3TT8PTskIwQbFLfwmTb3VQZEq+4kfhHJ6+541Bin9JimtB6q
	DFHLZ6/oOvgqaFieh54RugDrNk7Ll9C8juw95CGMHmAOfNkc/Je290Ux6u4Eaxy6Xoi/u0f1eWEOo
	oAcob/vcbHgYS++loCDsb1hzF/e3YGnFHyzVI4kvYmS/B5Vibtjxz6mWjk7bAv8LV0YR26vp0AfqN
	gMdUz/Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqc-0000000CVNG-0s8m;
	Wed, 02 Dec 2026 18:14:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqZ-0000000CVJT-0Ui1;
	Wed, 02 Dec 2026 18:14:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D94E745275;
	Wed,  2 Dec 2026 18:14:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796235266;
	b=AFjWNhLglb282uIOyInmtlxEgF2ISSfdkrAlQuVTYFwLzmUdzQl8QxoRh+OTFlc/hWLN
	 TC/fZzd/OYGEmmLEdK9Ytbbq/7SWanb7mFfb5MxbmOihXfHQSdjaGjAlApC1tk87uiYiM
	 y9qWe9yEc9WBbU/zfq8c027DaWjOEW84WXP3NecbkXE6dqZcXH4LDPvsT+TJ9pvMDSWJi
	 fP6TuOE3cBw87pHmWSBROzOeZyCVbVRewDplSLKxWI8B61/wp0bDEfb4bHc7lQO4EkAEL
	 DSmmvDUp3wBtlqDddHS0rqqJS/ObQ5E4B8xK3ohZTkfOiz2szT2DDhIVTdKid7NtyNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796235266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZoH6FmiOKs7fEAl3rGiNASO3NT0tgdxjR6YQYtCbb8g=;
	b=RG0imNoeWCftnTDXf/oOgp5tYQ0811k0lpQTvx3vxirCQG+s5ti0Oilrvtp129EWcWSW
	 gDia/lHXR75pxDHu8Bkr9Tu8YAcZjwcE2kyUkwnsbmCzywqkL+Rn9JLPYkUrmWQFE6oQ7
	 K6RwbGi5vhZzYmJekmMCoqY1TCAbK5JX41xqSCONAXnuWesEPGl5fVMz7NCOdnzwvuucN
	 bC2X2RlX7vFJg9RoTKUP1f42wtNI4CDZ8yeYt/FzEfjmu33PKAtoKbpcfXPOjk+8yLL+N
	 Nkyh04qQ/qevVhkx3HKGJLl9fRWG2DkcdKw4dOp3PbSdnKLeXj+rVAHnF19UajZNjMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECE581F0089F;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235266;
	bh=ZoH6FmiOKs7fEAl3rGiNASO3NT0tgdxjR6YQYtCbb8g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hdVxk+ICs3XC90ET768EHbTSBgA/DbxeKpcjVSsdtQvGNrFxrWKDUeqkOxj5n56km
	 kyzZ5Jf490cHnoLyPxg/E96DU3/MGz7qvX9BqSpQPK2xdKa0A01hBQ1ZqL300Fiyxy
	 jcOM3BGri/78KjtP4u8ZNEVm+Z4hjE89p2PO3F/wQ7XblHn/h06Rwzz+G3NnRIOQZP
	 uU/i2p9oKhx2Q4sO5bK9v4MUGhhtI2nVA9R5rjSs/0I5lIypGwmEeTmvhLEzctqGA2
	 K4YGpJgy4/h46zSnckxfc5BGyHzdzCpTVLXSW88BK4UJ+gXRDKtDcBu9gSTH949Epu
	 oj2509Xuu1/WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75DAE4F5D8;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 02 Dec 2026 20:11:48 +0200
Subject: [PATCH 3/3] memory: mtk-smi: add mt6797 SMI common support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-6797-smi-v1-3-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796235251; l=2102;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=trGCl7G2PHpIcrm7sI4sXEY4xQPXAH5QeCnwNSBjh2k=;
 b=rI0NgqDRNLS+hpQDnqBV9gqSQ3x6I583PNJ9VJTw7B+ak95aIAXSsxtZWAjpBbCxvusNs0fyK
 h51nHJLukS/AlmxgnxngAcJYQCsLxrSver1EfyRXy5e0ZoPEi2uwYk7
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

Add platform data and initialization settings for the mt6797 SMI common.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/memory/mtk-smi.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/memory/mtk-smi.c b/drivers/memory/mtk-smi.c
index fac6d8c64876..d748c59254fb 100644
--- a/drivers/memory/mtk-smi.c
+++ b/drivers/memory/mtk-smi.c
@@ -915,6 +915,14 @@ static const struct mtk_smi_reg_pair mtk_smi_common_mt6795_init[SMI_COMMON_INIT_
 	{SMI_READ_FIFO_TH, 0x191f},
 };
 
+static const struct mtk_smi_reg_pair mtk_smi_common_mt6797_init[SMI_COMMON_INIT_REGS_NR] = {
+	{SMI_L1LEN, 0xb},
+	{SMI_READ_FIFO_TH, 0x747f},
+	{SMI_M4U_TH, 0xf7e19085},
+	{SMI_FIFO_TH1, 0x43214e8},
+	{SMI_DCM, 0x403},
+};
+
 static const struct mtk_smi_reg_pair mtk_smi_common_mt8195_init[SMI_COMMON_INIT_REGS_NR] = {
 	{SMI_L1LEN, 0xb},
 	{SMI_M4U_TH, 0xe100e10},
@@ -945,6 +953,13 @@ static const struct mtk_smi_common_plat mtk_smi_common_mt6795 = {
 	.init     = mtk_smi_common_mt6795_init,
 };
 
+static const struct mtk_smi_common_plat mtk_smi_common_mt6797 = {
+	.type     = MTK_SMI_GEN2,
+	.bus_sel  = F_MMU1_LARB(1) | F_MMU1_LARB(2) | F_MMU1_LARB(3) |
+		    F_MMU1_LARB(4) | F_MMU1_LARB(5) | F_MMU1_LARB(6),
+	.init     = mtk_smi_common_mt6797_init,
+};
+
 static const struct mtk_smi_common_plat mtk_smi_common_mt6893 = {
 	.type     = MTK_SMI_GEN2,
 	.has_gals = true,
@@ -1030,6 +1045,7 @@ static const struct of_device_id mtk_smi_common_of_ids[] = {
 	{.compatible = "mediatek,mt2712-smi-common", .data = &mtk_smi_common_gen2},
 	{.compatible = "mediatek,mt6779-smi-common", .data = &mtk_smi_common_mt6779},
 	{.compatible = "mediatek,mt6795-smi-common", .data = &mtk_smi_common_mt6795},
+	{.compatible = "mediatek,mt6797-smi-common", .data = &mtk_smi_common_mt6797},
 	{.compatible = "mediatek,mt6893-smi-common", .data = &mtk_smi_common_mt6893},
 	{.compatible = "mediatek,mt8167-smi-common", .data = &mtk_smi_common_gen2},
 	{.compatible = "mediatek,mt8173-smi-common", .data = &mtk_smi_common_gen2},

-- 
2.56.1



