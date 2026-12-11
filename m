Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B26606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ata9ildT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMuhHt1D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WRmFj6d+MegWc8AoybkvezieAzORFICm5YLCEojafD0=; b=ata9ildTwuwSN1YQ2ua1sxjb8/
	b9Ms+8KgZYw9WLsMFm7kGl9i9kW2sKzrTWkktI2DYY5+MsnKwH/WI9/YpPnZq00qM4DfS9LoC1cXy
	skketkHp5BfSVsbuKg3JUA1L2u7C/cdTq3+XyvvI9IXkyJbHSh3fKWCo27dXQRfmOHp9m1ARSgu3k
	F4rTA/YT99B/uvDp8JL7c5KOjlvkBsbwp1FFMlNvSRTqRlpUUVDt1BdoxhE5l9979LjM17fC2HUpt
	LPL1rYG53Fs2uyYJNWvJSEdKXNXyvZf4+NVxSGGMK9JM+YMXeWFXVHQRjL9n4xlQQhcgT6983xSKz
	FVSCd5yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmW-0000000H3AX-0u4k;
	Fri, 11 Dec 2026 01:50:44 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmU-0000000H39z-1xPY
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:43 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-38699cf08dfso477308eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953842; x=1797558642; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WRmFj6d+MegWc8AoybkvezieAzORFICm5YLCEojafD0=;
        b=bMuhHt1DP0ZnhiFUHPS27uBNBzmbkylt3Se4hlMcH7pxJrQGa8e0t2rhOgdmxqjzt2
         fTHAXqNx31myu0UKnpWjw8q0oRqBXZWKrkvAMnLD4EK5Jt+BWPHPJznIASsepMBN5t9+
         +PpZvYCFVcEgIl3R4HA2yYcDtli9NQ1++47ukdYt2odechUp3UvpSkx5gVBuI8ZO6bh0
         gUxQsxD0u9X/FgQuhqPsSTeNQ1Ha3S7HCxjGouDiCHT1ox2BDLoqkfSlzfBeAVtPg1Kd
         V5YeJPUn+BusrODusdmfM/BRpNRcIpvpFSZK60JQfAzbYTIOR46KnUl2NWlL+gz34Nye
         8ejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953842; x=1797558642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WRmFj6d+MegWc8AoybkvezieAzORFICm5YLCEojafD0=;
        b=aHCbkialxztuyYGGlRKBfl9eexNaTbPQjMBCk/o3rcSkiEYSx490Akj4Xx7PFs34Yy
         jAFB7ANtomn64LbsE7D7BOFK6M1Z/kSOa1Escv0WAClC4jmhzqkvjAaC21+eUwkGSPOQ
         g2sI8Z0utSpqWLwHwoFvyfIROgu/2lU+Wac1Rp5dCgyu2KEToEIp4o1QVIRNY7lITVt8
         pHqVOvKWUxpiu4gmDf4Xo+iVW9jWUlXwCuVScm2tTTzU+ArQQsszLbv31xT95LcgjTOC
         j0cL/XdbXLhSe/u6Jeq+U4auDvr0A6XUTKZ2GC6/20oQs9WfsNN7MJJWviCZKzNdR4kb
         nzLA==
X-Forwarded-Encrypted: i=1; AL+hErGO8VV9W0HRS2em6zsT3F75uRMTfLfHg1p3YvYkcMxYDoIN1ubVQo7YR5RsPVWWuc0UQWrRen8g7MzKvU+KFQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGWH+ioRKDrjiQRNSui+FWSvw1pXtuF74sZRTL9pUQ1tnz+qw3z
	MzvrRbNQIGGlPNz/epj5t680vQBpazIJEBP8lwSPv6nfhwpQc2qJ1NRZ
X-Gm-Gg: AZFdTZcGleJShthAwveyM5V4z4kKqgxWKsI1Eg5AJNMHQiq39BcvEpnsZQshM+DPgGy
	vTHed1/GdxD7Mlamsbww4nLaEXWj/b5zN5BNwMlMjJN5j1SMF0C7Iq/nrAThzVTcL8ffZzbfkqy
	IwwHPV8chzjPzEc6TSVIKvGpfYc/vUvy6i25MXeeXDTLkaL0+urZsaLxxDVCPKLTx1iTMJgqusW
	GnyGJcLd845OBoNsAcHaOnhac0FKRZ+hCTnMvL2/socF6EvfPMymN44GP3ebi44V3g9cteCdjzV
	hbGXu5hR/KnSZBEa7SjsRPAjzD2spYeWD7Iy5SlUTB3GY6M4lY6SEZKjKiyFJkWBRu3rvBQkxA5
	w6h+SWPUG3pkyslGFb883liqzEZZNdwKdqivLR9PqNa55DueF0fdxnDmOMTwtPoR1gpaFpoUYjK
	yNnDz37dCiGW6b45aSWr0EXM24tXCOO9ByaRQlDDWoQsS7zn2JOZoZXa5MPAdFtE8lubU3t8ItQ
	0gSirwVk2mBwbGo0IrZHoeGUJNWx2IfNoKTkx7HEiICRG2GO2P9lPRS/XVTHPlCY1ZqvnRVtBFs
	brijX8leEOHfo7t6rXRKmGX2g3aQ/az5ACFwlkSYj++ZNxhH55I0tHmndQ==
X-Received: by 2002:a05:693c:3944:b0:387:4952:474c with SMTP id 5a478bee46e88-389e3642b5cmr1154737eec.21.1796953841587;
        Thu, 10 Dec 2026 17:50:41 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7798af3sm407908eec.21.2026.12.10.17.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:41 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: npu: mix NPU flow hash for RPS and gate on NPU RX queues
Date: Thu, 10 Dec 2026 17:50:36 -0800
Message-ID: <20261211015036.2960222-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175042_530901_FE1DB460 
X-CRM114-Status: UNSURE (   9.58  )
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

mt76_npu_check_ppe() passed the raw 16-bit NPU FOE entry index directly
to skb_set_hash() with PKT_HASH_TYPE_L4. Because RPS computes
reciprocal_scale(skb->hash, map->len) using the upper bits of a 32-bit
hash, any 16-bit value below 0x10000 always maps to the first CPU in
the configured RPS map. In addition, when the NPU reports the invalid
sentinel 0xffff, passing it to skb_set_hash() and
airoha_ppe_dev_check_skb() treats the sentinel as a valid hash and FOE
entry. Finally, mt7996_mac_fill_rx() called mt76_npu_check_ppe()
unconditionally for all 802.3 frames even on ordinary non-NPU DMA RX
queues whose descriptor info word is not an NPU FOE descriptor, which
would stamp a constant mixed L4 hash onto unrelated traffic and suppress
software flow hashing.

Only call mt76_npu_check_ppe() for NPU RX queues, return early on the
0xffff invalid FOE-ID sentinel, mix valid 16-bit FOE IDs with
jhash_1word() before calling skb_set_hash() so RPS distributes flows
across CPUs, and keep passing the unmixed hardware FOE ID to
airoha_ppe_dev_check_skb().

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mac.c | 3 ++-
 npu.c        | 6 +++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e07..2bd59537 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -717,7 +717,8 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		status->flag |= RX_FLAG_8023;
 		mt7996_wed_check_ppe(dev, &dev->mt76.q_rx[q], msta, skb,
 				     *info);
-		mt76_npu_check_ppe(&dev->mt76, skb, *info);
+		if (mt76_queue_is_npu_rx(&dev->mt76.q_rx[q]))
+			mt76_npu_check_ppe(&dev->mt76, skb, *info);
 	}
 
 	if (rxv && !(status->flag & RX_FLAG_8023)) {
diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index c5169352..52e91107 100644
--- a/drivers/net/wireless/mediatek/mt76/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/npu.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2025 AIROHA Inc
  * Author: Lorenzo Bianconi <lorenzo@kernel.org>
  */
+#include <linux/jhash.h>
 #include <linux/kernel.h>
 #include <net/flow_offload.h>
 #include <net/pkt_cls.h>
@@ -149,7 +150,10 @@ void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
 		goto out;
 
 	hash = FIELD_GET(NPU_RX_DMA_FOE_ID_MASK, info);
-	skb_set_hash(skb, hash, PKT_HASH_TYPE_L4);
+	if (hash == FIELD_MAX(NPU_RX_DMA_FOE_ID_MASK))
+		goto out;
+
+	skb_set_hash(skb, jhash_1word(hash, 0), PKT_HASH_TYPE_L4);
 
 	reason = FIELD_GET(NPU_RX_DMA_CRSN_MASK, info);
 	if (reason == PPE_CPU_REASON_HIT_UNBIND_RATE_REACHED) {
-- 
2.43.0


