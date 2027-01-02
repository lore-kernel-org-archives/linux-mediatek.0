Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED5E606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 00:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sIP3aQh1;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBqu66Sc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cBw22hgw8lTI0nxODXHcZx8rctgkVR0i4ieQe4kzq1o=; b=sIP3aQh1K4yMUXMDVpkLO6lM6P
	HiSLs2KBJJZ1/dOwdSxu0PNBGwAsmQXF9Tf9j3xpZd+ZNadK4GUVdvXw4l3U2ECYjEqxzipXqt0XM
	5Hw4C2d4Q2t+gUBsVv6AlXGQE9bIWRtsvdImDDER2xaPPMVnC7AZagBt7Aqx7iZJd4WQXnjIaFVPq
	E/adw8HS2GZsjx0LOV0Yl+q5C8trbZy8NScsccQgaq5RD2SbVKwNfa4Oo+3VhwYG4pPqHDz8Q0e+/
	af5WTghnBtUKumUiX1mE7WdtgjmQ3cZo3RlvJqjxqWhsVSySnnR4GQhB7a7Ey4g2+Ln2IX1MC2yg+
	iV8m4Tiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjn3s-000000020yN-3VyQ;
	Sat, 02 Jan 2027 00:33:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjn3r-000000020y8-08AB;
	Sat, 02 Jan 2027 00:33:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F309D600D8;
	Sat,  2 Jan 2027 00:33:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798850009;
	b=0pgABpACZICKzKuui32+U05apddlPuDfdKYuRjVNoRSrg65zjGrFkgPQLu2y6cV2o1fg
	 P9BkMSWbhM9kb7zHv0GoYz3OckocoHOzFuoPg5gvH+i66EvAQIgBdXDeTY+rJKNuVIQY9
	 iIGLQA2W7s8LQA/8mdHqLA4hPlfU09/HyVxSJNABTt/VKUm4BrRQTaDOviIM9JKee9zTp
	 heBvx0uAuL77ZyCgBq8LYmE8drln6jDeNeI7ZTthEScVkJr/PtCBnIGlcozJPdczROwQ3
	 bJRYGU+sYZnwcIW4LBGuXeWqG6/+gp7GygSzV2ncGx8EnpNiHVaf+VF3BIvRmZc3Hfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798850009;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cBw22hgw8lTI0nxODXHcZx8rctgkVR0i4ieQe4kzq1o=;
	b=BqbLx++p5zBnbJKY94+Jw8P5rA8ie/abc3152M4XiF4GOivmfQVjTEyEwa+UT0hx3KRJ
	 KX99c7nPKkiMD5tFZVrzDtxtdbtnf2K/Z6MppQJVT2dAyczo147q1hjvsYBvn2+C9+iTb
	 uOJQwvGEv/EAeuzN2bSzM08a3WU7Wo4RpUHPNMzK1OP85tTyf3jtG271CbpwAiKG6Qvs7
	 /IyHbUQXvFUZ3ax0dkHTyuJio19MTK4kFNG/ihuajn238fakhGrvUh5oGctqgnc2uvI1L
	 8fINLno7ZNqXD8D+5iK5wD6o9YQytUBU0PxSiLZhWEKcyHMcz/w2YIWmWg8rwRhawgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1FAD1F000D0;
	Sat,  2 Jan 2027 00:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798850009;
	bh=cBw22hgw8lTI0nxODXHcZx8rctgkVR0i4ieQe4kzq1o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FBqu66ScKQlP6pM5yJuw3JDXCEUyBaRUtlvpBrcenQnshZWcR+c+cG75yNyyCdbp4
	 RIa1M5kUA3auvrpXkdocjahZzIhW876Rwii98RSHfu/ZqjrVSrQ/9myFAz+gYocx3c
	 9tBkaEXxdrFHwbiop0XMGOC+H6CyGNcVs5MJj22064yAHYEVACJwg6EHvYj6dF+3Fv
	 dGYp4YYBh1ZWgKyDhkYOAOd78Na0KwbrTp9nXsJu9Fu8NQqY9+Pe+SFh3F62kqYe6K
	 u5yGqBjH1emANTbFlO5nEiEYpXNUYqokS8uQE+SqcGvj61TwZjRA6PYi2dl4bjTGOL
	 7m0ZURHBTEK5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4493A593A4;
	Sat,  2 Jan 2027 00:33:28 +0000 (UTC)
From: Alex Novak via B4 Relay <devnull+alx.linux.dev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 01:33:28 +0100
Subject: [PATCH] memory: mtk-smi: configure MT8173 common/larb QoS and MMU1
 bus routing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-mt8173-smi-qos-v1-1-44ac95409a7f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDI3MDQwMj3dwSC0NzY93i3Ezdwvxi3TRLU3OTFPPEVEsTYyWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgBYcn/0cgAAAA==
X-Change-ID: 20270102-mt8173-smi-qos-f9574d7ae943
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Alex Novak <alx.linux.dev@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798850007; l=9364;
 i=alx.linux.dev@gmail.com; s=20261226; h=from:subject:message-id;
 bh=8kEH3H3vSIg5dr2TSzZgZPY64vUxs0OpNhUg+0fZcv4=;
 b=x5s+VNJKXCYjbUwa7bVGVvgGyrTrbEr88ftJ0j3nqrEUoqMPzLJ5Ke8u1V+RxE47Fm9mBxN//
 LloB4BH9sRiByjtpITnKv3AnUbOtpeSVXla+hW7Uvs2TvKE6DhTa0WX
X-Developer-Key: i=alx.linux.dev@gmail.com; a=ed25519;
 pk=G7jVgBc7XKQx+3Ek60SH4eVBlzoE+8TqkQ686Par6xk=
X-Endpoint-Received: by B4 Relay for alx.linux.dev@gmail.com/20261226 with
 auth_id=2002
X-Original-From: Alex Novak <alx.linux.dev@gmail.com>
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
Reply-To: alx.linux.dev@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alex Novak <alx.linux.dev@gmail.com>

Currently mediatek,mt8173-smi-common uses mtk_smi_common_gen2, which has
bus_sel = 0 and no .init register table. On every runtime/system resume,
mtk_smi_common_resume() clears SMI_BUS_SEL (0x220) to 0 instead of
separating the two display LARBs onto MMU1 from VDEC/VENC/ISP on MMU0,
and leaves the common arbitration and FIFO thresholds (SMI_L1_ARB,
SMI_L1ARB(0..5), SMI_M4U_TH, SMI_FIFO_TH1, SMI_READ_FIFO_TH) at reset
defaults after deep suspend/resume.

Likewise, mediatek,mt8173-smi-larb only writes MT8173_SMI_LARB_MMU_EN
and leaves LARB0/1/4 QoS registers (SMI_LARB_VC_PRI_MODE,
SMI_LARB_EMI_CON, SMI_LARB_OSTDL_PORTx and SMI_LARB_OSTDL_SOFT_EN) at
reset defaults. On MT8173-family SoCs, this leaves display traffic
without dedicated MMU1 routing or bandwidth arbitration, causing
DISP_RDMA0 FIFO underflows (INT_STATUS bit 4 set, FIFO_LOG = 0) under
concurrent 1080p60 hardware video decode and scaling (mtk-mdp on LARB0
and mtk-vcodec on LARB1).

Add mtk_smi_common_mt8173 (mirroring mtk_smi_common_mt6795) with
bus_sel = F_MMU1_LARB(0) | F_MMU1_LARB(4) to route both display LARBs
to MMU1 while keeping VDEC/VENC/ISP on MMU0, and program the MT8173
common init table:
  - SMI_L1ARB(0/4) = 0x17c0 (display LARBs)
  - SMI_L1ARB(1)   = 0x161b (VDEC LARB)
  - SMI_L1ARB(2/3/5) = 0x1000 (soft-mode without hard cap for ISP/VENC)
  - SMI_L1_ARB, SMI_M4U_TH, SMI_FIFO_TH1, SMI_READ_FIFO_TH

Also add mtk_smi_larb_mt8173_qos reusing struct mtk_smi_larb_gen's
.ostd table infrastructure (mtk_smi_larb_mt8173_ostd for LARB0/1/4),
setting VC priorities (MMSYS/ISP > VENC > VDEC), disabling EMI empty
double OSTD, and enabling SMI_LARB_OSTDL_SOFT_EN only when
SMI_LARB_STAT == 0 (larb idle) to avoid bus hangs. Expand
SMI_COMMON_INIT_REGS_NR to 10; mtk_smi_common_resume() stops on the
first zero offset, so existing mt6795 and mt8195 tables remain
unaffected. Leave mt6795 on mtk_smi_larb_mt8173 and
mtk_smi_common_mt6795.

Verified on Xiaomi Mi Pad 3 (MT8176, which uses the MT8173 SMI/DISP
compatibles, 1536x2048@60 dual-DSI panel) across deep suspend/resume:
SMI common and larb registers persist, IOMMU/M4U faults remain at 0,
and DISP_RDMA0 FIFO underflows drop to 0 (FIFO_LOG stays at 275-279)
together with the companion drm/mediatek OVL/RDMA changes.

Signed-off-by: Alex Novak <alx.linux.dev@gmail.com>
---
Companion display-side patches (enabling MT8173 OVL SMI ID and RDMA
direct-link ultra thresholds) are submitted separately to drm/mediatek
since there is no build- or API-level dependency between the two.
---
 drivers/memory/mtk-smi.c | 86 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 83 insertions(+), 3 deletions(-)

diff --git a/drivers/memory/mtk-smi.c b/drivers/memory/mtk-smi.c
index 66bc2289f..84ea85252 100644
--- a/drivers/memory/mtk-smi.c
+++ b/drivers/memory/mtk-smi.c
@@ -24,6 +24,7 @@
 #define SMI_L1LEN			0x100
 
 #define SMI_L1_ARB			0x200
+#define SMI_L1ARB(x)			(0x204 + ((x) << 2))
 #define SMI_BUS_SEL			0x220
 #define SMI_BUS_LARB_SHIFT(larbid)	((larbid) << 1)
 /* All are MMU0 defaultly. Only specialize mmu1 here. */
@@ -37,17 +38,26 @@
 #define SMI_DUMMY			0x444
 
 /* SMI LARB */
+#define SMI_LARB_STAT			0x0
 #define SMI_LARB_SLP_CON                0xc
 #define SLP_PROT_EN                     BIT(0)
 #define SLP_PROT_RDY                    BIT(16)
 
+#define SMI_LARB_VC_PRI_MODE		0x20
+#define SMI_LARB_VC_PRI_HIGH		0	/* MMSYS / ISP */
+#define SMI_LARB_VC_PRI_MED		1	/* VENC */
+#define SMI_LARB_VC_PRI_LOW		2	/* VDEC */
 #define SMI_LARB_CMD_THRT_CON		0x24
 #define SMI_LARB_THRT_RD_NU_LMT_MSK	GENMASK(7, 4)
 #define SMI_LARB_THRT_RD_NU_LMT		(5 << 4)
+#define SMI_LARB_EMI_CON		0x2c
+#define SMI_LARB_EMI_CON_DIS_DBL_OSTD	BIT(2)
 
 #define SMI_LARB_SW_FLAG		0x40
 #define SMI_LARB_SW_FLAG_1		0x1
 
+#define SMI_LARB_OSTDL_SOFT_EN		0x64
+
 #define SMI_LARB_OSTDL_PORT		0x200
 #define SMI_LARB_OSTDL_PORTx(id)	(SMI_LARB_OSTDL_PORT + (((id) & 0x1f) << 2))
 
@@ -85,7 +95,7 @@
 	(_id << 8 | _id << 10 | _id << 12 | _id << 14);	\
 })
 
-#define SMI_COMMON_INIT_REGS_NR		6
+#define SMI_COMMON_INIT_REGS_NR		10
 #define SMI_LARB_PORT_NR_MAX		32
 
 #define MTK_SMI_FLAG_THRT_UPDATE	BIT(0)
@@ -236,6 +246,52 @@ static int mtk_smi_larb_config_port_mt8173(struct device *dev)
 	return 0;
 }
 
+static const u8 mtk_smi_larb_mt8173_ostd[][SMI_LARB_PORT_NR_MAX] = {
+	[0] = { [0] = 0x18, [5] = 0x4, [7] = 0x5 },
+	[1] = { [0] = 0x1f, [1] = 0x6, [2] = 0x1, [3] = 0x1, [4] = 0x1,
+		[5] = 0x2, [6] = 0x1, [7] = 0x1, [8] = 0x1 },
+	[4] = { [0] = 0x8, [4] = 0x4, [5] = 0x3 },
+	[5] = {},
+};
+
+static int mtk_smi_larb_config_port_mt8173_qos(struct device *dev)
+{
+	struct mtk_smi_larb *larb = dev_get_drvdata(dev);
+	static const u8 vc_pri[ARRAY_SIZE(mtk_smi_larb_mt8173_ostd)] = {
+		SMI_LARB_VC_PRI_HIGH,	/* LARB0: MMSYS */
+		SMI_LARB_VC_PRI_LOW,	/* LARB1: VDEC */
+		SMI_LARB_VC_PRI_HIGH,	/* LARB2: ISP */
+		SMI_LARB_VC_PRI_MED,	/* LARB3: VENC */
+		SMI_LARB_VC_PRI_HIGH,	/* LARB4: MMSYS */
+		SMI_LARB_VC_PRI_MED,	/* LARB5: VENC */
+	};
+	int i;
+
+	writel(*larb->mmu, larb->base + MT8173_SMI_LARB_MMU_EN);
+
+	if (larb->larbid < 0 || larb->larbid >= ARRAY_SIZE(vc_pri))
+		return 0;
+
+	/* Set VC priority: MMSYS = ISP > VENC > VDEC */
+	writel_relaxed(vc_pri[larb->larbid], larb->base + SMI_LARB_VC_PRI_MODE);
+	/* Turn off EMI empty double OSTD */
+	writel_relaxed(readl_relaxed(larb->base + SMI_LARB_EMI_CON) |
+		       SMI_LARB_EMI_CON_DIS_DBL_OSTD,
+		       larb->base + SMI_LARB_EMI_CON);
+
+	for (i = 0; i < SMI_LARB_PORT_NR_MAX; i++) {
+		u8 ostd = larb->larb_gen->ostd[larb->larbid][i];
+
+		if (ostd)
+			writel_relaxed(ostd, larb->base + SMI_LARB_OSTDL_PORTx(i));
+	}
+	/* Only enable software OSTDL when the larb is idle to avoid bus hangs */
+	if (!readl_relaxed(larb->base + SMI_LARB_STAT))
+		writel_relaxed(GENMASK(31, 0), larb->base + SMI_LARB_OSTDL_SOFT_EN);
+
+	return 0;
+}
+
 static int mtk_smi_larb_config_port_gen2_general(struct device *dev)
 {
 	struct mtk_smi_larb *larb = dev_get_drvdata(dev);
@@ -538,6 +594,11 @@ static const struct mtk_smi_larb_gen mtk_smi_larb_mt8173 = {
 	.config_port = mtk_smi_larb_config_port_mt8173,
 };
 
+static const struct mtk_smi_larb_gen mtk_smi_larb_mt8173_qos = {
+	.config_port = mtk_smi_larb_config_port_mt8173_qos,
+	.ostd        = mtk_smi_larb_mt8173_ostd,
+};
+
 static const struct mtk_smi_larb_gen mtk_smi_larb_mt8183 = {
 	.config_port                = mtk_smi_larb_config_port_gen2_general,
 	.larb_direct_to_common_mask = BIT(2) | BIT(3) | BIT(7),
@@ -583,7 +644,7 @@ static const struct of_device_id mtk_smi_larb_of_ids[] = {
 	{.compatible = "mediatek,mt6795-smi-larb", .data = &mtk_smi_larb_mt8173},
 	{.compatible = "mediatek,mt6893-smi-larb", .data = &mtk_smi_larb_mt6893},
 	{.compatible = "mediatek,mt8167-smi-larb", .data = &mtk_smi_larb_mt8167},
-	{.compatible = "mediatek,mt8173-smi-larb", .data = &mtk_smi_larb_mt8173},
+	{.compatible = "mediatek,mt8173-smi-larb", .data = &mtk_smi_larb_mt8173_qos},
 	{.compatible = "mediatek,mt8183-smi-larb", .data = &mtk_smi_larb_mt8183},
 	{.compatible = "mediatek,mt8186-smi-larb", .data = &mtk_smi_larb_mt8186},
 	{.compatible = "mediatek,mt8188-smi-larb", .data = &mtk_smi_larb_mt8188},
@@ -778,6 +839,19 @@ static const struct mtk_smi_reg_pair mtk_smi_common_mt6795_init[SMI_COMMON_INIT_
 	{SMI_READ_FIFO_TH, 0x191f},
 };
 
+static const struct mtk_smi_reg_pair mtk_smi_common_mt8173_init[SMI_COMMON_INIT_REGS_NR] = {
+	{SMI_L1ARB(0), 0x17c0},
+	{SMI_L1ARB(1), 0x161b},
+	{SMI_L1ARB(2), 0x1000},
+	{SMI_L1ARB(3), 0x1000},
+	{SMI_L1ARB(4), 0x17c0},
+	{SMI_L1ARB(5), 0x1000},
+	{SMI_L1_ARB, 0x1b},
+	{SMI_M4U_TH, 0xce810c85},
+	{SMI_FIFO_TH1, 0x043214c8},
+	{SMI_READ_FIFO_TH, 0x191f},
+};
+
 static const struct mtk_smi_reg_pair mtk_smi_common_mt8195_init[SMI_COMMON_INIT_REGS_NR] = {
 	{SMI_L1LEN, 0xb},
 	{SMI_M4U_TH, 0xe100e10},
@@ -808,6 +882,12 @@ static const struct mtk_smi_common_plat mtk_smi_common_mt6795 = {
 	.init     = mtk_smi_common_mt6795_init,
 };
 
+static const struct mtk_smi_common_plat mtk_smi_common_mt8173 = {
+	.type	  = MTK_SMI_GEN2,
+	.bus_sel  = F_MMU1_LARB(0) | F_MMU1_LARB(4),
+	.init     = mtk_smi_common_mt8173_init,
+};
+
 static const struct mtk_smi_common_plat mtk_smi_common_mt6893 = {
 	.type     = MTK_SMI_GEN2,
 	.has_gals = true,
@@ -890,7 +970,7 @@ static const struct of_device_id mtk_smi_common_of_ids[] = {
 	{.compatible = "mediatek,mt6795-smi-common", .data = &mtk_smi_common_mt6795},
 	{.compatible = "mediatek,mt6893-smi-common", .data = &mtk_smi_common_mt6893},
 	{.compatible = "mediatek,mt8167-smi-common", .data = &mtk_smi_common_gen2},
-	{.compatible = "mediatek,mt8173-smi-common", .data = &mtk_smi_common_gen2},
+	{.compatible = "mediatek,mt8173-smi-common", .data = &mtk_smi_common_mt8173},
 	{.compatible = "mediatek,mt8183-smi-common", .data = &mtk_smi_common_mt8183},
 	{.compatible = "mediatek,mt8186-smi-common", .data = &mtk_smi_common_mt8186},
 	{.compatible = "mediatek,mt8188-smi-common-vdo", .data = &mtk_smi_common_mt8188_vdo},

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20270102-mt8173-smi-qos-f9574d7ae943

Best regards,
--  
Alex Novak <alx.linux.dev@gmail.com>



