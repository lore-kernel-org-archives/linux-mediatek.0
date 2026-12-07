Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EDD606A334
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L77K12aI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BwO6Cwok;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPzLeK0p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=stTxWrpq7w7htsOWzAvKkc9/SJRdWQNh7BpyigBLMe8=; b=L77K12aIFqWA4Z
	U/AbUpdPxY7/jKx+oFRzGkM1TCyzJvT/bb+NorP5LxaxQGj0Pw5zT+1q9WxD5cQbVg07ZvTKQ/g12
	jLa8rpvdT0bjAIPGZE+X5gL2IlkE4Y4Eqy9Ha86c2chUgrjhXD5YEqkWEiRZn6t/dtrNztU7PzfAN
	WfVEEQY6kQFf9A+GxXN37KBXTShSfXalNXsa3T/ceSwYxozXSdRMreqowYShOvjq2H60pa9gWBCXN
	GN0k6Sir0rgxaucUmr7sJC/JucEd3Y8+uhTNK0gmF03cOOS7BCjIaIEYHh0UL5VmPrRzL7U6TYHWi
	ahgdTaAcF9qtO0txTNdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1i-00000006a5i-0TqE;
	Mon, 07 Dec 2026 16:57:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1S-00000006ZnT-40fB
	for linux-mediatek@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:57:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=stTxWrpq7w7htsOWzAvKkc9/SJRdWQNh7BpyigBLMe8=; b=BwO6CwokrTVtfvRKatMi+uv84n
	tvtG/mZ+aEf63DQAGQVJ3LpVaJJwhfglib1RF0/o09J4FCY3vBmbge6iNlQWlv/1b0pU+J4lg43tW
	22K1fqNKSRXQg/Hkv7I6I9n+4Erw4vQ0JB6XaGHQLB392cKFgcykOazIg1PCn4KMKGQOhYzNfMnOQ
	okqhuzFwicPviC5Z+AcJZejuwFetiEX9zebu8LcxMIsDJmMu4z7R9wM9NT9EiOgeV8YH0Qx1+tmlO
	XxQLGWa0vLQ4vNZLNPqPTtevP6PQKAKFyb01dCy8Tac9kx/SZVb0W/Axd4I6CGQE9dFY2uJxI0EI1
	uIfae5jA==;
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1O-0000000Gdj9-2XWQ
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:05 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo29050f8f.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662620; x=1797267420; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stTxWrpq7w7htsOWzAvKkc9/SJRdWQNh7BpyigBLMe8=;
        b=sPzLeK0pI2/REjZ6e2XfT/kRZNhhazgpV80Rfma40lpXmAjupXWrmVh+RCfUXtWn4j
         apC2ENfFczHY6mjhogjGdWEATzftwJYqmsP+azafyV4BAzBJOCcZ0AKhYcMxzjqepv1L
         KWFEgtXheW+eMXW4TpOUz4/iA7uznb6FUeVzyMkwFM2sSXTxHkZHxRiTI1iEBAmBLmGI
         Tz2jhoku0DvZHCYJvdOcYmTY9RG2PO41yYMl4VeswhoZZ53lbTUH9fMeJvF801//CZYN
         y0CUn/Hbk8oRbqT7DZ20WN8FPkuMTysCFK7R/eEh8izcFOA6DpJY7dIpTnipPr8jrcYK
         q1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662620; x=1797267420;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=stTxWrpq7w7htsOWzAvKkc9/SJRdWQNh7BpyigBLMe8=;
        b=AhjmV58/Vx6uS2P7jBRSjBw0J7EIibj7RGP0Lw06voDGrdKPaIjbDNGSC32ipt8IwT
         bm6zr7wCabfjJ2MtVwB2NgsVVdtP1/bmbbitkHCdeQkFDSfTzh7IqO7uTnF3VXNFNSH7
         mhUvo+u6M6E8rvLMnL29ORq5qOxIgfT0GGp1nbPW0QnA0mYJgHhImlAVPFex3Cd9AlEP
         iRzVp8Cz+XoyrFqRFM+uH+E922l7fIBRm48jG6flcVkiBZ4ULkRkXO5IkxixwMR31GuY
         86KvFZfbt+ht5gzWNUhIlHNq3aGRJOv5sxf2DjEQXEE0cNNGVjmXlc/tv7J3SkBqY91Z
         wpeg==
X-Forwarded-Encrypted: i=1; AL+hErHMcDYAKqsT7mw2XZnFJFrKwQ7zzkxdQ4DOTzSmMcrE3b7NfVtuIwueBRRavBbrWjYnmvkn5HBdCe0Txz5/YQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHaCkcYI262UpIYGviPfBI9VQGkZTLB2VIDezpyePMXscohrM4V
	/DXoU8H08iqCODu6FBjfmYvnkwweS0us+5Mq7g1o6VKkQ20OMDJS0dv4
X-Gm-Gg: AZFdTZeIOLOFkBSxQ5w66Zqh+wXgVDWkpApUieGixFbwSVrrw+wpDgikuh0jkr/N1Ym
	/6NJp/k1vyNOvskWNwg8opdT86LywUhFa6qiRkN5p5wu/sCCL0BZ/fP9dGkomZKwZyNBnZHpVWg
	rLx1h67/Ex8ovZsiFGn5TdXEuNhiQ57Cbi1mPcIuhb+c/VNzldrLKd6Qu5IXY2DOwHlYvtE2cyB
	vanQtcUTMVMpQ4J5FbToeV3Ac5tdG45DTm1722Vx95ZcEkJSF/zId//1WR0QRqAqTrpXw0qXOAI
	DWiueimAOP/TQbMTcYI1qxIp07d+gi0u6bokpFMLXkjuXgdoN2NtO1UR+GJoBotmQoXwprZ7KQC
	WsFVZYjgfsCM9awWuvQIk6CnLCJrQIMzRWs1CaztX1eHOq80fgYxS5FiyAcvZIP+0sOdesRZloN
	/vl+PXfGci405BrYa4zbcGwO3uuQUqMXjy7rqHDEbhWXkTlxBcRTbrrQIKXASKK5OEAPgVzxu+P
	gdbJZdMuOsOURX3VV/iRw0rmNkx3/RuunBTcgePFtaJkYRw461R5nNE9WcAF3VMtY6rqjlMr5wW
	ZYY/lWGWROLL6ukvSfFaZ2PER4/EVDEzE4ybz/z1L1EMya7FH7rOJApSpfV2DNHWVbVJKZSI
X-Received: by 2002:adf:e004:0:10b0:4a7:5eea:fd1a with SMTP id ffacd0b85a97d-4dd7a06fb47mr132473f8f.1.1796662620358;
        Mon, 07 Dec 2026 08:57:00 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:00 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:04 +0300
Subject: [PATCH 16/19] clk: mediatek: Add MT6895 camsys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-16-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_165702_635996_AF655AF8 
X-CRM114-Status: GOOD (  19.10  )
X-Spam-Score: 1.1 (+)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the clock gates of the MT6895 camera blocks:
camsys_main, the raw and yuv blocks of the three camera pipelines, and
camsys_mraw.

The gate registers can only be accessed while the camera power domain
of the block is on. SCPSYS needs the larb, GALS and sub-block gates of
camsys_main and the larb gates of the raw, yuv and mraw blocks as
subsys clocks to switch the camera domains, as the vendor driver does:
the sub-blocks are not even clocked without them. So these controllers
can not depend on those domains and do not use runtime PM. Mark the
gates CLK_OPS_PARENT_ENABLE, as on MT8196, so that their state is not
read while the block mux is off.

The vendor driver also registers a second clock for some of the gate
bits, only to check the power domain state; leave them out.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |   7 ++
 drivers/clk/mediatek/Makefile         |   1 +
 drivers/clk/mediatek/clk-mt6895-cam.c | 192 ++++++++++++++++++++++++++++++++++
 3 files changed, 200 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 8821fe6a3e8b..86a9b5d6253d 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -383,6 +383,13 @@ config COMMON_CLK_MT6895
 	help
 	  This driver supports MediaTek MT6895 basic clocks.
 
+config COMMON_CLK_MT6895_CAMSYS
+	tristate "Clock driver for MediaTek MT6895 camsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 camsys clocks.
+
 config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 27a1834dcb4e..1acc505fe9ff 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -37,6 +37,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
+obj-$(CONFIG_COMMON_CLK_MT6895_CAMSYS) += clk-mt6895-cam.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-cam.c b/drivers/clk/mediatek/clk-mt6895-cam.c
new file mode 100644
index 000000000000..b4548b1aaa26
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-cam.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs cam_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_CAM(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &cam_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate camsys_main_clks[] = {
+	GATE_CAM(CLK_CAM_MAIN_LARB13_CON, "cam_m_larb13_con", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_MAIN_LARB14_CON, "cam_m_larb14_con", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_MAIN_CAM_CON, "cam_m_cam_con", "cam_sel", 2),
+	GATE_CAM(CLK_CAM_MAIN_CAM_SUBA_CON, "cam_m_cam_suba_con", "cam_sel", 3),
+	GATE_CAM(CLK_CAM_MAIN_CAM_SUBB_CON, "cam_m_cam_subb_con", "cam_sel", 4),
+	GATE_CAM(CLK_CAM_MAIN_CAM_SUBC_CON, "cam_m_cam_subc_con", "cam_sel", 5),
+	GATE_CAM(CLK_CAM_MAIN_CAM_MRAW_CON, "cam_m_cam_mraw_con", "cam_sel", 6),
+	GATE_CAM(CLK_CAM_MAIN_CAMTG_CON, "cam_m_camtg_con", "camtm_sel", 7),
+	GATE_CAM(CLK_CAM_MAIN_SENINF_CON, "cam_m_seninf_con", "cam_sel", 8),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVA_CON, "cam_m_gcamsva_con", "cam_sel", 9),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVB_CON, "cam_m_gcamsvb_con", "cam_sel", 10),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVC_CON, "cam_m_gcamsvc_con", "cam_sel", 11),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVD_CON, "cam_m_gcamsvd_con", "cam_sel", 12),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVE_CON, "cam_m_gcamsve_con", "cam_sel", 13),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVF_CON, "cam_m_gcamsvf_con", "cam_sel", 14),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVG_CON, "cam_m_gcamsvg_con", "cam_sel", 15),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVH_CON, "cam_m_gcamsvh_con", "cam_sel", 16),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVI_CON, "cam_m_gcamsvi_con", "cam_sel", 17),
+	GATE_CAM(CLK_CAM_MAIN_GCAMSVJ_CON, "cam_m_gcamsvj_con", "cam_sel", 18),
+	GATE_CAM(CLK_CAM_MAIN_CAMSV_TOP_CON, "cam_m_camsv_con", "cam_sel", 19),
+	GATE_CAM(CLK_CAM_MAIN_CAMSV_CQ_A_CON, "cam_m_camsv_cq_a_con",
+		 "cam_sel", 20),
+	GATE_CAM(CLK_CAM_MAIN_CAMSV_CQ_B_CON, "cam_m_camsv_cq_b_con",
+		 "cam_sel", 21),
+	GATE_CAM(CLK_CAM_MAIN_CAMSV_CQ_C_CON, "cam_m_camsv_cq_c_con",
+		 "cam_sel", 22),
+	GATE_CAM(CLK_CAM_MAIN_ADL_CON, "cam_m_adl_con", "cam_sel", 23),
+	GATE_CAM(CLK_CAM_MAIN_ASG_CON, "cam_m_asg_con", "cam_sel", 24),
+	GATE_CAM(CLK_CAM_MAIN_PDA0_CON, "cam_m_pda0_con", "cam_sel", 25),
+	GATE_CAM(CLK_CAM_MAIN_PDA1_CON, "cam_m_pda1_con", "cam_sel", 26),
+	GATE_CAM(CLK_CAM_MAIN_PDA2_CON, "cam_m_pda2_con", "cam_sel", 27),
+	GATE_CAM(CLK_CAM_MAIN_FAKE_ENG_CON, "cam_m_fake_eng_con",
+		 "cam_sel", 28),
+	GATE_CAM(CLK_CAM_MAIN_CAM2MM0_GALS_CON, "cam_m_cam2mm0_gcon",
+		 "cam_sel", 29),
+	GATE_CAM(CLK_CAM_MAIN_CAM2MM1_GALS_CON, "cam_m_cam2mm1_gcon",
+		 "cam_sel", 30),
+	GATE_CAM(CLK_CAM_MAIN_CAM2SYS_GALS_CON, "cam_m_cam2sys_gcon",
+		 "cam_sel", 31),
+};
+
+static const struct mtk_gate camsys_rawa_clks[] = {
+	GATE_CAM(CLK_CAM_RA_LARBX, "cam_ra_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_RA_CAM, "cam_ra_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_RA_CAMTG, "cam_ra_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_yuva_clks[] = {
+	GATE_CAM(CLK_CAM_YA_LARBX, "cam_ya_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_YA_CAM, "cam_ya_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_YA_CAMTG, "cam_ya_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_rawb_clks[] = {
+	GATE_CAM(CLK_CAM_RB_LARBX, "cam_rb_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_RB_CAM, "cam_rb_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_RB_CAMTG, "cam_rb_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_yuvb_clks[] = {
+	GATE_CAM(CLK_CAM_YB_LARBX, "cam_yb_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_YB_CAM, "cam_yb_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_YB_CAMTG, "cam_yb_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_rawc_clks[] = {
+	GATE_CAM(CLK_CAM_RC_LARBX, "cam_rc_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_RC_CAM, "cam_rc_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_RC_CAMTG, "cam_rc_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_yuvc_clks[] = {
+	GATE_CAM(CLK_CAM_YC_LARBX, "cam_yc_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_YC_CAM, "cam_yc_cam", "cam_sel", 1),
+	GATE_CAM(CLK_CAM_YC_CAMTG, "cam_yc_camtg", "camtm_sel", 2),
+};
+
+static const struct mtk_gate camsys_mraw_clks[] = {
+	GATE_CAM(CLK_CAM_MR_LARBX, "cam_mr_larbx", "cam_sel", 0),
+	GATE_CAM(CLK_CAM_MR_CAMTG, "cam_mr_camtg", "camtm_sel", 2),
+	GATE_CAM(CLK_CAM_MR_MRAW0, "cam_mr_mraw0", "cam_sel", 3),
+	GATE_CAM(CLK_CAM_MR_MRAW1, "cam_mr_mraw1", "cam_sel", 4),
+	GATE_CAM(CLK_CAM_MR_MRAW2, "cam_mr_mraw2", "cam_sel", 5),
+	GATE_CAM(CLK_CAM_MR_MRAW3, "cam_mr_mraw3", "cam_sel", 6),
+	GATE_CAM(CLK_CAM_MR_PDA0, "cam_mr_pda0", "cam_sel", 7),
+	GATE_CAM(CLK_CAM_MR_PDA1, "cam_mr_pda1", "cam_sel", 8),
+};
+
+/*
+ * SCPSYS needs the larb, GALS and sub-block gates of camsys_main and the
+ * larb gates of the raw, yuv and mraw blocks to switch the camera power
+ * domains, so these controllers must not depend on those domains.
+ */
+static const struct mtk_clk_desc camsys_main_desc = {
+	.clks = camsys_main_clks,
+	.num_clks = ARRAY_SIZE(camsys_main_clks),
+};
+
+static const struct mtk_clk_desc camsys_rawa_desc = {
+	.clks = camsys_rawa_clks,
+	.num_clks = ARRAY_SIZE(camsys_rawa_clks),
+};
+
+static const struct mtk_clk_desc camsys_yuva_desc = {
+	.clks = camsys_yuva_clks,
+	.num_clks = ARRAY_SIZE(camsys_yuva_clks),
+};
+
+static const struct mtk_clk_desc camsys_rawb_desc = {
+	.clks = camsys_rawb_clks,
+	.num_clks = ARRAY_SIZE(camsys_rawb_clks),
+};
+
+static const struct mtk_clk_desc camsys_yuvb_desc = {
+	.clks = camsys_yuvb_clks,
+	.num_clks = ARRAY_SIZE(camsys_yuvb_clks),
+};
+
+static const struct mtk_clk_desc camsys_rawc_desc = {
+	.clks = camsys_rawc_clks,
+	.num_clks = ARRAY_SIZE(camsys_rawc_clks),
+};
+
+static const struct mtk_clk_desc camsys_yuvc_desc = {
+	.clks = camsys_yuvc_clks,
+	.num_clks = ARRAY_SIZE(camsys_yuvc_clks),
+};
+
+static const struct mtk_clk_desc camsys_mraw_desc = {
+	.clks = camsys_mraw_clks,
+	.num_clks = ARRAY_SIZE(camsys_mraw_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_cam[] = {
+	{ .compatible = "mediatek,mt6895-camsys-main",
+	  .data = &camsys_main_desc },
+	{ .compatible = "mediatek,mt6895-camsys-rawa",
+	  .data = &camsys_rawa_desc },
+	{ .compatible = "mediatek,mt6895-camsys-yuva",
+	  .data = &camsys_yuva_desc },
+	{ .compatible = "mediatek,mt6895-camsys-rawb",
+	  .data = &camsys_rawb_desc },
+	{ .compatible = "mediatek,mt6895-camsys-yuvb",
+	  .data = &camsys_yuvb_desc },
+	{ .compatible = "mediatek,mt6895-camsys-rawc",
+	  .data = &camsys_rawc_desc },
+	{ .compatible = "mediatek,mt6895-camsys-yuvc",
+	  .data = &camsys_yuvc_desc },
+	{ .compatible = "mediatek,mt6895-camsys-mraw",
+	  .data = &camsys_mraw_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_cam);
+
+static struct platform_driver clk_mt6895_cam_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-cam",
+		.of_match_table = of_match_clk_mt6895_cam,
+	},
+};
+module_platform_driver(clk_mt6895_cam_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 camsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


