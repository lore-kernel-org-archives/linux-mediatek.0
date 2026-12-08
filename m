Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B43606A696
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 17:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=og+6c4Ec;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBE6K6wq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=; b=og+6c4Ecx582b7
	ULJnhpXiY0euGjHXD9AoRbffluzYOK+RSxVdnoh1PX4S9GNTeOdF9rLRMxJILNPLR678I4nLPt9gv
	dX83VmcDDxj6+NJDftQv1TyBp5vi5tYnGryotkvy1ryV7/yRvF5n28fI8mT0BGMJIEHIqzX9ucrJ3
	JDUI5r7NG2isoxfNPqeVFh0OTjUm6H2D7j1AHi2eXdy1G7GYATmrdAP+GkbEY6TXNBe9DLVN+FsI7
	FcEouAmNJqK4hlWsnnlZ5Ad/dhx2QY/OR0h+1s7obNY2fVcmaMsh9Ok02EawHhGGmTD9RKtyPb/kT
	MzgdrFV+neBxp7uMzSDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBc-00000009r2c-0lEK;
	Tue, 08 Dec 2026 17:41:08 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazBU-00000009qxH-0wHe
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 17:41:04 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f07a960666so979415ad.1
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 09:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751659; x=1797356459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=;
        b=MBE6K6wqRZw623F+0gC20zgDxE4/BtbXFvqJ1hfIW1q5WfbEy10vxZztC6aqQpCooW
         hYEeiD73gpecK6YYjOqGAeuL0XAcpaD/52l98vz6jYuC5NHc4cmU1NtvBnPRfuCnyd1Y
         QT3N3wULJxDmNZMmdOctwiPboWrrI6aQdWMNjc2CwpvO1urwS18WxNNwHnaGnBf8+HQ4
         2PNPpnxizpA63XTxcJsQ3xdN7692yZA14jWYRvYu9dtHKXOraA8tacvxkzFVjeojrsIr
         IKzoKRYnbK9HeXqhIX8SptP06aezCw5JVk9EQyqL96VnL0x/lpulrpKdl/47IfLDznPX
         mSrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751659; x=1797356459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QxXaCo2JFAC+ZJpB0t460oineWQ/0maGRlsApMAxZ0=;
        b=Yy9ywvOljClwxPHFmAIcvfgaMNPamgcb4ivJkpqCrBktV5jOJzBEa3FZTJ2k+pnVeY
         LvqCxYUZ92QNDvxdZXGUJYI4IndZfhD8U/walgLgHb1m5apqoEzGDmM2GtWbPVJVI3bD
         XjM9xJfFqzY83jdwF1Jpcmn6947U0W+6gzJls7gvGvGo2VXS9ijzJMtiuaiaKazEB1ds
         t5TdTiy9/PV1HPWahi4M54jbszGZQuNanadWcpU6w5551rDm/4mFwg2+5pe57QAFhg0u
         moi3f+o3EWKJ6DahHQwbg7t7ARmbgskTU24UE0p21vf1WNE3bAD9jMnb5JsVMf/5tIa8
         MWEQ==
X-Forwarded-Encrypted: i=1; AL+hErHUy8CorPMsg1ZmHvqOhxfT55yQ4HnUjYJobW4bzWoVNUV4P8QZZitCaXHABZJzdwl0pLQrtvdWnlRlX5aobQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG4PjIhB3wtyfoWN1Qej48pVAy79i6gnaEGZ5uiQdlh0y02l2hN
	Asq7yjQGFKflAkD8QSeslBifIqw0QR8wWzuXJcnV2rIXRo/8sbVCbHM=
X-Gm-Gg: AZFdTZest0oZsidF/7F6qX0O60MlcBFXvuWz57TZrmJ7PdCEUy5WJUqDuAr07KjOWKI
	4LEFOmUJSmp1YcyhJxqugTvENBr5CnDb7N862jWUiC6ol9OTEOiZU0H7kQOt7xJyCQSz6iamlvN
	G1Pcu+m0Z4omza/gK1sWgnoZP1BsuKGUZbo091s7O0lc3c9FAThLnPBkW330Zqva53BfQx4HiI2
	1fwPbSsr1/uqWqTSYx1cFa+VQ9bammZyzIjrLL2O9s6nXWnuRU0eW4b6hntNhOKNQV9CX4QJ62u
	J649bigHqZQYtMdifHYaLm7Xpua/3D5VzA77BfmPS84nKu9MhzcGmqREgpMtIafhpE35iMWffmm
	SAtgE1ZWorkLvpBVYXOEMPwDRvPZlQ5ko11mmhPLa0odtbSRTmyG+jcXjQUOnOZNHLpQ1+XbBVP
	TEJK3AHYn9Og42sEqafUo3JoWpI6hnrqvOIBH8q9zYptPcYRa+/btjt/0INZhYlomE6zhDTBd0f
	0BlP2fRuGoQPoYo+hVN81FtqNhnIrFd2slylNQ1dxkAg0JaaLnZjUf9KnR6wPjuh5sJlTonr8mL
	DB2e7NdPMg6MyTBd82ZBIuEX+zYN2W0j9xqtCmMPD7ZQ0ay65nIFsVn1xQCmHK0MoMXF
X-Received: by 2002:a17:903:2286:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f1ba139d5fmr180223315ad.14.1796751658979;
        Tue, 08 Dec 2026 09:40:58 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:58 -0800 (PST)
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
Subject: [PATCH 3/3] dmaengine: mediatek: hsdma: Fix channel unregistration on remove
Date: Wed,  9 Dec 2026 01:40:47 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.3@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094102_704201_EF6A9CAA 
X-CRM114-Status: GOOD (  13.55  )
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

mtk_hsdma_remove() deletes every virtual channel from hsdma->ddev.channels
and then calls dma_async_device_unregister(), which finds the channels
only by walking that list. The dma<N>chan<M> devices are therefore never
unregistered and their chan_dev->chan pointers are never cleared. After
root unbinds the driver or removes the module, devres frees the channel
array while those devices stay in sysfs, so any local user who reads
their in_use, memcpy_count or bytes_transferred attribute reads freed
memory. The channel devices and their per-CPU counters also leak, and a
later bind that gets the same dma_ida id fails with -EEXIST.

Leave the channels on the list, so that dma_async_device_unregister()
unregisters them before devres frees the array, and free the OF DMA
controller before that, as the probe error path does, so that no DT
lookup can reach a channel that is already unregistered.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: 548c4597e984 ("dmaengine: mediatek: Add MediaTek High-Speed DMA controller for MT7622 and MT7623 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_ARCH_MEDIATEK=y, CONFIG_DMA_ENGINE=y, CONFIG_DMA_OF=y, CONFIG_MTK_HSDMA=y (object only, no new warnings).
Not runtime-tested.
Trigger: on MT7622/MT7623, root unbinds mtk-hsdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

 drivers/dma/mediatek/mtk-hsdma.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-hsdma.c b/drivers/dma/mediatek/mtk-hsdma.c
index ad5883cf6165..a75b37db5cb8 100644
--- a/drivers/dma/mediatek/mtk-hsdma.c
+++ b/drivers/dma/mediatek/mtk-hsdma.c
@@ -1030,8 +1030,6 @@ static void mtk_hsdma_remove(struct platform_device *pdev)
 	/* Kill VC task */
 	for (i = 0; i < hsdma->dma_requests; i++) {
 		vc = &hsdma->vc[i];
-
-		list_del(&vc->vc.chan.device_node);
 		tasklet_kill(&vc->vc.task);
 	}
 
@@ -1044,8 +1042,8 @@ static void mtk_hsdma_remove(struct platform_device *pdev)
 	/* Disable hardware */
 	mtk_hsdma_hw_deinit(hsdma);
 
-	dma_async_device_unregister(&hsdma->ddev);
 	of_dma_controller_free(pdev->dev.of_node);
+	dma_async_device_unregister(&hsdma->ddev);
 }
 
 static struct platform_driver mtk_hsdma_driver = {

