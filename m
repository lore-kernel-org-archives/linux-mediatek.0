Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522BA606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NR9Ji8zu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrzAaf/N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FRYjzvLDzKbHqUYjKubP3LIgKmG1p7zhBzcjIEpPDrY=; b=NR9Ji8zuCzUMCP
	6SQDzBhM+oqsFOLylnutO1a5xX7AUOUHCpsx5tohh3K59B4RqrZWQ4bC2Igcvuka3BHHa359yaeSW
	jr2xJtR76ON3KGcVmDCqrIa0Vz6IfSy0dgG9N2VxAWWqWV6UHhkj88ZRz7YThdavd3hWiik1nqhNe
	pmwrUF1nziI3nvji0WjdianiYex9D6VcgIxTLIs5nY3ImXMXuQb2ePe4ZF52pNICm62/wbI4P4uk1
	j+dnJY8+RXXL/bHb4ivskXGqQg3V95MWlPr4eFH/vKGKaw3SxLagFPS9nAebHiwO+IqCH1pU2JKAw
	0KiWnKLkafSZ2xlcdKlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplc-0000000H2n0-06Kx;
	Fri, 11 Dec 2026 01:49:48 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplZ-0000000H2lD-3O4s
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:47 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-170135e43c7so1194231c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953785; x=1797558585; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRYjzvLDzKbHqUYjKubP3LIgKmG1p7zhBzcjIEpPDrY=;
        b=hrzAaf/NU/34ut0QTLrxcNxYeLJx8qW57MpZfbdvbnrrlLTPq/7MOvtWbxNH+id4/n
         UJnZU7pdtNn9E8Cd3+Y3DvV4JURGqSWuJnVcEW2wKnmnu6/ceDXO8Nt7vaV5WfIjf/A3
         iz9EbhWgVVWhgFkYOcJdxkIarHphsht5bUvXufSafjS9it2rzlTX8posyMAXe5RemvDs
         dVGnrULoQBbkpeg5Q7wpyBOw+mp99ZvLfn5AaGiaTF8xih/nhRGdLEUlHAd4KGJKp8Ys
         Kvnl0cbloSTvQe3UfS6MCahwI1eDNdMJvsrwB7U3wI2wvV7rqBfyNF+o6Fh4T8J5k4/4
         U/UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953785; x=1797558585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FRYjzvLDzKbHqUYjKubP3LIgKmG1p7zhBzcjIEpPDrY=;
        b=mXS7ByCxjLTqRLkO5r+qQzodxuJJWPpFFFKb0VTB7I9yN1WSGBPyJ8eLOidxsdstBQ
         CdqLjrLAyZQuMHijrf3ycSxCcjWXgl1br8/OswE6H5i8vffP6Jl851RS7crzsXEr6ToW
         M2KxT15JwRxVyTJNQRp9atgRRyD2zyfMdgK6CFkecUrCOeNcwjabN2pucPherszLBEcK
         mxPnAmSzw5PO9c7WN/v0WsxbXmnLArnv7v26nFyAcmK5MH2LqzM9yefbbNhs/v+SkAWO
         w8b91FCrG2f5gzvfFvoSCCPp740Gpq8CxiPKpmCFS9Rc4o74WpK7KpkNxPJl/Wq5WwgI
         v2Eg==
X-Forwarded-Encrypted: i=1; AL+hErFex/PCeT4awdQpSUmwjaEjcOVSYXITah9dBluYVrjGCTcoZDaWA/3kfuhBtMp/EG67V/q7W66m55h2mUtoiw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9NbLo3r2sp0rLquJAp8RHl1ypXmdGjr7eLN8eUvQDEe16biQ/w
	Bt/x45t3Ocst1d1wMTQPpBBFXi9vvY6MrXSXlh+GwKGu04GMch0MB1JgfQQHCK8u
X-Gm-Gg: AZFdTZepUz6yuyXwjaJkVbFSwluMFb+deUQZIE9Syet0oPFb6qWfiwAD1hiUttCyFeD
	oea2jVQ4nXnA1H1xk9OoGzAlfEPUuysHflTHldiOEyHzpAIhyBMd5o7K/3ntR4Kt+XHS2oUAAgp
	aXKNAdv/TFwqBEzjCFgLYdPdVprw1oEtf6xqlSlZJwi9hdoHTXWcIZS9T9lFdlNIeumtqbM9zkM
	D4hHDAjbnb9bc8udoY6JkL2noWMecvTazrdE7XY9o3SqploHfXD9/EaQiBBirveMLckyVJXxdcz
	sq3ai0JdeWAOZCcZWIxcdKChneu/YLq84lJMSNYMbMYYPqh4if1JeAuN26BqXVlXDqJ0D3urf+Y
	slavX5q866/je0aJ4ElNCgX/MgyYKb0BYoAXNu9A9FegqGsxRv9PcTV22fwHrDB7vyKfyO/4Pj5
	XbMpN2ccyK/4k+ly3fECK4Fq6WIGCBl6jL5E5f5lYudv7DoM3vWY+a9TH2r84GLL4/dkebF9dkR
	6hrb55o7PK3ZWkl645Y5N8pberrM56ynbTe4F9wTeMrXprWELMRqEdHGI0EGk37SoNHRn1jAJZ1
	qtf/6fCpu3JThfirOnBGI6YcxOdwGw+ZHgFEHQ==
X-Received: by 2002:a05:701a:cc9a:10b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b614f32638mr1055252c88.39.1796953784851;
        Thu, 10 Dec 2026 17:49:44 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm428363c88.5.2026.12.10.17.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:44 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 1/2] wifi: mt76: mt7996: finish partial TX free batches
Date: Thu, 10 Dec 2026 17:49:36 -0800
Message-ID: <20261211014937.2958293-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014937.2958293-1-yyh94306@gmail.com>
References: <20261211014937.2958293-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174945_853632_AFCF55B8 
X-CRM114-Status: GOOD (  15.93  )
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

When mt7996_mac_tx_free() encounters a truncated TXFREE notification
after releasing one or more tokens, it returns immediately and skips
mt7996_mac_sta_poll(), mt76_set_tx_blocked(false), scheduling tx_worker,
and consuming skbs queued on free_list. That leaks the already-completed
skbs and can leave TX blocked.

In addition, mt7996_mac_tx_free() dereferences tx_free[0..1] without
checking the 8-byte fixed header length and only checks the start of
cur_info (and cur_info + 1 for v7 lookahead) rather than the full 4-byte
word. In mt7996_queue_rx_skb(), passing skb->data and skb->len directly
can read past skb_headlen(skb) on a fragmented TXFREE skb, while ignoring
a failed pskb_may_pull() and truncating to skb_headlen() would discard
completions in non-linear fragments and strand their TX tokens.

Validate the fixed header and every 4-byte word (including the v7
lookahead word), break out of the loop on truncation so the cleanup and
wakeup epilogue still runs, and keep the linear fast path when
pskb_may_pull(skb, skb->len) succeeds while falling back to
allocation-free skb_header_pointer() word reads on fragmented skbs if
linearization fails.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mac.c | 75 +++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 57 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e07..2e855a90 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -1385,10 +1385,35 @@ out:
 	mt76_put_txwi(mdev, t);
 }
 
+static bool
+mt7996_mac_tx_free_word(const void *data, int len, const struct sk_buff *skb,
+			unsigned int off, u32 *val)
+{
+	__le32 word;
+
+	if (len < 0 || off > (unsigned int)len ||
+	    (unsigned int)len - off < sizeof(word))
+		return false;
+
+	if (skb) {
+		const __le32 *ptr;
+
+		ptr = skb_header_pointer(skb, off, sizeof(word), &word);
+		if (!ptr)
+			return false;
+		*val = le32_to_cpu(*ptr);
+	} else {
+		memcpy(&word, (const u8 *)data + off, sizeof(word));
+		*val = le32_to_cpu(word);
+	}
+
+	return true;
+}
+
 static void
-mt7996_mac_tx_free(struct mt7996_dev *dev, void *data, int len)
+mt7996_mac_tx_free(struct mt7996_dev *dev, const void *data, int len,
+		   const struct sk_buff *skb)
 {
-	__le32 *tx_free = (__le32 *)data, *cur_info;
 	struct mt76_dev *mdev = &dev->mt76;
 	struct mt76_phy *phy2 = mdev->phys[MT_BAND1];
 	struct mt76_phy *phy3 = mdev->phys[MT_BAND2];
@@ -1396,12 +1421,17 @@ mt7996_mac_tx_free(struct mt7996_dev *dev, void *data, int len)
 	struct mt76_txwi_cache *txwi;
 	struct mt76_wcid *wcid = NULL;
 	LIST_HEAD(free_list);
-	struct sk_buff *skb, *tmp;
-	void *end = data + len;
+	struct sk_buff *free_skb, *tmp;
+	unsigned int off;
+	u32 hdr0, hdr1;
 	bool wake = false;
 	u16 total, count = 0;
 	u8 ver;
 
+	if (!mt7996_mac_tx_free_word(data, len, skb, 0, &hdr0) ||
+	    !mt7996_mac_tx_free_word(data, len, skb, sizeof(__le32), &hdr1))
+		return;
+
 	/* clean DMA queues and unmap buffers first */
 	mt76_queue_tx_cleanup(dev, dev->mphy.q_tx[MT_TXQ_PSD], false);
 	mt76_queue_tx_cleanup(dev, dev->mphy.q_tx[MT_TXQ_BE], false);
@@ -1414,21 +1444,21 @@ mt7996_mac_tx_free(struct mt7996_dev *dev, void *data, int len)
 		mt76_queue_tx_cleanup(dev, phy3->q_tx[MT_TXQ_BE], false);
 	}
 
-	ver = le32_get_bits(tx_free[1], MT_TXFREE1_VER);
+	ver = FIELD_GET(MT_TXFREE1_VER, hdr1);
 	if (WARN_ON_ONCE(ver < 5))
 		return;
 
-	total = le32_get_bits(tx_free[0], MT_TXFREE0_MSDU_CNT);
-	for (cur_info = &tx_free[2]; count < total; cur_info++) {
+	total = FIELD_GET(MT_TXFREE0_MSDU_CNT, hdr0);
+	for (off = 2 * sizeof(__le32); count < total; off += sizeof(__le32)) {
 		u32 msdu, info;
 		u8 i;
 
-		if (WARN_ON_ONCE((void *)cur_info >= end))
-			return;
+		if (WARN_ON_ONCE(!mt7996_mac_tx_free_word(data, len, skb,
+							  off, &info)))
+			break;
 		/* 1'b1: new wcid pair.
 		 * 1'b0: msdu_id with the same 'wcid pair' as above.
 		 */
-		info = le32_to_cpu(*cur_info);
 		if (info & MT_TXFREE_INFO_PAIR) {
 			struct ieee80211_sta *sta;
 			unsigned long valid_links;
@@ -1465,9 +1495,15 @@ mt7996_mac_tx_free(struct mt7996_dev *dev, void *data, int len)
 			}
 next:
 			/* ver 7 has a new DW with pair = 1, skip it */
-			if (ver == 7 && ((void *)(cur_info + 1) < end) &&
-			    (le32_to_cpu(*(cur_info + 1)) & MT_TXFREE_INFO_PAIR))
-				cur_info++;
+			if (ver == 7) {
+				u32 next_info;
+
+				if (mt7996_mac_tx_free_word(data, len, skb,
+							    off + sizeof(__le32),
+							    &next_info) &&
+				    (next_info & MT_TXFREE_INFO_PAIR))
+					off += sizeof(__le32);
+			}
 			continue;
 		} else if (info & MT_TXFREE_INFO_HEADER) {
 			u32 tx_retries = 0, tx_failed = 0, count;
@@ -1507,9 +1543,9 @@ next:
 
 	mt76_worker_schedule(&dev->mt76.tx_worker);
 
-	list_for_each_entry_safe(skb, tmp, &free_list, list) {
-		skb_list_del_init(skb);
-		napi_consume_skb(skb, 1);
+	list_for_each_entry_safe(free_skb, tmp, &free_list, list) {
+		skb_list_del_init(free_skb);
+		napi_consume_skb(free_skb, 1);
 	}
 }
 
@@ -1715,7 +1751,7 @@ bool mt7996_rx_check(struct mt76_dev *mdev, void *data, int len)
 
 	switch (type) {
 	case PKT_TYPE_TXRX_NOTIFY:
-		mt7996_mac_tx_free(dev, data, len);
+		mt7996_mac_tx_free(dev, data, len, NULL);
 		return false;
 	case PKT_TYPE_TXS:
 		for (rxd += MT_TXS_HDR_SIZE; rxd + MT_TXS_SIZE <= end; rxd += MT_TXS_SIZE)
@@ -1754,7 +1790,10 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 			break;
 		}
 
-		mt7996_mac_tx_free(dev, skb->data, skb->len);
+		if (pskb_may_pull(skb, skb->len))
+			mt7996_mac_tx_free(dev, skb->data, skb->len, NULL);
+		else
+			mt7996_mac_tx_free(dev, NULL, skb->len, skb);
 		napi_consume_skb(skb, 1);
 		break;
 	case PKT_TYPE_RX_EVENT:
-- 
2.43.0


