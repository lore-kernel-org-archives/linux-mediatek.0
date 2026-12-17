Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72BD606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KPUB5vse;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZiwSrJI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/sAAGmElI2scVmKVRphpyIhkNWzm40X3MrCy1k+IbZo=; b=KPUB5vsefVsr7apT0e+5A/sKL2
	L3BaT+wAvlC3Nx5BM/BKlTE9y8KeN9rRkfkf/ZZTNRK5l2ZSjxnG/MaXrpQDgkZ1YEe51U6GIHn6a
	8UaKse7nz63riy4gyLD6N6fVrNOrwVYBnvCkoAYvXsuPxPjRT4qsytLwxQw0Keli5xQNEyLSYU7Zo
	KY7wzZlJt1DJZTm8H1eVMy0n8I5r2Ap0wYKxgrldRI8wWB45GgHTAc2dqCvvh4iLYBexudIv6SKN3
	sn2J5ukMOheKvjLruOL7WahP1/Uj/BZ3coTzT92d4XDAPLhW/Q7FMC+qu/9l5tdwr3gFMqDALYl9r
	vVaV7PSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6rg-0000000G40E-1h1q;
	Thu, 17 Dec 2026 08:29:28 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6re-0000000G3zK-0yRr
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 08:29:27 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-3282db206d3so1282103eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 00:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496165; x=1798100965; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sAAGmElI2scVmKVRphpyIhkNWzm40X3MrCy1k+IbZo=;
        b=eZiwSrJIUx2QnfnjZ6Mbk086LEBjZT1CkT4sP06qPUeHoVdnEl6202Xmjq8Q60zi0V
         6yXjn6J+U8TakFjCE1tc3Xh6F0Byaz/1KY79pEmjXrTrS97ie5RNUmkXD+Iz04zq8ZMn
         B50Fc2S9EDT4UQlGsIa5qpWyaio7JOPpA3BjIAQ8DJDH/xrP0GuU7uQNLj9j0C2SfL5V
         QOPIerTokJaRfTHP/XgYsY8K+lm35XVHStqY6wugfVTjg0F4t3XJA71BflVJMlW/npU9
         6QmX0kAcudRjSLY2ZXR5Z59JnctDmxu72RgVfKKl62TYXWK0smS779wA2rmlR/EHfXy9
         pAWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496165; x=1798100965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sAAGmElI2scVmKVRphpyIhkNWzm40X3MrCy1k+IbZo=;
        b=DFfkx2ynQZ5WIVrwUbLeiVTrEZUl7NQ9/ppJwHbx0FGMiKm8YhW1gAZnaWlPxiN1cQ
         JHnJFJNNAYuYdEZRi0wkDed114IFhOuDcI/ewJFSqskCi1DNxFlvZ3YalIFZ5JhCrGYn
         qenWZnaa49cDXnjzuUc0m+BV5vpDhPwuKfg+TjBMYIlGd5u/p692kR/xBbzC44++bDSI
         Rb7Cii+OvZwExhp2THFu00KhvM8iUO9ga6TEsSQdCbEAJoP4CdiQb/dOIs6qkMVrWC+u
         LCOnCOsJlqwhYNuI/OmsC7basdbQaVMRpM8fuEMr+qG6hB2736aTT3c8o639rUcAqFLC
         /SfQ==
X-Forwarded-Encrypted: i=1; AL+hErG8IoF4PxK62UMlCYGDtXxejXcL3i0VTF0pVVDf2mtl6PIR+b9U1aJJU6LJ/Qr57SID6kIXSI/atyLQI1Ny9A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEt1HpmtinrR+HqSoGgNn4cwJ5dljTUuVxsVoHC4LCCX2DMHN7v
	JpF/5/X4ZolksqCIhGlGfxLZ4ukam4DHqM8JEFibY45heupVmLIlDpJC
X-Gm-Gg: AZFdTZcAm7bYxGzZxjE8DrH1W1aTG5IT4IWvMT9kAdwpYpeGzklxgudDxN3sucG7bHQ
	/ia4s4hm4R5qcsUQFbhQWl4/Xi4JnSXCKsQlG4VTy8iT/nLVtbKzRk3fLIxQx0gjyRHFDvFXKO2
	BJECRX6RfDoIisMi+jDKrzbWEbLmd/zBPx+ujUEOBqWDtlnuo2u3ExOOQAAQ0gEOvbHvxYeIDqR
	XwayLjsF3xRBVHCVbijI7wklJYcRMhVeQaoHhRjQRUxrfSm2vjFd6BWB2qQE0D0+Hzvc4mo+ytX
	fytIZ3zy8UOq6Ks0qPtk04Nm1KZN6QwfjrxiTN23cVvlkJYr/l9ttp17XM3xOm43Fzz//0sdOcQ
	KbOQSc8d/kPkaYwOo5igaM+/2ZS5av6wAXghNtF7bOlbUcmnq2PWxXp2jVdWG4PMPXpPLE/1qpi
	rH5frBD5HgWxrPVZeJIxGg30VjC/RmEOejh8DnoLfY9ifZ1897x73fHxq4LBDR2TcX3VMqNyrj/
	uBsXxsb/kyU+tzhM91RR7qaitBp6F+a1XW8qbyWD0jIsnm8GD7IE/KYSjoiiehccGLEWyFCEm8n
	sENeFXax8quzcJyjdTv2V9J+YG2IvyRVkKG/28t+KEl6Whnc65dZ1lc=
X-Received: by 2002:a05:7300:a2c5:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38a725f2b25mr1345724eec.19.1797496165084;
        Thu, 17 Dec 2026 00:29:25 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm20687729eec.9.2026.12.17.00.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:29:24 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Zhi-Jun You <hujy652@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next v2] wifi: mt76: npu: mix NPU flow hash for RPS and gate on NPU RX queues
Date: Thu, 17 Dec 2026 00:29:19 -0800
Message-ID: <20261217082919.738837-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_002926_275545_95E77799 
X-CRM114-Status: GOOD (  11.53  )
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
ordinary RPS maps. In addition, when the NPU reports the invalid
sentinel 0xffff, passing it to skb_set_hash() and
airoha_ppe_dev_check_skb() treats the sentinel as a valid hash and FOE
entry. Finally, mt7996_mac_fill_rx() called mt76_npu_check_ppe()
unconditionally for all 802.3 frames even on ordinary non-NPU DMA RX
queues whose descriptor info word is not an NPU FOE descriptor, which
can stamp a bogus L4 hash onto unrelated traffic and suppress software
flow hashing.

Pass the RX queue to mt76_npu_check_ppe() and return early for non-NPU
RX queues (matching the WED PPE helpers), return early on the 0xffff
invalid FOE-ID sentinel, mix valid 16-bit FOE IDs with jhash_1word()
before calling skb_set_hash() so RPS distributes flows across CPUs, and
keep passing the unmixed hardware FOE ID to airoha_ppe_dev_check_skb().

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76.h       |  5 +++--
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c |  2 +-
 drivers/net/wireless/mediatek/mt76/npu.c        | 12 ++++++++----
 3 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 8f804a40..af2cff42 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1805,8 +1805,8 @@ int mt76_testmode_set_state(struct mt76_phy *phy, enum mt76_testmode_state state
 int mt76_testmode_alloc_skb(struct mt76_phy *phy, u32 len);
 
 #ifdef CONFIG_MT76_NPU
-void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
-			u32 info);
+void mt76_npu_check_ppe(struct mt76_dev *dev, struct mt76_queue *q,
+			struct sk_buff *skb, u32 info);
 int mt76_npu_dma_add_buf(struct mt76_phy *phy, struct mt76_queue *q,
 			 struct sk_buff *skb, struct mt76_queue_buf *buf,
 			 void *txwi_ptr);
@@ -1826,6 +1826,7 @@ int mt76_npu_send_txrx_addr(struct mt76_dev *dev, int ifindex,
 			    u32 o_status_addr, u32 o_count_addr);
 #else
 static inline void mt76_npu_check_ppe(struct mt76_dev *dev,
+				      struct mt76_queue *q,
 				      struct sk_buff *skb, u32 info)
 {
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e07..ae16b5ab 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -717,7 +717,7 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		status->flag |= RX_FLAG_8023;
 		mt7996_wed_check_ppe(dev, &dev->mt76.q_rx[q], msta, skb,
 				     *info);
-		mt76_npu_check_ppe(&dev->mt76, skb, *info);
+		mt76_npu_check_ppe(&dev->mt76, &dev->mt76.q_rx[q], skb, *info);
 	}
 
 	if (rxv && !(status->flag & RX_FLAG_8023)) {
diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index c5169352..ceb2cf5c 100644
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
@@ -133,13 +134,13 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 	return 0;
 }
 
-void mt76_npu_check_ppe(struct mt76_dev *dev, struct sk_buff *skb,
-			u32 info)
+void mt76_npu_check_ppe(struct mt76_dev *dev, struct mt76_queue *q,
+			struct sk_buff *skb, u32 info)
 {
 	struct airoha_ppe_dev *ppe_dev;
 	u16 reason, hash;
 
-	if (!mt76_npu_device_active(dev))
+	if (!mt76_queue_is_npu_rx(q) || !mt76_npu_device_active(dev))
 		return;
 
 	rcu_read_lock();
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


