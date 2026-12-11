Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2F6606A325
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j9h84pxH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yx6zAetu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zmuMjnO3qSxuUzxeD2wJPdEtqQIMNY0jeyKOzvgesqo=; b=j9h84pxHwka8zSbVD0UUlggaom
	uEhuX29y6o5SthVD0nsFJMUpp4/i0RvfrJ1U8xeWJy9vdqiXH7j+1tI/J3LQ+h3/Rmzqzj5AREMiT
	i1GL4LEz60GQb2AjY0isPkgip38Tcb8IUCa0Fd0IIrFesOtvAceZ9pAq7Vvni7unM42DyxAJGz5BW
	0YoK58rQ4/Z0RDiN5umfXasn7nU/pRgv9Pvhr2Rj4p+DaZR4IByyyZUvpnmbCeHeTgqOVLBIIwmbB
	JywP06L3rbGOwBLOV0rPFqbGl7JcWd7Wjk5KGp7+h0sYAFERi6igsk+tqNm3aMsdlNjN7YJ0VsKPp
	VIyRBB5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmR-0000000H393-0hr0;
	Fri, 11 Dec 2026 01:50:39 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmO-0000000H389-41vd
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:38 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-170135e43c7so1195294c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953836; x=1797558636; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmuMjnO3qSxuUzxeD2wJPdEtqQIMNY0jeyKOzvgesqo=;
        b=yx6zAetu+DKF1Fc/kQq2N8NPoBRwjZSnBl/R5mdSH5zrQBPqQt4vpGhzAtEGAelgGg
         bbR9E13LxHkk32SstQI9uOSH9ahO2RvT3NX24MJQk4abpCiPxqvWzQEGsesC4RY87HJJ
         pEV63QyobyiEO5gNJhbr4+O+9kXG5UHS4DXomdPsO5EPUKmDOjk10qDknEGBmh85mbuT
         U6/4AVxvzIXOXf+WbGr5sYGipDA4OF0E8tUkmCiAbWxnm8qCU02PWedYZmHfy3Vsygyj
         BzBBBACN4xJ0+8QtvfEtaFAUlKBf2ay+KyR60uXVkSvQ7s5l7giu/i8meJnVVCdwDwdD
         X4dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953836; x=1797558636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmuMjnO3qSxuUzxeD2wJPdEtqQIMNY0jeyKOzvgesqo=;
        b=o3UOFasdtvnb0qB5LPRjgzms/AUp/rxI7TTkZhzQ6mOZdgbOK0MVgh/32rEw4SnoGO
         JjI2TT81txFJEghJ+iWl+CMG9cnYrsRuoLCRI1GF6WkQ+nA0qouMvxD+XgK4LGBrUQOL
         xqwpw/y3SnEX79YvdHIkvsXDM6H+hUCR19w8QlhCqk3yCHZ0BEpAHvGobw2KS8P1o3en
         vQMCcOdVQjzkytEJejSJZj2jZOIobWX0jSt1NF+s1eMrky2Z0DOXqxHU85SgxFR9lTOm
         FUfRqNRUl8CS5AxaTNyOyuqxfK4AnY478iT37X0IbkzXhoAyLAEvGT1Fk+SIB3Qoz2O7
         HUtQ==
X-Forwarded-Encrypted: i=1; AL+hErGz63tsVrecDUSrKcwtpDhC+ZEdUHefm/Fvh0RpeYA9L3ui4BzDvT7LndR8FojytxVkxooWPd1LRlGXsZN1gA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+MvTWzANmCkZiCDTNcqQXQH7P1ln9ONzFpK4/MmUtUtQvP8AB9
	y53lbQ+8d+/qYtaXqWbC4lKPLSw8b0XJPmZ214fuL8S2H010T84taliB
X-Gm-Gg: AZFdTZcYNTanKvo1joIcOLHIudMa0zw5ZrOanv9i5L7gW/877eVTHNQIN97/v7Zxoh7
	6gUoYTxnq6ycbwamyw4Q+hIqtoqVGqsc1Zmyn2Uyf3Lzl9PRxzpRgnRiX0C6eCU+TiCSovRC62t
	qyQecLuoaRwD4cbl3dX0wDedLQOoUU0ArQwW+cLcNOjSgNhscpYJLvpxB4SwZf6OOAUiBn5aUx2
	ehzJSVeRbdWNUcL1TzVs6QP2RboaXtiAFbKcMMoaS+KFt2D90K+zFIs0xf/tl/5pGryS8PIaBJI
	UaA3yIgS7WzDDNBOshXbT9jEV43ntWiSWXxJzZk1xWzesT0dPPx3yvfSbff9jumBRPJ3Q0ay8cH
	1P4jyYIkmtXogqrn+Ik61xGPfh92YSMgeX2cRzJQrCHei6irevsPtfNzXMuH950H3eAbDGQDu+0
	po4eOScRogvajl0RM+XHFbR6k7SKVClSIVrKmjti5da7E/KGmKKP9uA79gPGMWzr9vtXTKFZbO+
	sSCgkbMAOlCpv6l3QWd+pzfMp2GBosqoS9YJvPIpBRNXM4zvxGWe+w4qQ9IFoUaR0QsjwH06GMK
	RXgs2ztU55W4CJoidLrBruM29j1FV8X23Ixv
X-Received: by 2002:a05:7023:c9c2:20b0:1b5:f556:f17e with SMTP id a92af1059eb24-1b614d92090mr1099970c88.1.1796953836177;
        Thu, 10 Dec 2026 17:50:36 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c098ecsm398941c88.7.2026.12.10.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:35 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: dma: reject TX frames exceeding NPU descriptor length field
Date: Thu, 10 Dec 2026 17:50:31 -0800
Message-ID: <20261211015031.2960071-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175037_006001_E90C40A2 
X-CRM114-Status: UNSURE (   7.04  )
X-CRM114-Notice: Please train this message.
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

NPU TX descriptors encode the buffer length in a 13-bit field
(NPU_TX_DMA_DESC_LEN_MASK, max 8191 bytes). Larger frames silently
truncate in FIELD_PREP(), corrupting the transmitted length.

mt76_dma_tx_queue_skb() already linearizes NPU skbs via skb_linearize()
earlier in the function, so after mt76_insert_hdr_pad() skb_headlen(skb)
equals skb->len. Reject frames whose padded skb->len exceeds
FIELD_MAX(NPU_TX_DMA_DESC_LEN_MASK) with -EMSGSIZE before DMA mapping
when NPU offload is active.

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 6 ++++++
 1 file changed, 6 insertions(+)
diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index f5203f39..3091400c 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -703,6 +703,12 @@ mt76_dma_tx_queue_skb(struct mt76_phy *phy, struct mt76_queue *q,
 	if (dev->drv->drv_flags & MT_DRV_TX_ALIGNED4_SKBS)
 		mt76_insert_hdr_pad(skb);
 
+	if (mt76_npu_device_active(dev) &&
+	    skb->len > FIELD_MAX(NPU_TX_DMA_DESC_LEN_MASK)) {
+		ret = -EMSGSIZE;
+		goto free;
+	}
+
 	len = skb_headlen(skb);
 	addr = dma_map_single(dev->dma_dev, skb->data, len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(dev->dma_dev, addr)))
-- 
2.43.0


