Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE7E606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 13:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nEPAT2WG;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxcLzQeV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TiXKBKuGq2wI0WeFxTjLwnMOQsGTaBgPRtivoKULlE0=; b=nEPAT2WGQEPEZUXLPM6bGvGXAy
	47wtYMaCOVnx4kRqELXLKLshxjgxz1Zhf5+U1XUmxuBwMbg28iTSW6AjBN1TjJuGmgHPplj8bS5tE
	EUc/141Syd5UzhFrGM+CV9ZFR9eAqgNeW/13RN6p1VOSAgUI4uPKBJ7G8cLDkyYx6mS4orYy06NsP
	9NACoWnc2MMmgx+fajeE0/k4TpSOAeWwZqVgeokU/D/JQJDDvpFn4tFKTJCZlDAg0ZGvd3zyL3Y5C
	v7CBDcx7gv4/G4AX3y4h59YVczCoFe5uPdp4SyiGsxZT4pIrQsetEPcEIa4RzLZvCoQgW7czE47GW
	pgCzf1Bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavD1-000000094Si-0D51;
	Tue, 08 Dec 2026 13:26:19 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavCc-000000094OB-1v1n
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 13:26:02 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so528671a91.0
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 05:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736334; x=1797341134; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TiXKBKuGq2wI0WeFxTjLwnMOQsGTaBgPRtivoKULlE0=;
        b=SxcLzQeVvC+BVHnjYu27WSZTJOo3KvlKAo+taUxdJcNYaAnsQOoXRlBHzUecST6uV+
         aUenKp5HbC4boLTh9ml3RN1N0oqlF0aeW05uUa/c62lZO8IVQC1LCQkTZw1eQ8I/U8UR
         OYRTHVuwaJDt5Uqo0gdu4puO35a4puBvq1yBCK4aVsLxGmplEjfim1i2vqXFGyVV5W+W
         AKQdKF64uIpd+LZ+f3+rwD96igq6j2ZbFEP4C8zu/AIXSstul9rHexQvn9Z3ke+6S5wy
         uK8A18do78rxY7oLIGZ8HyIEbA4DDZ4AdkIqiB6PzMII0oV2Ttdkg9tevTrRDXwcrQco
         5vBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736334; x=1797341134;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TiXKBKuGq2wI0WeFxTjLwnMOQsGTaBgPRtivoKULlE0=;
        b=my6/CeZpr/LYYLOGO41GUJQCmafyiscn8iJuwEWdJ2qMY9oNtp4ri1fEG0s9yBafqi
         F2fTd1XaS1VKAd8g++xO8AMUpSFhaJKS52HDZwt1cHwLdVaLQH8eKJpSWjJMfx938JKL
         l+1TQ96G9nuvY6u7jvVsclDH2vkWnEVyqAdC4LbldE+/TuQdm146RldAHBLyZ1bwvh0t
         KqDBK9up10A9NxyrIYQ/oCBqpVS9fB3g8ITcAVESMx9L4CkFJzF7GYcnm6qVOCgn+Fcc
         7A83iuYXNbRJ/9R5ZOd10VLbLGabtB1NvGNpgtEenyIOXyS5iv9+hhS1UxHqx3pxzF6D
         roNA==
X-Forwarded-Encrypted: i=1; AL+hErEu6FLy/JtxKZEihNBOeJlkm0qtYtW/SHVxt2z0BFTr5iRTyogcvfLUMKtF9pVLykHYaCID82wyCZ8doRZ6sw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEwTTB6OdFRUpw9GFumLR+VK7cXB6TdM1xUBZTf08CKoWZ3/djr
	bcItsl2P/eEM/TzNQkOSlyuRS3tCLfgEJ9UQHNt6/GRJL6TQiITUN4Z7
X-Gm-Gg: AZFdTZfEfYPf6NErfS/Bz95bHHrFeelcFxGjN7Au9y6yg1QZwPSflijB2JSF1J3VRF3
	BxwQK6+vb9TqlH7iudEoK8wDfPnxYGEwMNbEQYMeJ0GTq510oBw/eH/66MlzZuSmThonbM7v8yG
	GZYQn/RyoafriOO+0Pk3ptxW5mR7aWbCkhJOPUPxxwC6/cYqMl+s6+PUh9Hhd+5+TWOINv4smkS
	OBwqqCd5k6eDOY75qdVdFxxE5Cj3z8J/cGxi22QFKJUlyqsIVyXLHIUdSwgjao/AqRwgJKwed4g
	5rB1DgIXgRX7rZiXgQ+XUYOnU7r0SHi8S/bXN19p1J2rpArdPEmrFGTskLrbyjk1mi6Hy5IVUij
	NZ4Zb9KEhKdpp6kBFCz+F0VlWnYhlxV57SlVZYWTgvPlK4wDlXVZz8fpm7agv8Ya71V6qTDDJfH
	6ScbgMDp1KiklpWXKhNubpDPdmJU8OKRwmdbHaMpE4lmxBxB8aPUmWKLww2Hq2jaFzm5Bg2bj99
	4OxS8F/suiukpbV6+4zZN5yUfEbXa149k0CjTWqtqG97frhmA5GDESekHhzjQFD1kOmX/Qi7FaW
	r02nOIVhsOOhNNpGJeqSXwNhVXIVkyFjJWoF6QXQsVdvcXc/6C3yWpn1NTwfFj5Kbg==
X-Received: by 2002:a17:90b:2b8b:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b84bd48f5bmr1680573a91.18.1796736333715;
        Tue, 08 Dec 2026 05:25:33 -0800 (PST)
Received: from [192.168.67.146] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d740sm4360349a91.6.2026.12.08.05.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:25:33 -0800 (PST)
From: Zhi-Jun You <hujy652@gmail.com>
Date: Tue, 08 Dec 2026 21:25:21 +0800
Subject: [PATCH net v3] net: ethernet: mtk_wed: fix double free with
 mtk_wed_free_rx_buffer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPyw7CIBBFf6VhLQaGPqIr/8O4oDC0GFsMtETT9
 N8t6KJbl3cy58ydhQT0FgM5FwvxGG2wbtyCOBRE9XLskFq9ZQIMas55RbWb2wcaj0hVKWSNTDF
 ensgGPD0a+8qyKxlxIrfvMMztHdWUNGnNeDfQqfcod2ZW/sw0qyOnnKKRFQioGwbm0g3SPo7KD
 UnR2zA5/86tI8/3/takchF2LDT75yJsqGKq1kJL0VawR9d1/QCU8xsnOgEAAA==
X-Change-ID: 20261115-doublefree-c43a6e0c0149
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sujuan Chen <sujuan.chen@mediatek.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Zhi-Jun You <hujy652@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796736332; l=3071;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=ouoP6ToQhjrpzUUo8p6yeolkwf5YRwDNO0kzN6u6+hg=;
 b=rg5OmfLXdkGB2ZbXPKOOLE9CdNT/I60ptt7iERY5K3g4vZprXiMVKuMFkNsSeIksvRw88BL7U
 ZIAd3oZMwcGBNvGUVWg7sRIkJb1tDA7eXOfSkMXGC0vj3/lQYirOQM1
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_052554_586227_B8F90B2A 
X-CRM114-Status: GOOD (  12.01  )
X-Spam-Score: -1.8 (-)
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

mtk_wed_free_rx_buffer and mtk_wed_hwrro_free_buffer leave
rx_buf_ring.desc, hw_rro.desc and hw_rro.pages set.

On v3 hardware, this would lead to double free because
mtk_wed_hwrro_free_buffer is called twice and the NULL checks are
bypassed.

On v2 hardware, a failed mt7915_dma_start follow by unbind would also
lead to double free.

Fix this by cleaning up dangling pointer of rx_buf_ring.desc, hw_rro.pages
and hw_rro.desc.
Also remove the duplicated mtk_wed_hwrro_free_buffer call.

Fixes: b08134c6e109 ("net: ethernet: mtk_wed: add mtk_wed_rx_reset routine")
Fixes: 1543b8ff02f0 ("net: ethernet: mtk_wed: add wed 3.0 reset support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/map/216156
Cc: stable@vger.kernel.org
Signed-off-by: Zhi-Jun You <hujy652@gmail.com>
---
Changes in v3:
- Update commit message
- Add anoter fix tag
- Link to v2: https://patch.msgid.link/20261127-doublefree-v2-1-c0c6d3da3b52@gmail.com
---
Changes in v2:
- set dev->rx_buf_ring.desc, dev->hw_rro.pages and dev->hw_rro.desc
  to NULL after freeing
- update commit message
- link to v1: https://patch.msgid.link/20261104-double-free-v1-1-efa52326702f@gmail.com

To: Felix Fietkau <nbd@nbd.name>
To: Lorenzo Bianconi <lorenzo@kernel.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Sujuan Chen <sujuan.chen@mediatek.com>
Cc: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
---
 drivers/net/ethernet/mediatek/mtk_wed.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
index 0bae25247798..0f215dd3d2d4 100644
--- a/drivers/net/ethernet/mediatek/mtk_wed.c
+++ b/drivers/net/ethernet/mediatek/mtk_wed.c
@@ -880,9 +880,11 @@ mtk_wed_hwrro_free_buffer(struct mtk_wed_device *dev)
 
 	dma_free_coherent(dev->hw->dev, dev->hw_rro.size * sizeof(*desc),
 			  desc, dev->hw_rro.desc_phys);
+	dev->hw_rro.desc = NULL;
 
 free_pagelist:
 	kfree(page_list);
+	dev->hw_rro.pages = NULL;
 }
 
 static void
@@ -896,6 +898,7 @@ mtk_wed_free_rx_buffer(struct mtk_wed_device *dev)
 	dev->wlan.release_rx_buf(dev);
 	dma_free_coherent(dev->hw->dev, dev->rx_buf_ring.size * sizeof(*desc),
 			  desc, dev->rx_buf_ring.desc_phys);
+	dev->rx_buf_ring.desc = NULL;
 
 	mtk_wed_hwrro_free_buffer(dev);
 }
@@ -1722,7 +1725,6 @@ mtk_wed_rx_reset(struct mtk_wed_device *dev)
 				   false);
 	}
 	mtk_wed_free_rx_buffer(dev);
-	mtk_wed_hwrro_free_buffer(dev);
 
 	return 0;
 }

---
base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
change-id: 20261115-doublefree-c43a6e0c0149

Best regards,
--  
Zhi-Jun You <hujy652@gmail.com>


