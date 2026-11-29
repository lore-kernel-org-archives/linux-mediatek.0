Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26206606A324
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W9RNyPIQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LmXRcKnK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=; b=W9RNyPIQnZ/8ID
	wZBKhtmZNcfH0o8KXJcJ1sjGIse0M1qonFqVVqBdJklzd4wZPoPfOObxNz8136+XGr4ZFyQ/+bPW6
	LbshkB0A3i9dJ/Xq7WyGUMHYkdsOBCWxujFuyBHUT6GCDPt91nwpLUMTicVmvvK1FhEoTV3Or8rMA
	MRZCHiO2Wz9HKKPCyqZx/baj7a2cx6bzdVtmLk3LcKp43raUbJDvibcES/DEdQwEL20hye9XkdKVT
	Aaawv7Z8DPbgjBHqEGzg4x1qxQwqDb1MpZ9wjOXUn0kRbSasBy8A+YeDTYMI49OSjJrUJC7bAYFX2
	iNZyNcBxaXt2W1T6xIcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1C-00000001PlL-3ObB;
	Sun, 29 Nov 2026 01:47:54 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU16-00000001PhM-22rH
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:50 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso909327eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916867; x=1796521667; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
        b=LmXRcKnKK/CAyLdoH3CLe6HAJgBSWEDLmmPYsN/MAY0NH31a6U5ESNEicSHRpoBPdU
         OIp+9UZolJjwP8wELyDP03m5yAPmv9mOrd1swNUHnEWJ0qEWKczMikm9ofsbNBZ7yZe7
         Bk6vAfeQtVZIcLRjLo6RD+s7ISWiYmIh5PVV0Oswuv/EU9YAWdZfMC/77QgVSeHD3mKf
         H2bUvx/u2ix1le2LieSjbKqHcinbz2aNl/q38fjP7v1spvianIjEnNibfQVkOWtTaNAI
         KoHZdoE3Cfip8ct8mEaaTtBBdagZK4Da1Nf9Pp7LYQ3pYnEuoFq/7QY3e0toajlcdSup
         PyWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916867; x=1796521667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gxmafbuu1HN6FghIzZbRblt9LhXtDkdNPE+G9oqqajs=;
        b=W5BiKnZf9i4CqOFzdPsBW7/lSdjq7gJnsNLoAohbMhE7hVPShPzCltE84x0+kbx173
         wpaj1dl9Hv6rOMYdkTAXfUiupEoE7yJl8Pjf88MSofKTDxYn7FD2LUdPNyUsNYHqiTJo
         1B01083OOxm4U/++EpuppjAsDzx6EPn28fR8gJOhOsSHOqNqHrGKwsPzbQJuOV7lU4tQ
         xRZtvxzQV51pRIDjym2+GeXqnwAr/QuUrMv+IzfpDSQQ/sbzckQ937LoNrTWB5mGqoBm
         Nv7tXtnX9YCMcF+lb3qCYbEbFFJ+6gHCATdbf8KOPllKrOyTT59f/8lMYl29NeNWkqiw
         q2zw==
X-Forwarded-Encrypted: i=1; AL+hErFqAnUzR/v+wUEHbKKnSZBGlsQ9hf1wADMHFGaCycxv3JNTiQ98Eerz5IlkexN80x8Zs5FnpXFAC53eWgovWg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+0IXln5FACmex4Gp2ZUuIWd+Cz14g0oKx1+07j1CNALlxD3+84
	KNbRjtEKKaVpFw4vJPveoZ3hLPMKN9W4aHrel2S54O8zyiJ3bGY5BDup
X-Gm-Gg: AZFdTZcJIp3pCz54N1lRV+UrCetSrOisoxHCeF81fD836YcVCqdSG6Oy1GVDLNS/V9O
	zflppg37OOF7tg6vzTxTlAq067X8TgYEt7kG1TB/5wZxmkXi2cr1akmxM/9edKc0LT0qMzW/bLB
	pMGf+Ozs16NA1ffZUgh5c+QWX2a1c0xABKAwnfwUpT/a1aNw5Y3IDNIN2Q5JsXwqGBrF7is6iow
	PXTvfXFYTdB7RmNS8IzLMNCMFdbq7+dKVsdJVrihFlQ0A5vOW8BVdJK40jhs9pSS/5/0tJBJ2R/
	ivgUzSMdXsmS4nwnY0Bt2eQ1GBZjrvtykJY0w/T5DgpX/aEZ30ij377m82tFrBORo6dppJu5MUx
	ruH01IM4dYX4d9IcPpWNho6L8FWVuz2+SriYB0+Coe50Ks3lLg3uKCI77I9NOCkOMYr+VM9CspG
	esz+X7WlJWPe4bk4ZJgZ5s8LwXelQrA4Pla0JytXHpuD8fh4S8eRktyzWeLgF56SM95SHKI1yGh
	IWAXr3zUSzt1ZZdrerYEpEng7uZP74bfqAl7clNnbrszr3/RBD1wD4oZ//qP7oU0AkI03M6B7m9
	b2o/4lX0GYyFnJhaOsj1hf8lfq/9nfcd3cw/kYBMYQ==
X-Received: by 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr44314073eec.35.1795916867464;
        Sat, 28 Nov 2026 17:47:47 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:47 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 03/33] clk: mediatek: Drop unused shared_io flag
Date: Sun, 29 Nov 2026 10:47:15 +0900
Message-ID: <20261129014745.3375923-4-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174748_531985_D69DAD6C 
X-CRM114-Status: GOOD (  13.61  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No MediaTek clock driver sets shared_io in struct mtk_clk_desc.
Moreover, the of_iomap() path enabled by this flag lacked a
corresponding iounmap() on driver removal, which would cause a
resource leak if it were ever used.

Just drop this flag and its handling.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 17 +++++------------
 drivers/clk/mediatek/clk-mtk.h |  1 -
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 5d8bcd09c9b5..ab1adcb0085f 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -11,7 +11,6 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -497,27 +496,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
-		if (!mcd->shared_io)
-			base = devm_platform_ioremap_resource(pdev, 0);
-		else
-			base = of_iomap(node, 0);
+		base = devm_platform_ioremap_resource(pdev, 0);
 
-		if (IS_ERR_OR_NULL(base))
-			return IS_ERR(base) ? PTR_ERR(base) : -ENOMEM;
+		if (IS_ERR(base))
+			return PTR_ERR(base);
 	}
 
 
 	if (mcd->need_runtime_pm) {
 		r = devm_pm_runtime_enable(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 		/*
 		 * Do a pm_runtime_resume_and_get() to workaround a possible
 		 * deadlock between clk_register() and the genpd framework.
 		 */
 		r = pm_runtime_resume_and_get(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 	}
 
 	/* Calculate how many clk_hw_onecell_data entries to allocate */
@@ -667,9 +663,6 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 free_base:
 	if (mcd->need_runtime_pm)
 		pm_runtime_put(&pdev->dev);
-unmap_io:
-	if (mcd->shared_io && base)
-		iounmap(base);
 	return r;
 }
 
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..1628f073eb29 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -259,7 +259,6 @@ struct mtk_clk_desc {
 	size_t num_plls;
 	const struct mtk_clk_rst_desc *rst_desc;
 	spinlock_t *clk_lock;
-	bool shared_io;
 
 	int (*clk_notifier_func)(struct device *dev, struct clk *clk);
 	unsigned int mfg_clk_idx;
-- 
2.56.0


