Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21CF606A330
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 02:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D6XtxqHL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQQmrRZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3d0mtP0+alwxxIzatRXJLJJXxs9ccgTXOCDm4qYejZ0=; b=D6XtxqHLnFcveiyUSY7BmfBjQW
	IDxQMUVpb+EO9sITG9JwNj0rwBBmlo9kugAv/4qdjzeeHiWt0zFmw66yLPtGYy/Z1SzNwTIX+xVD9
	9pVF6u7KF1EptB800f6/WeFPftqW2T6RyOdrztPBva+sidBjHvrEtNRBmyGJ2gLcqg2S9egosou7R
	qGiFXakah1W26jeNaUt/Zylbfcqv8aZsxrn4ipYMHdNHMf489shFYNgAcHD1bohFeYbm0tPh4M8jG
	Pk0w7koapnu5A7uyPXUaQwaZVIYweDLdhfkqKuZ4DDak5kmgf/PAvOZ7uPXljNpIOgyOEwcMl5AdK
	JN7iQjmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfvs-00000001vZ4-24Eg;
	Sat, 05 Dec 2026 02:55:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfvq-00000001vWe-07Gy;
	Sat, 05 Dec 2026 02:55:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B31F411EA;
	Sat,  5 Dec 2026 02:55:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796439325;
	b=PKH7d7a+iKTn8DVbZpRBfgb/7a2fjT1RvnUbDd/LDtgyuhf69nmbeUUWi1od2SfOjUrD
	 2Vg7nBvzb7IZq66BLYhhePKjXQCwVcnts2t4/X8W7CXkoi45SnkRqEVVJe0MRJuWJrYe5
	 nhPtskqyzgG0fAW5stowxzk57yZZFrNfDyJK40BTP9YX1gU0YfOVUYliQo6BXajl9/2Ja
	 39m/j75TAEtSrV8HKm+kUVuXlp4yuXUPTi8MYMlxvILVfODu5AJPp4LvDMeSp36PwFvCD
	 biWBjRaYWi1HtYoyb82hSq3N3Kv95vu+AaSv01+K+nsqMoDO9FQvgM4s+2UJqAEadPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796439325;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3d0mtP0+alwxxIzatRXJLJJXxs9ccgTXOCDm4qYejZ0=;
	b=M68ZvcqI+YXYvWu3lbCRkf2v2q2v6cZdmdzfhUoJjavyQqLrNjl4SsYi0FP2Pyzn9WqK
	 AYp4aVKZGy1kG39vgfjAIC29VlWIqQbgukMSmR/ugi40N6ydD9jo7arjFPFhNHf4gg8p6
	 HmgUmyORlKncNupUiDCUS6OD9YZRfHksyj8F5sH26oPh6w9lo1LLkA8Bi6+XIj7cQGaP/
	 /SAUWYV/kvw2mhMrTg8AqLTvoOQei1PMudlXeZY3umRs5ooasDKOgyQ+7cYC9wOw2euLc
	 30+ckpAtmjFLd8FhiIwCgNz48jdTGsIC28tTTaLKYocqU/1P9NClctENjGkLbsXj5rQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CDB341F0092B;
	Sat,  5 Dec 2026 02:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439325;
	bh=3d0mtP0+alwxxIzatRXJLJJXxs9ccgTXOCDm4qYejZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=dQQmrRZBgTUTyGm84FwXGWHqIFwnMIbRawkf6TsEK6r4axTBwcErSOkDt1a2lzpwk
	 CV7HnRoqNz/cBpNJ/LAdmbCxMJ8cwKEifKISfwkcVaWRQ2wPL14E92TbNq/Ep5FX1b
	 wjCEZkPxosyqR/kOWkYXnLmT1PdqfIUSj0+NWrfR3SYlGp01tA0muhE+uSbH6BpnE5
	 Qz82J26FB13NQ1tmdIbZqBmOP+IFngFVwL0vasanqqme7NepvQts/hvkqF0oatQJX1
	 2IrL7Z+qKPrcHGmGPnw9h3SuEG/CMEClTyBKX/6h+cirKFBbnD7k6vgTKd2AtH+QE7
	 IwlCvYVOFIrQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E81650159;
	Sat,  5 Dec 2026 02:55:23 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/3] soc: mediatek: mtk-pmic-pwrap: Skip WDT source and
 init on arbiter SoCs
Date: Sat, 05 Dec 2026 02:55:24 +0000
Message-Id: <20261205025522.1434-3-iasnezhkov@gmail.com>
In-Reply-To: <20261205025522.1434-1-iasnezhkov@gmail.com>
References: <20261205025522.1434-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796439322; l=3425;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=Ai+xpWlL4EHZt0zuWs6H4kQk9fX5kQ/epsnZ3wmfVps=;
 b=D3fUhpBhcLs1wiIRvE65WnZRxj/yie9YLI5BFXBQkcNNwriDTgsFtdwZ0rz11ZZ4kvnvRz7MX
 p8zH6rUzc7UA+ylchj6Xm/Kb3Y9fVVUu1JiJzyRazT8MywAlwYfgv6F
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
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
Reply-To: iasnezhkov@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ilia Snezhkov <iasnezhkov@gmail.com>

Commit 9d498d0b4043 ("soc: mediatek: pwrap: add arbiter capability")
added PWRAP_CAP_ARB for PMIF-SPI arbiter SoCs (MT6873, MT8195, and the
upcoming MT6789), where the bootloader already initializes the wrapper
and the watchdog registers (PWRAP_WDT_UNIT, PWRAP_WDT_SRC_EN, and
PWRAP_WDT_SRC_EN_1) are absent from the per-SoC register tables.

However, pwrap_probe() only guarded PWRAP_WDT_UNIT with
!HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB), leaving the write to
PWRAP_WDT_SRC_EN unconditional. Because PWRAP_WDT_SRC_EN is omitted
from the static const int regs[] tables on arbiter SoCs, it defaults to
0, so that write lands at offset 0x0 (PWRAP_INIT_DONE2) and overwrites
it with wdt_src (0xffffffff) on every probe. Similarly, falling into
pwrap_init() on PWRAP_CAP_ARB SoCs would write legacy non-arbiter
registers whose offsets also default to 0x0.

Extend the !HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB) guard in
pwrap_probe() to cover PWRAP_WDT_SRC_EN and the cold pwrap_init()
fallback, and move the PWRAP_CAP_WDT_SRC1-gated PWRAP_WDT_SRC_EN_1
write into the same block for consistency.

Fixes: 9d498d0b4043 ("soc: mediatek: pwrap: add arbiter capability")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes since v6:
- Clarified in the commit message that only PWRAP_WDT_SRC_EN was written
  unconditionally while PWRAP_WDT_SRC_EN_1 was already gated by
  PWRAP_CAP_WDT_SRC1 and is moved inside the !PWRAP_CAP_ARB block for
  consistency (per Sashiko AI review).

Added in v3. Drafted with an AI coding assistant.

 drivers/soc/mediatek/mtk-pmic-wrap.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/soc/mediatek/mtk-pmic-wrap.c b/drivers/soc/mediatek/mtk-pmic-wrap.c
index 11f6f30..bdc0f90 100644
--- a/drivers/soc/mediatek/mtk-pmic-wrap.c
+++ b/drivers/soc/mediatek/mtk-pmic-wrap.c
@@ -2553,7 +2553,8 @@ static int pwrap_probe(struct platform_device *pdev)
 	 * The PMIC could already be initialized by the bootloader.
 	 * Skip initialization here in this case.
 	 */
-	if (!pwrap_readl(wrp, PWRAP_INIT_DONE2)) {
+	if (!HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB) &&
+	    !pwrap_readl(wrp, PWRAP_INIT_DONE2)) {
 		ret = pwrap_init(wrp);
 		if (ret)
 			return dev_err_probe(wrp->dev, ret, "init failed\n");
@@ -2571,16 +2572,18 @@ static int pwrap_probe(struct platform_device *pdev)
 				     "initialization isn't finished\n");
 
 	/* Initialize watchdog, may not be done by the bootloader */
-	if (!HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB))
+	if (!HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB)) {
 		pwrap_writel(wrp, 0xf, PWRAP_WDT_UNIT);
 
-	/*
-	 * Since STAUPD was not used on mt8173 platform,
-	 * so STAUPD of WDT_SRC which should be turned off
-	 */
-	pwrap_writel(wrp, wrp->master->wdt_src, PWRAP_WDT_SRC_EN);
-	if (HAS_CAP(wrp->master->caps, PWRAP_CAP_WDT_SRC1))
-		pwrap_writel(wrp, wrp->master->wdt_src, PWRAP_WDT_SRC_EN_1);
+		/*
+		 * Since STAUPD was not used on mt8173 platform,
+		 * so STAUPD of WDT_SRC which should be turned off
+		 */
+		pwrap_writel(wrp, wrp->master->wdt_src, PWRAP_WDT_SRC_EN);
+		if (HAS_CAP(wrp->master->caps, PWRAP_CAP_WDT_SRC1))
+			pwrap_writel(wrp, wrp->master->wdt_src,
+				     PWRAP_WDT_SRC_EN_1);
+	}
 
 	if (HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB))
 		pwrap_writel(wrp, 0x3, PWRAP_TIMER_EN);
-- 
2.54.0 (Apple Git-157)



