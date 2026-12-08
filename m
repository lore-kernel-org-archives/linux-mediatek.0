Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D1A606A693
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 17:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zRsFXgix;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jExKavpC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=; b=zRsFXgixWXLT4b
	x0LodcW74hr+i9pTKof42GEqdK33/5xYSS3B4qDF/bUNjfaVHQ+l32Q0Q2xfYCFhyYUI5MhQWja8E
	NxnGZB4DWwjSDYOWXhLDkXiaF4v2Ix9BJw71MqwNyrKA3xnx0CFxbA2UAWAdgC8zSWXc5WDpspFdX
	Vho+GyGz/drwglGTz4g04QZYdQ+s+82gRmvxK1FHiyrPO1we3YeQpGJCJbV/PlFxH2T3BqXa0j6W0
	Dq4w0FBR1n6vdGtp8O3AQYIVQGzT8YUAChrb1aFzzhIU54Mzr8xsY3+mgGgOkjlkFJrVTqJoLNG9A
	eC6j8/fmfrGE3gNII7IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBb-00000009r23-40dl;
	Tue, 08 Dec 2026 17:41:07 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBQ-00000009qvD-1CKs
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 17:40:59 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f04bea9a93so880715ad.3
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 09:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751653; x=1797356453; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=jExKavpCD9oLv2HNBamzW5pAJm2eDbaYKUAjoN7ReOa9eEa2BwkYRwOBisW/4ShK7d
         hUnCwh4K31kj368Hf1/uGLxH9SiQVUF0/TZmobSd2yqxuuCLcwv62vkTnp/wUxnpdLQK
         WuRMpqtWGGwtRlwg4GRV5PKs+Ij4R+MVNmr9C2maKEiRu8KWSVc4pt4bleqBIK7dKWEo
         d7u8IHpEeXB720AtWfIZNV83mQ4eBek6FM9JC2nk5EjqspBcGUAmHrkOrqY/0PoP4Okb
         WJNuBwLElrEIs8HPBg7sl5jDYElL6ExEnkDWZVTmDAkpGh8szfOHW7cTf6/2kuR1YBYo
         9qBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751653; x=1797356453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=m3hcKcf7TYB4p9/tkiz98P7ZP/m0o6E08FoWDpbXOjQN1vBvrX7NAoMFkrRW/TAkrE
         VPjdLj4hTpKLfP7p0yeeLkuG7gLcjxjxPekEbHn5y+T/0ZxlcaIfjQKhUSAFryz4vvrD
         8BxLNSMytJXCY7xINsZ1CoQbC5MGI/G3aHhM3KKfhnJJqmSpvwkpCuI4QJrBl5jaaTv8
         ggDuPO9VQp5bUhu8rjI79HIN8v/65Y7/TnD5vZHB2QOP7s6m7pwmLfjsy9n1foj5bRij
         rslQtYl7UzVktxXZi7ABu2aNZogpv034E9rY5hjulngre46wnWrkIlxIbK2t2jEg1pOA
         JZcg==
X-Forwarded-Encrypted: i=1; AL+hErH7jl0h+kKU/Guqe3G5TRF7ja2H1dbuFkJ67VkkB6PsRWX949BhCbBSC98UAmxfmMlfJlV9r863327a4sk8Iw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGS38hOAHumTz7IHJLTAAhVI9CF0hcnvyicb08kzhDbHgLELXsw
	obClcXuCNXvfhZ5HKjb7fod3cZDb6T3wTXqrOhrUAab3AE6MtexCHkA=
X-Gm-Gg: AZFdTZfOSybd/Mtn/zcQk/ivf5gtQSF3HCGGlPaqKi1n1suMhCiMQvNnemFWk5xgH4L
	4tCyAATBZyg85Lew2X8TgREbvWuUdZsDA0VLOuhtT6+z0bcTUz678XpWe8ZGp3t40CNguKU38aV
	Jc5WxEMq2Y83eL8PyQGTLbFcqCTacqqNGwWR2SBPAiptIKTM2WJ7Pp14MW4+HN71vSpZBvnktm1
	ZoYTeAgvW38pFANLc8HTYXH+lnWWAYcBugp0+kr+nJngMWauntNcYo8kWtjSmFOeJjl5qeC9Axh
	141Ra2S3UI9c/Xlp1BagDGMAIqBbvQss0iR0V17Z1HQPnY9A+8cdxrUYZ9ayoJAU3mC0P6xTdm7
	mTCdTXIPCRxux/Xzo9O652/2UsZyoF8IGzbbTIqngH3iU1qHg93si4poMJk7oN3ZHTSsXssJif+
	l7ip+yiMYRbjxrYGY01py/kI5/prEDdHxyCrR69kpdLBNl+lGNzIZeVm0fadHPQiEQQH+D25cnp
	0XffNHJOXDswBxv3QJRNU0glozOdyXDLm7nljggqBqTNOU9RcHplcdm+06OQEo6xwEILHTY8PmQ
	+yhV6LcMuKmjY1WcsZGxRmQdMvi0jX0OlXayGqawzIwTIPFWogvQySl8yKf6xoeEe8c4
X-Received: by 2002:a17:903:41c2:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f1ba168915mr150176525ad.25.1796751653346;
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] dmaengine: mediatek: mtk-uart-apdma: Fix channel unregistration on remove
Date: Wed,  9 Dec 2026 01:40:45 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.1@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094057_035202_16990A2C 
X-CRM114-Status: GOOD (  13.75  )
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

mtk_uart_apdma_remove() calls mtk_uart_apdma_free(), which deletes every
channel from mtkd->ddev.channels, before dma_async_device_unregister(),
which finds the channels only by walking that list. The dma<N>chan<M>
channel devices are therefore never unregistered and their
chan_dev->chan pointers are never cleared. After root unbinds the driver
or removes the module, devres frees the channels while those devices
stay in sysfs, so any local user who reads their in_use, memcpy_count or
bytes_transferred attribute reads freed memory. The channel devices and
their per-CPU counters also leak, and a later bind that gets the same
dma_ida id fails with -EEXIST.

Unregister the DMA device before calling mtk_uart_apdma_free(), as the
probe error path already does, so that the core unregisters every
channel device while the channels are still on the list and still
allocated.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_ARCH_MEDIATEK=y CONFIG_SERIAL_8250_MT6577=y CONFIG_DMA_ENGINE=y CONFIG_DMA_OF=y CONFIG_MTK_UART_APDMA=m (object only, no new warnings).
Not runtime-tested.
Trigger: on MediaTek SoCs with the UART APDMA node (mt8183, mt8186, mt8192, mt8195 and others), root unbinds mtk-uart-apdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

Arina Kharlamova's UART APDMA patch fixes runtime PM accounting during
channel allocation. This patch changes driver removal.
https://lore.kernel.org/r/20261201-s2p-c03-v1-1-1db0d74a538c@mbzuai.ac.ae

 drivers/dma/mediatek/mtk-uart-apdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..d1d3a3a20fc1 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -579,10 +579,10 @@ static void mtk_uart_apdma_remove(struct platform_device *pdev)
 
 	of_dma_controller_free(pdev->dev.of_node);
 
-	mtk_uart_apdma_free(mtkd);
-
 	dma_async_device_unregister(&mtkd->ddev);
 
+	mtk_uart_apdma_free(mtkd);
+
 	pm_runtime_disable(&pdev->dev);
 }
 

