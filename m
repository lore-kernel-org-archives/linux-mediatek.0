Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15CF606A680
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zzg1OylB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyQ8nP5O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sNQT86I/BHvrFRxQz9CQ+sK7TgQmIvWoOVSZTnZDQ5I=; b=zzg1OylBlfx9SC
	WP0YPezWvto0Wd4bsn68gLlzzTI3xP/yHMRwnwj4NEC54yGsg66KSKmMNOQQuMzvyLVKZF3x5B5+c
	YPMymTwfaMJ1ml8eaI9Bd5e8wFjBcqyDANq8ILn9Sr22Gt4rBHsYwMIVr4vCneDLoUSNSwfTIYJsf
	54A0IdevFhMbYwPJ8CZGtA3jsWzcY8aaSROYkA3UcDaCJy2xyh1UE40MvJ+F4r16+7/Uaeh0HhDxJ
	YqQkjKM9qEAGhcE9Qf4XrPrpPfWHPDXejaCfI6b3gv7qup0UroysH05QL2QbTjsoWINiO/4Ax3Bk4
	sgRWV0IkVg1Zkx64n1kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0x-00000006ZEl-1Eyt;
	Mon, 07 Dec 2026 16:56:35 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0l-00000006YyS-1o8G
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:26 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so32455835e9.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662581; x=1797267381; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNQT86I/BHvrFRxQz9CQ+sK7TgQmIvWoOVSZTnZDQ5I=;
        b=MyQ8nP5OAGeExSu40cGXpuSljOJo6dg7ZP7IVC5+xopDyA0ormT/dPMxZ89EwGl2oF
         Kw9YSZcf8JDixKxHRJ7OJuAhiAf9oEO/SQcbM4NhIdz7epkZ9HJZuYtH1fu5yRUwloYW
         RwUXLoMMw8MG0fekc7FSwlDdimDRqyF2mQmXYbagjnzT+88ZzkgnhrjC3U7EUDtts5gE
         stQ0S/9JmN0spdTYGIrGwWEJUL/4GFEVt5wn//p5A5Rj+4uyYQQFaQoMhwF6q+17FM4h
         tWx6geyxvHeHTn7gG2gc7gWxX0L7AUb/z3LeDRK8on53AYOO7qenNiNNELPO4a1NvfHO
         UjWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662581; x=1797267381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNQT86I/BHvrFRxQz9CQ+sK7TgQmIvWoOVSZTnZDQ5I=;
        b=25PruN5bIqMzF67xFx+jti82vHNh7rdOxnb4Q9pjTmQ9iEogmwhOLqldsnVQkYAUV4
         YunQHjTkro0ryraZfpAL3t8rgF9pyaMPpaTYi9C8c/GTVkyMHBpmO8WhrtdHJjptVNEg
         g3GZNqO+sa7hO9mtBdIo/phx9fy3sDfNHmR20aZHIvuCxsHhvLNPc5k+yC6A4r0LDip9
         J7fOAd29/ZUvRF444d1QibOP+32n35rU75JlgczBK2KCivZsQH51OjOGEWJXyytT/vIK
         D8fjMG/H8rSWve8F+Yhg/0UFQyDB/UN2N2l80Ssgrb1NbH7pdghsJ+Y0EacaxWck+g+k
         j6ig==
X-Forwarded-Encrypted: i=1; AL+hErFRgONyuhYGxHsDfSBe52Q4X++Ah2fbS9yMUGluLOS4tb9WpDIiwiakxhDve/5GQ0JxT9+q6IbjfoOhRLjf5w==@lists.infradead.org
X-Gm-Message-State: APuU4Z93uh7T7bMSsnl9dFCDRAvBf3M2zjZvmKJafBVnkFqj+HzI3bZj
	gfPnzwwHmLfDI2/aqEhDicL8SHG3fLq0D8oeYkGtOtp9OTXUqmg4CZWp
X-Gm-Gg: AZFdTZfr84gzU1XI3Zl+nEwA+X80Nv6zpO4bjTQQqQ+R8rmt1BgVM5AJiL7q4xU2Ypn
	a+ajnJKrP/Ob8yokp73VSzQIizUgE3cBDbgaR5KyU6zKNsKCdx2jYcuDAW763MVm+ydLNGnUQPG
	XfRQg/f/IKIgbyVOb+cQdyzLESG5XCGCablg/XgSfRB6KNWFgCBvHJwxKkQSHI4GG9qsOuUYewx
	X5YKJbt5Z2hqBHnw+IlyeTrEjs0J6P6PGgX1j7UAEBvNhZ+ztq6Zkm92nt25paJC0CJFS3CVSQY
	huRqj0m9I9nSIxngRFDF9XoEGKrNiidyvNrTgpZEKzjvi1dvyFadyQpJuNBOeV/IUtFaBNDxhIA
	/8DSD/C4oBShRyOKC8l/ziTMq9qPhZFsibwdrrSCsV6wA6P5S/vi2tN84DfoAp9ipK7iswMLYxT
	lK4O1PrSddGHXBpTH1LCP0D5c2l4g7rCeasOQ2BO6Fz484VbkQIaouqW1f0h0LTAcxx9STH+q0N
	ps+sB9Hz0XZ6jGmEQvo4EntSmxxzvgA6SzcDEJGv0s3KFhXIBd/zZpfrQtCJNjMGHpLUXbcs/Mf
	2346E24CRgmBYpPBHO2bGINCFBLBoPZnrZk0vR5JFCk6Impkl5sOjg+4RCG8Oki+KlfoA2Nj
X-Received: by 2002:a05:600c:a106:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bbeb8cf983mr172765205e9.13.1796662580468;
        Mon, 07 Dec 2026 08:56:20 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:20 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:54 +0300
Subject: [PATCH 06/19] clk: mediatek: Add MT6895 topckgen clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-6-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085623_890204_F8C94612 
X-CRM114-Status: GOOD (  18.53  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the driver for the MT6895 topckgen muxes, dividers and audio
clocks. The gates of the multimedia muxes disp0/1, mdp0/1, mminfra,
img1, ipe, cam and ccusys are voted through the hardware voter.

The voter registers polled after a vote are named DONE, as in the
vendor clkchk-mt6895.c and on MT8196. The vendor clock driver calls
them STA, which on MT6895 is the name of the busy registers.

The vendor kernel for MT6895 does not describe the UART mux in
CLK_CFG_7, so its UART gates have a dangling parent. Describe it as the
vendor driver for the closely related MT6983 does: a 1-bit field at
bit 8, gate bit 15 and update bit 29, with tck_26m_mx9_ck and
univpll_d6_d8 as parents. On MT6895 the preloader selects the second
input, and the frequency meter reads 52 MHz there, which matches
univpll_d6_d8.

mfg_ref_sel and mfgsc_ref_sel are only the reference/bypass parents of
the GPU muxes, used while the GPU PLLs relock. Don't let them propagate
rate requests, or GPU DVFS could retune MAINPLL through mainpll_d5_d2,
as fixed for MT8189 in commit 838ddf25b4f1 ("clk: mediatek: mt8189:
Don't let the GPU reference mux retune MAINPLL").

The EMI muxes emi_n_sel and emi_s_sel have a fourth input, EMIPLL,
which the vendor driver does not list; the vendor driver for MT6855
does. The bootloader selects it, and the frequency meter reads the same
200 MHz on both muxes and on EMIPLL. EMIPLL itself is not described:
it clocks the DRAM and is powered by the SPM and the DRAM firmware, not
through its software power bits, so the PLL ops would either take it
over at registration or turn it off as unused. The two muxes are
therefore orphans.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile              |    2 +-
 drivers/clk/mediatek/clk-mt6895-topckgen.c | 1270 ++++++++++++++++++++++++++++
 2 files changed, 1271 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 5e66dae32a41..1a7edafe622a 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -34,7 +34,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_IMGSYS) += clk-mt6797-img.o
 obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
-obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o
+obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-topckgen.c b/drivers/clk/mediatek/clk-mt6895-topckgen.c
new file mode 100644
index 000000000000..76dc4da89141
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-topckgen.c
@@ -0,0 +1,1270 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-mux.h"
+
+static DEFINE_SPINLOCK(mt6895_clk_lock);
+
+/* HW Voter REG */
+#define HWV_CLK_CFG_1_SET			0x000
+#define HWV_CLK_CFG_1_CLR			0x004
+#define HWV_CLK_CFG_1_DONE			0x1c00
+#define HWV_CLK_CFG_2_SET			0x010
+#define HWV_CLK_CFG_2_CLR			0x014
+#define HWV_CLK_CFG_2_DONE			0x1c08
+#define HWV_CLK_CFG_20_SET			0x060
+#define HWV_CLK_CFG_20_CLR			0x064
+#define HWV_CLK_CFG_20_DONE			0x1c30
+#define HWV_CLK_CFG_21_SET			0x070
+#define HWV_CLK_CFG_21_CLR			0x074
+#define HWV_CLK_CFG_21_DONE			0x1c38
+
+static const struct mtk_fixed_factor top_divs[] = {
+	FACTOR(CLK_TOP_MAINPLL_D3, "mainpll_d3", "mainpll", 1, 3),
+	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),
+	FACTOR(CLK_TOP_MAINPLL_D4_D2, "mainpll_d4_d2", "mainpll", 1, 8),
+	FACTOR(CLK_TOP_MAINPLL_D4_D4, "mainpll_d4_d4", "mainpll", 1, 16),
+	FACTOR(CLK_TOP_MAINPLL_D4_D8, "mainpll_d4_d8", "mainpll", 1, 32),
+	FACTOR(CLK_TOP_MAINPLL_D4_D16, "mainpll_d4_d16", "mainpll", 1, 64),
+	FACTOR(CLK_TOP_MAINPLL_D5, "mainpll_d5", "mainpll", 1, 5),
+	FACTOR(CLK_TOP_MAINPLL_D5_D2, "mainpll_d5_d2", "mainpll", 1, 10),
+	FACTOR(CLK_TOP_MAINPLL_D5_D4, "mainpll_d5_d4", "mainpll", 1, 20),
+	FACTOR(CLK_TOP_MAINPLL_D5_D8, "mainpll_d5_d8", "mainpll", 1, 40),
+	FACTOR(CLK_TOP_MAINPLL_D6, "mainpll_d6", "mainpll", 1, 6),
+	FACTOR(CLK_TOP_MAINPLL_D6_D2, "mainpll_d6_d2", "mainpll", 1, 12),
+	FACTOR(CLK_TOP_MAINPLL_D6_D4, "mainpll_d6_d4", "mainpll", 1, 24),
+	FACTOR(CLK_TOP_MAINPLL_D6_D8, "mainpll_d6_d8", "mainpll", 1, 48),
+	FACTOR(CLK_TOP_MAINPLL_D7, "mainpll_d7", "mainpll", 1, 7),
+	FACTOR(CLK_TOP_MAINPLL_D7_D2, "mainpll_d7_d2", "mainpll", 1, 14),
+	FACTOR(CLK_TOP_MAINPLL_D7_D4, "mainpll_d7_d4", "mainpll", 1, 28),
+	FACTOR(CLK_TOP_MAINPLL_D7_D8, "mainpll_d7_d8", "mainpll", 1, 56),
+	FACTOR(CLK_TOP_MAINPLL_D9, "mainpll_d9", "mainpll", 1, 9),
+	FACTOR(CLK_TOP_UNIVPLL_D2, "univpll_d2", "univpll", 1, 2),
+	FACTOR(CLK_TOP_UNIVPLL_D3, "univpll_d3", "univpll", 1, 3),
+	FACTOR(CLK_TOP_UNIVPLL_D4, "univpll_d4", "univpll", 1, 4),
+	FACTOR(CLK_TOP_UNIVPLL_D4_D2, "univpll_d4_d2", "univpll", 1, 8),
+	FACTOR(CLK_TOP_UNIVPLL_D4_D4, "univpll_d4_d4", "univpll", 1, 16),
+	FACTOR(CLK_TOP_UNIVPLL_D4_D8, "univpll_d4_d8", "univpll", 1, 32),
+	FACTOR(CLK_TOP_UNIVPLL_D5, "univpll_d5", "univpll", 1, 5),
+	FACTOR(CLK_TOP_UNIVPLL_D5_D2, "univpll_d5_d2", "univpll", 1, 10),
+	FACTOR(CLK_TOP_UNIVPLL_D5_D4, "univpll_d5_d4", "univpll", 1, 20),
+	FACTOR(CLK_TOP_UNIVPLL_D6, "univpll_d6", "univpll", 1, 6),
+	FACTOR(CLK_TOP_UNIVPLL_D6_D2, "univpll_d6_d2", "univpll", 1, 12),
+	FACTOR(CLK_TOP_UNIVPLL_D6_D4, "univpll_d6_d4", "univpll", 1, 24),
+	FACTOR(CLK_TOP_UNIVPLL_D6_D8, "univpll_d6_d8", "univpll", 1, 48),
+	FACTOR(CLK_TOP_UNIVPLL_D6_D16, "univpll_d6_d16", "univpll", 1, 96),
+	FACTOR(CLK_TOP_UNIVPLL_D7, "univpll_d7", "univpll", 1, 7),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D2, "univpll_192m_d2", "univpll", 1, 26),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D4, "univpll_192m_d4", "univpll", 1, 52),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D8, "univpll_192m_d8", "univpll", 1, 104),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D10, "univpll_192m_d10", "univpll", 1, 130),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D16, "univpll_192m_d16", "univpll", 1, 208),
+	FACTOR(CLK_TOP_UNIVPLL_192M_D32, "univpll_192m_d32", "univpll", 1, 416),
+	FACTOR(CLK_TOP_APLL1_D2, "apll1_d2", "apll1", 1, 2),
+	FACTOR(CLK_TOP_APLL1_D4, "apll1_d4", "apll1", 1, 4),
+	FACTOR(CLK_TOP_APLL1_D8, "apll1_d8", "apll1", 1, 8),
+	FACTOR(CLK_TOP_APLL2_D2, "apll2_d2", "apll2", 1, 2),
+	FACTOR(CLK_TOP_APLL2_D4, "apll2_d4", "apll2", 1, 4),
+	FACTOR(CLK_TOP_APLL2_D8, "apll2_d8", "apll2", 1, 8),
+	FACTOR(CLK_TOP_IMGPLL_D2, "imgpll_d2", "imgpll", 1, 2),
+	FACTOR(CLK_TOP_IMGPLL_D5, "imgpll_d5", "imgpll", 1, 5),
+	FACTOR(CLK_TOP_MMPLL_D4, "mmpll_d4", "mmpll", 1, 4),
+	FACTOR(CLK_TOP_MMPLL_D4_D2, "mmpll_d4_d2", "mmpll", 1, 8),
+	FACTOR(CLK_TOP_MMPLL_D5, "mmpll_d5", "mmpll", 1, 5),
+	FACTOR(CLK_TOP_MMPLL_D5_D2, "mmpll_d5_d2", "mmpll", 1, 10),
+	FACTOR(CLK_TOP_MMPLL_D6, "mmpll_d6", "mmpll", 1, 6),
+	FACTOR(CLK_TOP_MMPLL_D6_D2, "mmpll_d6_d2", "mmpll", 1, 12),
+	FACTOR(CLK_TOP_MMPLL_D7, "mmpll_d7", "mmpll", 1, 7),
+	FACTOR(CLK_TOP_MMPLL_D9, "mmpll_d9", "mmpll", 1, 9),
+	FACTOR(CLK_TOP_TVDPLL_D2, "tvdpll_d2", "tvdpll", 1, 2),
+	FACTOR(CLK_TOP_TVDPLL_D4, "tvdpll_d4", "tvdpll", 1, 4),
+	FACTOR(CLK_TOP_TVDPLL_D8, "tvdpll_d8", "tvdpll", 1, 8),
+	FACTOR(CLK_TOP_TVDPLL_D16, "tvdpll_d16", "tvdpll", 1, 16),
+	FACTOR(CLK_TOP_MSDCPLL_D2, "msdcpll_d2", "msdcpll", 1, 2),
+	FACTOR(CLK_TOP_TCK_26M_MX9, "tck_26m_mx9_ck", "clk26m", 1, 1),
+	FACTOR(CLK_TOP_OSC_D2, "osc_d2", "ulposc", 1, 2),
+	FACTOR(CLK_TOP_OSC_D4, "osc_d4", "ulposc", 1, 4),
+	FACTOR(CLK_TOP_OSC_D7, "osc_d7", "ulposc", 1, 7),
+	FACTOR(CLK_TOP_OSC_D8, "osc_d8", "ulposc", 1, 8),
+	FACTOR(CLK_TOP_OSC_D16, "osc_d16", "ulposc", 1, 16),
+	FACTOR(CLK_TOP_OSC_D10, "osc_d10", "ulposc", 1, 10),
+};
+
+static const char * const axi_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d4",
+	"mainpll_d7_d2",
+	"mainpll_d4_d2",
+	"mainpll_d5_d2",
+	"mainpll_d6_d2",
+	"osc_d4"
+};
+
+static const char * const peri_axi_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d4",
+	"mainpll_d7_d2",
+	"mainpll_d4_d2",
+	"mainpll_d5_d2",
+	"mainpll_d6_d2",
+	"osc_d4"
+};
+
+static const char * const ufs_haxi_parents[] = {
+	"clk13m",
+	"mainpll_d4_d8",
+	"mainpll_d7_d4",
+	"mainpll_d4_d4",
+	"mainpll_d5_d4",
+	"mainpll_d6_d4",
+	"osc_d8"
+};
+
+static const char * const bus_aximem_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d7_d2",
+	"mainpll_d5_d2",
+	"mainpll_d4_d2",
+	"mainpll_d6"
+};
+
+static const char * const disp0_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"mainpll_d5_d2",
+	"mmpll_d6_d2",
+	"univpll_d5_d2",
+	"univpll_d4_d2",
+	"mmpll_d7",
+	"univpll_d6",
+	"mainpll_d5",
+	"mainpll_d4",
+	"tvdpll",
+	"univpll_d4",
+	"mmpll_d4",
+	"mmpll_d5_d2"
+};
+
+static const char * const disp1_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"mainpll_d5_d2",
+	"mmpll_d6_d2",
+	"univpll_d5_d2",
+	"univpll_d4_d2",
+	"mmpll_d7",
+	"univpll_d6",
+	"mainpll_d5",
+	"mainpll_d4",
+	"tvdpll",
+	"univpll_d4",
+	"mmpll_d4",
+	"mmpll_d5_d2"
+};
+
+static const char * const mdp0_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d5_d2",
+	"mmpll_d6_d2",
+	"mainpll_d4_d2",
+	"mmpll_d4_d2",
+	"mainpll_d6",
+	"univpll_d6",
+	"mainpll_d5",
+	"mainpll_d4",
+	"tvdpll",
+	"univpll_d4",
+	"mmpll_d4",
+	"mmpll_d5_d2"
+};
+
+static const char * const mdp1_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d5_d2",
+	"mmpll_d6_d2",
+	"mainpll_d4_d2",
+	"mmpll_d4_d2",
+	"mainpll_d6",
+	"univpll_d6",
+	"mainpll_d5",
+	"mainpll_d4",
+	"tvdpll",
+	"univpll_d4",
+	"mmpll_d4",
+	"mmpll_d5_d2"
+};
+
+static const char * const mminfra_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"mainpll_d5_d2",
+	"mmpll_d6_d2",
+	"mainpll_d4_d2",
+	"mmpll_d4_d2",
+	"univpll_d6",
+	"mainpll_d5",
+	"univpll_d5",
+	"mainpll_d4",
+	"univpll_d4",
+	"mmpll_d4",
+	"mmpll_d5_d2"
+};
+
+static const char * const mmup_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d5_d2",
+	"mmpll_d4_d2",
+	"univpll_d4",
+	"mmpll_d4",
+	"mainpll_d3"
+};
+
+static const char * const dsp_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"univpll_d4_d2",
+	"univpll_d5",
+	"univpll_d4",
+	"mmpll_d4",
+	"mainpll_d3",
+	"univpll_d3"
+};
+
+static const char * const dsp1_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d5",
+	"mmpll_d5",
+	"univpll_d4",
+	"mainpll_d3",
+	"univpll_d3"
+};
+
+static const char * const dsp2_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d5",
+	"mmpll_d5",
+	"univpll_d4",
+	"mainpll_d3",
+	"univpll_d3"
+};
+
+static const char * const dsp3_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d5",
+	"mmpll_d5",
+	"univpll_d4",
+	"mainpll_d3",
+	"univpll_d3"
+};
+
+static const char * const dsp4_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"univpll_d4_d2",
+	"mainpll_d4",
+	"univpll_d4",
+	"mmpll_d4",
+	"mainpll_d3",
+	"univpll_d3"
+};
+
+static const char * const dsp5_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"univpll_d4_d2",
+	"mainpll_d4",
+	"univpll_d4",
+	"mmpll_d4",
+	"mainpll_d3",
+	"univpll_d3"
+};
+
+static const char * const dsp6_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"univpll_d4_d2",
+	"mainpll_d4",
+	"univpll_d4",
+	"mmpll_d4",
+	"mainpll_d3",
+	"univpll_d3"
+};
+
+static const char * const dsp7_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"univpll_d4_d2",
+	"univpll_d5",
+	"univpll_d4",
+	"mmpll_d4",
+	"mainpll_d3",
+	"univpll_d3"
+};
+
+static const char * const mfg_ref_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6",
+	"mainpll_d5_d2"
+};
+
+static const char * const mfgsc_ref_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6",
+	"mainpll_d5_d2"
+};
+
+static const char * const camtg_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_192m_d8",
+	"univpll_d6_d8",
+	"osc_d10",
+	"univpll_d6_d16",
+	"clk13m",
+	"univpll_192m_d16",
+	"univpll_192m_d32",
+	"univpll_192m_d10"
+};
+
+static const char * const camtg2_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_192m_d8",
+	"univpll_d6_d8",
+	"osc_d10",
+	"univpll_d6_d16",
+	"clk13m",
+	"univpll_192m_d16",
+	"univpll_192m_d32",
+	"univpll_192m_d10"
+};
+
+static const char * const camtg3_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_192m_d8",
+	"univpll_d6_d8",
+	"osc_d10",
+	"univpll_d6_d16",
+	"clk13m",
+	"univpll_192m_d16",
+	"univpll_192m_d32",
+	"univpll_192m_d10"
+};
+
+static const char * const camtg4_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_192m_d8",
+	"univpll_d6_d8",
+	"osc_d10",
+	"univpll_d6_d16",
+	"clk13m",
+	"univpll_192m_d16",
+	"univpll_192m_d32",
+	"univpll_192m_d10"
+};
+
+static const char * const camtg5_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_192m_d8",
+	"univpll_d6_d8",
+	"osc_d10",
+	"univpll_d6_d16",
+	"clk13m",
+	"univpll_192m_d16",
+	"univpll_192m_d32",
+	"univpll_192m_d10"
+};
+
+static const char * const camtg6_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_192m_d8",
+	"univpll_d6_d8",
+	"osc_d10",
+	"univpll_d6_d16",
+	"clk13m",
+	"univpll_192m_d16",
+	"univpll_192m_d32",
+	"univpll_192m_d10"
+};
+
+static const char * const camtg7_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_192m_d8",
+	"univpll_d6_d8",
+	"osc_d10",
+	"univpll_d6_d16",
+	"clk13m",
+	"univpll_192m_d16",
+	"univpll_192m_d32",
+	"univpll_192m_d10"
+};
+
+static const char * const uart_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d8"
+};
+
+static const char * const spi_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"mainpll_d6_d2",
+	"univpll_d4_d4",
+	"mainpll_d4_d4",
+	"univpll_d5_d4",
+	"univpll_d6_d4",
+	"mainpll_d7_d4"
+};
+
+static const char * const msdc_macro_parents[] = {
+	"tck_26m_mx9_ck",
+	"msdcpll",
+	"univpll_d4_d2"
+};
+
+static const char * const msdc30_1_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"mainpll_d6_d2",
+	"mainpll_d7_d2",
+	"msdcpll_d2"
+};
+
+static const char * const msdc30_2_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d2",
+	"mainpll_d6_d2",
+	"mainpll_d7_d2",
+	"msdcpll_d2"
+};
+
+static const char * const audio_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d5_d8",
+	"mainpll_d7_d8",
+	"mainpll_d4_d16"
+};
+
+static const char * const aud_intbus_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d4",
+	"mainpll_d7_d4"
+};
+
+static const char * const atb_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d2",
+	"mainpll_d5_d2"
+};
+
+static const char * const dp_parents[] = {
+	"tck_26m_mx9_ck",
+	"tvdpll_d2",
+	"tvdpll_d4",
+	"tvdpll_d8",
+	"tvdpll_d16"
+};
+
+static const char * const disp_pwm_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d6_d4",
+	"osc_d2",
+	"osc_d4",
+	"osc_d16",
+	"univpll_d5_d4",
+	"mainpll_d4_d4"
+};
+
+static const char * const usb_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d5_d4",
+	"univpll_d6_d4",
+	"univpll_d5_d2"
+};
+
+static const char * const ssusb_xhci_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d5_d4",
+	"univpll_d6_d4",
+	"univpll_d5_d2"
+};
+
+static const char * const usb_1p_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d5_d4",
+	"univpll_d6_d4",
+	"univpll_d5_d2"
+};
+
+static const char * const ssusb_xhci_1p_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d5_d4",
+	"univpll_d6_d4",
+	"univpll_d5_d2"
+};
+
+static const char * const i2c_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d8",
+	"univpll_d5_d4",
+	"mainpll_d4_d4"
+};
+
+static const char * const seninf_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"univpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d4_d2",
+	"univpll_d7",
+	"mmpll_d6",
+	"univpll_d5"
+};
+
+static const char * const seninf1_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"univpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d4_d2",
+	"univpll_d7",
+	"mmpll_d6",
+	"univpll_d5"
+};
+
+static const char * const seninf2_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"univpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d4_d2",
+	"univpll_d7",
+	"mmpll_d6",
+	"univpll_d5"
+};
+
+static const char * const seninf3_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"univpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d4_d2",
+	"univpll_d7",
+	"mmpll_d6",
+	"univpll_d5"
+};
+
+static const char * const seninf4_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"univpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d4_d2",
+	"univpll_d7",
+	"mmpll_d6",
+	"univpll_d5"
+};
+
+static const char * const dxcc_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d2",
+	"mainpll_d4_d4",
+	"mainpll_d4_d8"
+};
+
+static const char * const aud_engen1_parents[] = {
+	"tck_26m_mx9_ck",
+	"apll1_d2",
+	"apll1_d4",
+	"apll1_d8"
+};
+
+static const char * const aud_engen2_parents[] = {
+	"tck_26m_mx9_ck",
+	"apll2_d2",
+	"apll2_d4",
+	"apll2_d8"
+};
+
+static const char * const aes_ufsfde_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4",
+	"mainpll_d4_d2",
+	"mainpll_d6",
+	"mainpll_d4_d4",
+	"univpll_d4_d2",
+	"univpll_d6"
+};
+
+static const char * const ufs_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d4",
+	"mainpll_d4_d8",
+	"univpll_d4_d4",
+	"mainpll_d6_d2",
+	"mainpll_d5_d2",
+	"msdcpll_d2",
+	"univpll_d6_d2"
+};
+
+static const char * const ufs_mbist_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d2",
+	"univpll_d4_d2",
+	"tvdpll_d2"
+};
+
+static const char * const pextp_mbist_parents[] = {
+	"tck_26m_mx9_ck",
+	"mmpll_d6_d2",
+	"mainpll_d9",
+	"univpll_d5_d2"
+};
+
+static const char * const aud_1_parents[] = {
+	"tck_26m_mx9_ck",
+	"apll1"
+};
+
+static const char * const aud_2_parents[] = {
+	"tck_26m_mx9_ck",
+	"apll2"
+};
+
+static const char * const adsp_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d6",
+	"mainpll_d5_d2",
+	"univpll_d4_d4",
+	"univpll_d4",
+	"univpll_d6",
+	"ulposc",
+	"adsppll"
+};
+
+static const char * const dpmaif_main_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d5",
+	"univpll_d6",
+	"univpll_d4_d4",
+	"mainpll_d6",
+	"mainpll_d4_d2",
+	"univpll_d4_d2"
+};
+
+static const char * const venc_parents[] = {
+	"tck_26m_mx9_ck",
+	"mmpll_d4_d2",
+	"mainpll_d6",
+	"univpll_d4_d2",
+	"mainpll_d4_d2",
+	"univpll_d6",
+	"mmpll_d6",
+	"mainpll_d5_d2",
+	"mainpll_d6_d2",
+	"mmpll_d9",
+	"mmpll_d4",
+	"mainpll_d4",
+	"univpll_d4",
+	"univpll_d5",
+	"univpll_d5_d2",
+	"mainpll_d5"
+};
+
+static const char * const vdec_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_192m_d2",
+	"univpll_d5_d4",
+	"mainpll_d5",
+	"mainpll_d5_d2",
+	"mmpll_d6_d2",
+	"mainpll_d4_d2",
+	"univpll_d5_d2",
+	"univpll_d7",
+	"mmpll_d7",
+	"mmpll_d6",
+	"univpll_d6",
+	"tvdpll",
+	"imgpll_d2",
+	"mmpll_d4_d2"
+};
+
+static const char * const pwm_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4_d8"
+};
+
+static const char * const audio_h_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d7",
+	"apll1",
+	"apll2"
+};
+
+static const char * const mcupm_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d5_d2",
+	"mainpll_d6_d2"
+};
+
+static const char * const mem_sub_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4_d4",
+	"mainpll_d6_d2",
+	"mainpll_d5_d2",
+	"mainpll_d4_d2",
+	"mainpll_d6",
+	"mmpll_d7",
+	"mainpll_d5",
+	"univpll_d5",
+	"mainpll_d4",
+	"univpll_d4"
+};
+
+static const char * const peri_mem_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4_d4",
+	"mainpll_d5_d2",
+	"mainpll_d4_d2",
+	"mainpll_d6",
+	"univpll_d6",
+	"univpll_d5",
+	"mainpll_d4"
+};
+
+static const char * const ufs_mem_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4_d4",
+	"mainpll_d5_d2",
+	"mainpll_d4_d2",
+	"mainpll_d6",
+	"univpll_d6",
+	"univpll_d5",
+	"mainpll_d4"
+};
+
+static const char * const emi_n_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d6_d2",
+	"mmpll_d4",
+	"emipll"
+};
+
+static const char * const emi_s_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d6_d2",
+	"mmpll_d4",
+	"emipll"
+};
+
+static const char * const dsi_occ_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d6_d2",
+	"univpll_d5_d2",
+	"univpll_d4_d2"
+};
+
+static const char * const ccu_ahb_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"tvdpll",
+	"mainpll_d4",
+	"univpll_d5",
+	"univpll_d6",
+	"univpll_d4_d2",
+	"mainpll_d4_d2"
+};
+
+static const char * const ap2conn_host_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d7_d4"
+};
+
+static const char * const img1_parents[] = {
+	"tck_26m_mx9_ck",
+	"imgpll_d2",
+	"univpll_d4",
+	"mainpll_d4",
+	"mmpll_d6",
+	"univpll_d6",
+	"mmpll_d7",
+	"mmpll_d4_d2",
+	"univpll_d4_d2",
+	"mainpll_d4_d2",
+	"imgpll_d5",
+	"mmpll_d6_d2"
+};
+
+static const char * const ipe_parents[] = {
+	"tck_26m_mx9_ck",
+	"imgpll_d2",
+	"mainpll_d4",
+	"mmpll_d6",
+	"univpll_d6",
+	"mainpll_d6",
+	"mmpll_d4_d2",
+	"univpll_d4_d2",
+	"mainpll_d4_d2",
+	"mmpll_d6_d2"
+};
+
+static const char * const cam_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4",
+	"mmpll_d4",
+	"univpll_d4",
+	"mmpll_d6",
+	"univpll_d6",
+	"mmpll_d7",
+	"univpll_d4_d2",
+	"mainpll_d4_d2",
+	"osc_d2"
+};
+
+static const char * const ccusys_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"mmpll_d6",
+	"mainpll_d4",
+	"univpll_d5",
+	"univpll_d6",
+	"univpll_d4_d2",
+	"mainpll_d4_d2"
+};
+
+static const char * const camtm_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d2",
+	"univpll_d6_d2",
+	"univpll_d6_d4"
+};
+
+static const char * const mcu_acp_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4_d4",
+	"mainpll_d4_d2",
+	"univpll_d6",
+	"univpll_d5",
+	"mainpll_d4"
+};
+
+static const char * const mfg_sel_0_parents[] = {
+	"mfg_ref_sel",
+	"mfgpll"
+};
+
+static const char * const mfg_sel_1_parents[] = {
+	"mfgsc_ref_sel",
+	"mfgscpll"
+};
+
+static const char * const apll_i2s0_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s1_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s2_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s3_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s4_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s5_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s6_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s7_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s8_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const char * const apll_i2s9_mck_parents[] = {
+	"aud_1_sel",
+	"aud_2_sel"
+};
+
+static const struct mtk_mux top_muxes[] = {
+	/* CLK_CFG_0 */
+	MUX_CLR_SET_UPD(CLK_TOP_AXI_SEL, "axi_sel",
+			axi_parents, 0x010, 0x014, 0x018, 0, 3, 0x004, 0),
+	MUX_CLR_SET_UPD(CLK_TOP_PERI_AXI_SEL, "peri_axi_sel",
+			peri_axi_parents, 0x010, 0x014, 0x018, 8, 3, 0x004, 1),
+	MUX_CLR_SET_UPD(CLK_TOP_UFS_HAXI_SEL, "ufs_haxi_sel",
+			ufs_haxi_parents, 0x010, 0x014, 0x018, 16, 3, 0x004, 2),
+	MUX_CLR_SET_UPD(CLK_TOP_BUS_AXIMEM_SEL, "bus_aximem_sel",
+			bus_aximem_parents, 0x010, 0x014, 0x018,
+			24, 3, 0x004, 3),
+	/* CLK_CFG_1 */
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_DISP0_SEL, "disp0_sel",
+				 disp0_parents, 0x020, 0x024, 0x028,
+				 HWV_CLK_CFG_1_DONE, HWV_CLK_CFG_1_SET,
+				 HWV_CLK_CFG_1_CLR,
+				 0, 4, 7, 0x004, 4),
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_DISP1_SEL, "disp1_sel",
+				 disp1_parents, 0x020, 0x024, 0x028,
+				 HWV_CLK_CFG_1_DONE, HWV_CLK_CFG_1_SET,
+				 HWV_CLK_CFG_1_CLR,
+				 8, 4, 15, 0x004, 5),
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_MDP0_SEL, "mdp0_sel",
+				 mdp0_parents, 0x020, 0x024, 0x028,
+				 HWV_CLK_CFG_1_DONE, HWV_CLK_CFG_1_SET,
+				 HWV_CLK_CFG_1_CLR,
+				 16, 4, 23, 0x004, 6),
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_MDP1_SEL, "mdp1_sel",
+				 mdp1_parents, 0x020, 0x024, 0x028,
+				 HWV_CLK_CFG_1_DONE, HWV_CLK_CFG_1_SET,
+				 HWV_CLK_CFG_1_CLR,
+				 24, 4, 31, 0x004, 7),
+	/* CLK_CFG_2 */
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_MMINFRA_SEL, "mminfra_sel",
+				 mminfra_parents, 0x030, 0x034, 0x038,
+				 HWV_CLK_CFG_2_DONE, HWV_CLK_CFG_2_SET,
+				 HWV_CLK_CFG_2_CLR,
+				 0, 4, 7, 0x004, 8),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_MMUP_SEL, "mmup_sel",
+			     mmup_parents, 0x030, 0x034, 0x038,
+			     8, 3, 15, 0x004, 9),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSP_SEL, "dsp_sel",
+			     dsp_parents, 0x030, 0x034, 0x038,
+			     16, 3, 23, 0x004, 10),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSP1_SEL, "dsp1_sel",
+			     dsp1_parents, 0x030, 0x034, 0x038,
+			     24, 3, 31, 0x004, 11),
+	/* CLK_CFG_3 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSP2_SEL, "dsp2_sel",
+			     dsp2_parents, 0x040, 0x044, 0x048,
+			     0, 3, 7, 0x004, 12),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSP3_SEL, "dsp3_sel",
+			     dsp3_parents, 0x040, 0x044, 0x048,
+			     8, 3, 15, 0x004, 13),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSP4_SEL, "dsp4_sel",
+			     dsp4_parents, 0x040, 0x044, 0x048,
+			     16, 3, 23, 0x004, 14),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSP5_SEL, "dsp5_sel",
+			     dsp5_parents, 0x040, 0x044, 0x048,
+			     24, 3, 31, 0x004, 15),
+	/* CLK_CFG_4 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSP6_SEL, "dsp6_sel",
+			     dsp6_parents, 0x050, 0x054, 0x058,
+			     0, 3, 7, 0x004, 16),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSP7_SEL, "dsp7_sel",
+			     dsp7_parents, 0x050, 0x054, 0x058,
+			     8, 3, 15, 0x004, 17),
+	/*
+	 * Reference/bypass parents of mfg_sel_0/1_sel: don't propagate rate
+	 * requests, or GPU DVFS retunes MAINPLL through mainpll_d5_d2.
+	 */
+	MUX_GATE_CLR_SET_UPD_FLAGS(CLK_TOP_MFG_REF_SEL, "mfg_ref_sel",
+				   mfg_ref_parents, 0x050, 0x054, 0x058,
+				   24, 2, 31, 0x004, 19, 0),
+	/* CLK_CFG_5 */
+	MUX_GATE_CLR_SET_UPD_FLAGS(CLK_TOP_MFGSC_REF_SEL, "mfgsc_ref_sel",
+				   mfgsc_ref_parents, 0x060, 0x064, 0x068,
+				   0, 2, 7, 0x004, 20, 0),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CAMTG_SEL, "camtg_sel",
+			     camtg_parents, 0x060, 0x064, 0x068,
+			     8, 4, 15, 0x004, 21),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CAMTG2_SEL, "camtg2_sel",
+			     camtg2_parents, 0x060, 0x064, 0x068,
+			     16, 4, 23, 0x004, 22),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CAMTG3_SEL, "camtg3_sel",
+			     camtg3_parents, 0x060, 0x064, 0x068,
+			     24, 4, 31, 0x004, 23),
+	/* CLK_CFG_6 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CAMTG4_SEL, "camtg4_sel",
+			     camtg4_parents, 0x070, 0x074, 0x078,
+			     0, 4, 7, 0x004, 24),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CAMTG5_SEL, "camtg5_sel",
+			     camtg5_parents, 0x070, 0x074, 0x078,
+			     8, 4, 15, 0x004, 25),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CAMTG6_SEL, "camtg6_sel",
+			     camtg6_parents, 0x070, 0x074, 0x078,
+			     16, 4, 23, 0x004, 26),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CAMTG7_SEL, "camtg7_sel",
+			     camtg7_parents, 0x070, 0x074, 0x078,
+			     24, 4, 31, 0x004, 27),
+	/* CLK_CFG_7 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_UART_SEL, "uart_sel",
+			     uart_parents, 0x080, 0x084, 0x088,
+			     8, 1, 15, 0x004, 29),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_SPI_SEL, "spi_sel",
+			     spi_parents, 0x080, 0x084, 0x088,
+			     16, 3, 23, 0x004, 30),
+	/* CLK_CFG_8 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_MSDC_MACRO_SEL, "msdc_macro_sel",
+			     msdc_macro_parents, 0x090, 0x094, 0x098,
+			     0, 2, 7, 0x008, 1),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_MSDC30_1_SEL, "msdc30_1_sel",
+			     msdc30_1_parents, 0x090, 0x094, 0x098,
+			     8, 3, 15, 0x008, 2),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_MSDC30_2_SEL, "msdc30_2_sel",
+			     msdc30_2_parents, 0x090, 0x094, 0x098,
+			     16, 3, 23, 0x008, 3),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_AUDIO_SEL, "audio_sel",
+			     audio_parents, 0x090, 0x094, 0x098,
+			     24, 2, 31, 0x008, 4),
+	/* CLK_CFG_9 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_AUD_INTBUS_SEL, "aud_intbus_sel",
+			     aud_intbus_parents, 0x0a0, 0x0a4, 0x0a8,
+			     0, 2, 7, 0x008, 5),
+	MUX_CLR_SET_UPD(CLK_TOP_ATB_SEL, "atb_sel",
+			atb_parents, 0x0a0, 0x0a4, 0x0a8, 16, 2, 0x008, 7),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DP_SEL, "dp_sel",
+			     dp_parents, 0x0a0, 0x0a4, 0x0a8,
+			     24, 3, 31, 0x008, 8),
+	/* CLK_CFG_10 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DISP_PWM_SEL, "disp_pwm_sel",
+			     disp_pwm_parents, 0x0b0, 0x0b4, 0x0b8,
+			     0, 3, 7, 0x008, 9),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_USB_SEL, "usb_sel",
+			     usb_parents, 0x0b0, 0x0b4, 0x0b8,
+			     8, 2, 15, 0x008, 10),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_SSUSB_XHCI_SEL, "ssusb_xhci_sel",
+			     ssusb_xhci_parents, 0x0b0, 0x0b4, 0x0b8,
+			     16, 2, 23, 0x008, 11),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_USB_1P_SEL, "usb_1p_sel",
+			     usb_1p_parents, 0x0b0, 0x0b4, 0x0b8,
+			     24, 2, 31, 0x008, 12),
+	/* CLK_CFG_11 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_SSUSB_XHCI_1P_SEL, "ssusb_xhci_1p_sel",
+			     ssusb_xhci_1p_parents, 0x0c0, 0x0c4, 0x0c8,
+			     0, 2, 7, 0x008, 13),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_I2C_SEL, "i2c_sel",
+			     i2c_parents, 0x0c0, 0x0c4, 0x0c8,
+			     8, 2, 15, 0x008, 14),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_SENINF_SEL, "seninf_sel",
+			     seninf_parents, 0x0c0, 0x0c4, 0x0c8,
+			     16, 3, 23, 0x008, 15),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_SENINF1_SEL, "seninf1_sel",
+			     seninf1_parents, 0x0c0, 0x0c4, 0x0c8,
+			     24, 3, 31, 0x008, 16),
+	/* CLK_CFG_12 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_SENINF2_SEL, "seninf2_sel",
+			     seninf2_parents, 0x0d0, 0x0d4, 0x0d8,
+			     0, 3, 7, 0x008, 17),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_SENINF3_SEL, "seninf3_sel",
+			     seninf3_parents, 0x0d0, 0x0d4, 0x0d8,
+			     8, 3, 15, 0x008, 18),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_SENINF4_SEL, "seninf4_sel",
+			     seninf4_parents, 0x0d0, 0x0d4, 0x0d8,
+			     16, 3, 23, 0x008, 19),
+	/* CLK_CFG_13 */
+	MUX_CLR_SET_UPD(CLK_TOP_DXCC_SEL, "dxcc_sel",
+			dxcc_parents, 0x0e0, 0x0e4, 0x0e8, 0, 2, 0x008, 21),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_AUD_ENGEN1_SEL, "aud_engen1_sel",
+			     aud_engen1_parents, 0x0e0, 0x0e4, 0x0e8,
+			     8, 2, 15, 0x008, 22),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_AUD_ENGEN2_SEL, "aud_engen2_sel",
+			     aud_engen2_parents, 0x0e0, 0x0e4, 0x0e8,
+			     16, 2, 23, 0x008, 23),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_AES_UFSFDE_SEL, "aes_ufsfde_sel",
+			     aes_ufsfde_parents, 0x0e0, 0x0e4, 0x0e8,
+			     24, 3, 31, 0x008, 24),
+	/* CLK_CFG_14 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_UFS_SEL, "ufs_sel",
+			     ufs_parents, 0x0f0, 0x0f4, 0x0f8,
+			     0, 3, 7, 0x008, 25),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_UFS_MBIST_SEL, "ufs_mbist_sel",
+			     ufs_mbist_parents, 0x0f0, 0x0f4, 0x0f8,
+			     8, 2, 15, 0x008, 26),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_PEXTP_MBIST_SEL, "pextp_mbist_sel",
+			     pextp_mbist_parents, 0x0f0, 0x0f4, 0x0f8,
+			     16, 2, 23, 0x008, 27),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_AUD_1_SEL, "aud_1_sel",
+			     aud_1_parents, 0x0f0, 0x0f4, 0x0f8,
+			     24, 1, 31, 0x008, 28),
+	/* CLK_CFG_15 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_AUD_2_SEL, "aud_2_sel",
+			     aud_2_parents, 0x100, 0x104, 0x108,
+			     0, 1, 7, 0x008, 29),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_ADSP_SEL, "adsp_sel",
+			     adsp_parents, 0x100, 0x104, 0x108,
+			     8, 3, 15, 0x008, 30),
+	MUX_CLR_SET_UPD(CLK_TOP_DPMAIF_MAIN_SEL, "dpmaif_main_sel",
+			dpmaif_main_parents, 0x100, 0x104, 0x108,
+			16, 3, 0x00c, 0),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_VENC_SEL, "venc_sel",
+			     venc_parents, 0x100, 0x104, 0x108,
+			     24, 4, 31, 0x00c, 1),
+	/* CLK_CFG_16 */
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_VDEC_SEL, "vdec_sel",
+			     vdec_parents, 0x110, 0x114, 0x118,
+			     0, 4, 7, 0x00c, 2),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_PWM_SEL, "pwm_sel",
+			     pwm_parents, 0x110, 0x114, 0x118,
+			     8, 1, 15, 0x00c, 3),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_AUDIO_H_SEL, "audio_h_sel",
+			     audio_h_parents, 0x110, 0x114, 0x118,
+			     16, 2, 23, 0x00c, 4),
+	MUX_CLR_SET_UPD(CLK_TOP_MCUPM_SEL, "mcupm_sel",
+			mcupm_parents, 0x110, 0x114, 0x118, 24, 2, 0x00c, 5),
+	/* CLK_CFG_17 */
+	MUX_CLR_SET_UPD(CLK_TOP_MEM_SUB_SEL, "mem_sub_sel",
+			mem_sub_parents, 0x120, 0x124, 0x128, 24, 4, 0x00c, 9),
+	/* CLK_CFG_18 */
+	MUX_CLR_SET_UPD(CLK_TOP_PERI_MEM_SEL, "peri_mem_sel",
+			peri_mem_parents, 0x130, 0x134, 0x138, 0, 3, 0x00c, 10),
+	MUX_CLR_SET_UPD(CLK_TOP_UFS_MEM_SEL, "ufs_mem_sel",
+			ufs_mem_parents, 0x130, 0x134, 0x138, 8, 3, 0x00c, 11),
+	MUX_CLR_SET_UPD(CLK_TOP_EMI_N_SEL, "emi_n_sel",
+			emi_n_parents, 0x130, 0x134, 0x138, 24, 2, 0x00c, 13),
+	/* CLK_CFG_19 */
+	MUX_CLR_SET_UPD(CLK_TOP_EMI_S_SEL, "emi_s_sel",
+			emi_s_parents, 0x140, 0x144, 0x148, 0, 2, 0x00c, 14),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_DSI_OCC_SEL, "dsi_occ_sel",
+			     dsi_occ_parents, 0x140, 0x144, 0x148,
+			     8, 2, 15, 0x00c, 15),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CCU_AHB_SEL, "ccu_ahb_sel",
+			     ccu_ahb_parents, 0x140, 0x144, 0x148,
+			     24, 3, 31, 0x00c, 17),
+	/* CLK_CFG_20 */
+	MUX_CLR_SET_UPD(CLK_TOP_AP2CONN_HOST_SEL, "ap2conn_host_sel",
+			ap2conn_host_parents, 0x150, 0x154, 0x158,
+			0, 1, 0x00c, 18),
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_IMG1_SEL, "img1_sel",
+				 img1_parents, 0x150, 0x154, 0x158,
+				 HWV_CLK_CFG_20_DONE, HWV_CLK_CFG_20_SET,
+				 HWV_CLK_CFG_20_CLR,
+				 8, 4, 15, 0x00c, 19),
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_IPE_SEL, "ipe_sel",
+				 ipe_parents, 0x150, 0x154, 0x158,
+				 HWV_CLK_CFG_20_DONE, HWV_CLK_CFG_20_SET,
+				 HWV_CLK_CFG_20_CLR,
+				 16, 4, 23, 0x00c, 20),
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_CAM_SEL, "cam_sel",
+				 cam_parents, 0x150, 0x154, 0x158,
+				 HWV_CLK_CFG_20_DONE, HWV_CLK_CFG_20_SET,
+				 HWV_CLK_CFG_20_CLR,
+				 24, 4, 31, 0x00c, 21),
+	/* CLK_CFG_21 */
+	MUX_GATE_HWV_CLR_SET_UPD(CLK_TOP_CCUSYS_SEL, "ccusys_sel",
+				 ccusys_parents, 0x160, 0x164, 0x168,
+				 HWV_CLK_CFG_21_DONE, HWV_CLK_CFG_21_SET,
+				 HWV_CLK_CFG_21_CLR,
+				 0, 3, 7, 0x00c, 22),
+	MUX_GATE_CLR_SET_UPD(CLK_TOP_CAMTM_SEL, "camtm_sel",
+			     camtm_parents, 0x160, 0x164, 0x168,
+			     8, 2, 15, 0x00c, 23),
+	MUX_CLR_SET_UPD(CLK_TOP_MCU_ACP_SEL, "mcu_acp_sel",
+			mcu_acp_parents, 0x160, 0x164, 0x168, 24, 3, 0x00c, 25),
+	/* CLK_CFG_30 */
+	MUX_CLR_SET(CLK_TOP_MFG_SEL_0_SEL, "mfg_sel_0_sel",
+		    mfg_sel_0_parents, 0x1f0, 0x1f4, 0x1f8, 16, 1),
+	MUX_CLR_SET(CLK_TOP_MFG_SEL_1_SEL, "mfg_sel_1_sel",
+		    mfg_sel_1_parents, 0x1f0, 0x1f4, 0x1f8, 17, 1),
+};
+
+static const struct mtk_composite top_composites[] = {
+	/* CLK_AUDDIV_0 */
+	MUX(CLK_TOP_APLL_I2S0_MCK_SEL, "apll_i2s0_mck_sel",
+	    apll_i2s0_mck_parents, 0x320, 16, 1),
+	MUX(CLK_TOP_APLL_I2S1_MCK_SEL, "apll_i2s1_mck_sel",
+	    apll_i2s1_mck_parents, 0x320, 17, 1),
+	MUX(CLK_TOP_APLL_I2S2_MCK_SEL, "apll_i2s2_mck_sel",
+	    apll_i2s2_mck_parents, 0x320, 18, 1),
+	MUX(CLK_TOP_APLL_I2S3_MCK_SEL, "apll_i2s3_mck_sel",
+	    apll_i2s3_mck_parents, 0x320, 19, 1),
+	MUX(CLK_TOP_APLL_I2S4_MCK_SEL, "apll_i2s4_mck_sel",
+	    apll_i2s4_mck_parents, 0x320, 20, 1),
+	MUX(CLK_TOP_APLL_I2S5_MCK_SEL, "apll_i2s5_mck_sel",
+	    apll_i2s5_mck_parents, 0x320, 21, 1),
+	MUX(CLK_TOP_APLL_I2S6_MCK_SEL, "apll_i2s6_mck_sel",
+	    apll_i2s6_mck_parents, 0x320, 22, 1),
+	MUX(CLK_TOP_APLL_I2S7_MCK_SEL, "apll_i2s7_mck_sel",
+	    apll_i2s7_mck_parents, 0x320, 23, 1),
+	MUX(CLK_TOP_APLL_I2S8_MCK_SEL, "apll_i2s8_mck_sel",
+	    apll_i2s8_mck_parents, 0x320, 24, 1),
+	MUX(CLK_TOP_APLL_I2S9_MCK_SEL, "apll_i2s9_mck_sel",
+	    apll_i2s9_mck_parents, 0x320, 25, 1),
+	/* CLK_AUDDIV_2 */
+	DIV_GATE(CLK_TOP_APLL12_DIV0, "apll12_div0",
+		 "apll_i2s0_mck_sel", 0x320, 0, 0x328, 8, 0),
+	DIV_GATE(CLK_TOP_APLL12_DIV1, "apll12_div1",
+		 "apll_i2s1_mck_sel", 0x320, 1, 0x328, 8, 8),
+	DIV_GATE(CLK_TOP_APLL12_DIV2, "apll12_div2",
+		 "apll_i2s2_mck_sel", 0x320, 2, 0x328, 8, 16),
+	DIV_GATE(CLK_TOP_APLL12_DIV3, "apll12_div3",
+		 "apll_i2s3_mck_sel", 0x320, 3, 0x328, 8, 24),
+	/* CLK_AUDDIV_3 */
+	DIV_GATE(CLK_TOP_APLL12_DIV4, "apll12_div4",
+		 "apll_i2s4_mck_sel", 0x320, 4, 0x334, 8, 0),
+	DIV_GATE(CLK_TOP_APLL12_DIVB, "apll12_divb",
+		 "apll12_div4", 0x320, 5, 0x334, 8, 8),
+	DIV_GATE(CLK_TOP_APLL12_DIV5, "apll12_div5",
+		 "apll_i2s5_mck_sel", 0x320, 6, 0x334, 8, 16),
+	DIV_GATE(CLK_TOP_APLL12_DIV6, "apll12_div6",
+		 "apll_i2s6_mck_sel", 0x320, 7, 0x334, 8, 24),
+	/* CLK_AUDDIV_4 */
+	DIV_GATE(CLK_TOP_APLL12_DIV7, "apll12_div7",
+		 "apll_i2s7_mck_sel", 0x320, 8, 0x338, 8, 0),
+	DIV_GATE(CLK_TOP_APLL12_DIV8, "apll12_div8",
+		 "apll_i2s8_mck_sel", 0x320, 9, 0x338, 8, 8),
+	DIV_GATE(CLK_TOP_APLL12_DIV9, "apll12_div9",
+		 "apll_i2s9_mck_sel", 0x320, 10, 0x338, 8, 16),
+};
+
+static const struct mtk_clk_desc topck_desc = {
+	.factor_clks = top_divs,
+	.num_factor_clks = ARRAY_SIZE(top_divs),
+	.mux_clks = top_muxes,
+	.num_mux_clks = ARRAY_SIZE(top_muxes),
+	.composite_clks = top_composites,
+	.num_composite_clks = ARRAY_SIZE(top_composites),
+	.clk_lock = &mt6895_clk_lock,
+};
+
+static const struct of_device_id of_match_clk_mt6895_ck[] = {
+	{ .compatible = "mediatek,mt6895-topckgen", .data = &topck_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ck);
+
+static struct platform_driver clk_mt6895_topck_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-topck",
+		.of_match_table = of_match_clk_mt6895_ck,
+	},
+};
+module_platform_driver(clk_mt6895_topck_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 top clock generators driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


