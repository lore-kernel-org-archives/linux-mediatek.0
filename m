Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EBE606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 02:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L8btL4KE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esgIlZ2w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=P6HG5PWTuGnqq85QJ59Q8ujclXLmLl1UOwg9vZLe7nU=; b=L8btL4KEky5BWttYFcGmSg+VNx
	y9q4a4KmUFf3Eh/hZ4QnvbXxalFH6jiHHqnVWoV+/JT2vjksxMDddjBCCfoPHRkMQwKz82aVqO+1U
	oiaGYFAZrW4hmnGjPXBgxc6IuM7EyXrLWOW8Gd2igLas04tr+438aS50DG7AHjdOu4OQ7LVYWFtal
	+4Io0lvu2EEewt7+7Ihd701btyS5TBzbY/lhTpJjjz2rw8gMhVTAZhg6SdIL9hKylkdSjNagK2ubH
	0rZ+AebxmfT2DxDR8mLWtTKTid714pyBOGTsLxv84Cqu8/j4CNqt66VavzXDKzLZa2E7Rvnl1ZpIs
	dsC2n+HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUK-0000000FvTs-3ce2;
	Fri, 25 Dec 2026 02:57:00 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUH-0000000FvTW-3mR6
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 02:56:59 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4141932eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 18:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167417; x=1798772217; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6HG5PWTuGnqq85QJ59Q8ujclXLmLl1UOwg9vZLe7nU=;
        b=esgIlZ2wfkhO/jg7fR7UnaLPH4lKPK9ZY2Kby71gI1wiE/XxqNK3iaqorJJuv93rXn
         Re8xLVwGpWpGYbxbfnzs/lK6vRkXCNyCkk7brwMp+dfFLBYoEcVVuQ+XSlL8IbiyG4dI
         L2aDhztLtLcljctLZSX8o23n9W6Rq1YY6Kfa22xCEQOhWEX8jZy3uU4s2wJ5Gvg36THr
         7xkS4vPD5qarTvOgrCgDZtuxYgR8T1FSaLKRE/gmE+wmvlZTPxzRkqXZzFzauBGm+blj
         pdG3N21/A8zxsoiBVxRq5+Hu0ZIQRD99bAn/BVBkwYXHU5FQ3NrIxQRiWIgxA2EA/CtB
         kqtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167417; x=1798772217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6HG5PWTuGnqq85QJ59Q8ujclXLmLl1UOwg9vZLe7nU=;
        b=QG4q3zw+6JWA0O91j1l7KxNswEBjBcHRIqd04Hnaw6i9eGSMpR8Y44LGogZeCKmPYK
         VAzxKBkEN0BBymg2DHvkKs8ovUTSlXXndM+9+QE+B5qWbjX7otcYvz38wHDrC9BjFtN3
         11xi6ExpNkbCYjwMJnzw1+phdDZt0BmcpoyaHaPItNksKjIRdA0Ran1Koqg7o2WkvASD
         M5/PWXnLoEEPTn0GJv4Zx0H+T5g6ZYHyCRHbQKQ/kFwTMrdh9C1jRaLGO7uBwlZ5DHAT
         Am2ElkBORwvXEv7GfIS03VAd2N51P/WlFjl65iVo4bhRG2NKyhzdZdEvunHep4A8n9RD
         6+mQ==
X-Forwarded-Encrypted: i=1; AL+hErHLPe6r1gyAOa572ryZ+Knd/fAkZwPmOht0TPS9wdzRznxh3YEKG+yoIwNGVdxUer8TrAU6xegajmTGj7iuGg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHbsBoRsrZv/+h8+gpnANtJtGBGAJPwK7PaxV95TRcOadAB//72
	4Lailmo9TO3sHGaCDSeWwa+yU13V/pI/5FlT63//v6JP03wj0J/PtyUc
X-Gm-Gg: AZFdTZeFbd5N0c3znfWZ440DKRb+wUUT36MpIrVuLilliqtbLTnQ6fTaL6GlhkEMebD
	OSaLEKAJEuxYYPSdmD7T7Qbarouklm4ezXHsTkGxjB5dx2+x9D2/Rpmp+z8wv3jVvzomvW2Wf7m
	rur2D7p3nfmu0fFAYXw0GErMKV307eg6D38Vv+dK6GT32GVoT6IFm94AvVkruUnl43vD28IERx1
	Oec0DL5QkQtD/l1vb5/rMNNj0n8y1kU0M//NvAhq2flrh52ZJAlDvM1TyO0HSpeRBdX8FbAvZgu
	d/kN8ZPL65y+/OADas7uSpS41EKpuQaelC7AAzMve2/A6Oj8KGsJkS228mkCvHemuA+h6m/+pzl
	86fZmCh5FqSJJXx2DxUOKRllf8urvVPVkeBr3WMvg1RoA47cdbfHj6pExMamG5QFXXOXqOSVXmX
	kbyylsI6R1Y/+vIXc9GgMjjiIvwn1qIJmgWrGUm1ev4TtoTGaosQOVzOD3ZTVTHn9iizLPqg8WW
	2Q1LMWrulN5Z04uBiDzIKKbNNKVXfzVdZyD7czIY5XbdzkN5zWyNErkf3P+de5AP2/qh31CPX2F
	Jt4CR3sRCsRiDp9b/6sBIBz8f4Oyx7nxKhCaCq23HdIUYnuvCpuMD94=
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr15440157eec.20.1798167416778;
        Thu, 24 Dec 2026 18:56:56 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm9838338eec.7.2026.12.24.18.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:56:56 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: npu: validate RX fragment lengths and charge drops
Date: Thu, 24 Dec 2026 18:56:45 -0800
Message-ID: <20261225025645.102649-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_185658_458799_63B5C81F 
X-CRM114-Status: GOOD (  13.47  )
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

NPU_RX_DMA_DESC_CUR_LEN_MASK is 14 bits wide (up to 16383 bytes), which
exceeds SKB_WITH_OVERHEAD(q->buf_size) (the DMA length posted into
e->dma_len[0] by mt76_npu_fill_rx_queue()). Because
mt76_npu_rx_process_entry() passes len directly to __skb_put() and
skb_add_rx_frag() without validation, a zero-length or oversized
descriptor can corrupt skb_shared_info or attach out-of-bounds page
fragments. In addition, the existing nr_frags >= ARRAY_SIZE(shinfo->frags)
branch neither recycles e->buf nor discards the partial skb.

Validate each fragment length against [1, SKB_WITH_OVERHEAD(q->buf_size)]
and route both invalid lengths and nr_frags overflow through the same
whole-packet discard path: free any partial q->rx_head, recycle every
remaining descriptor of that multi-descriptor packet (including across
NAPI polls, encoded by q->pending && !q->rx_head and cleared
unconditionally in mt76_npu_queue_cleanup()), and return -EINVAL (leaving
mt76_npu_fill_rx_queue() in mt76_npu_rx_poll() to replenish descriptors
and advance dma_idx).

In mt76_npu_rx_poll(), charge completed -EINVAL drops against the NAPI
budget and continue polling so completed packets behind a dropped frame
are not left waiting for another interrupt.

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/npu.c | 34 ++++++++++++++++++++----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index 65b1575..903a566 100644
--- a/drivers/net/wireless/mediatek/mt76/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/npu.c
@@ -67,8 +67,8 @@ void mt76_npu_queue_cleanup(struct mt76_dev *dev, struct mt76_queue *q)
 	if (q->rx_head) {
 		dev_kfree_skb(q->rx_head);
 		q->rx_head = NULL;
-		q->pending = 0;
 	}
+	q->pending = 0;
 	spin_unlock_bh(&q->lock);
 }
 
@@ -78,13 +78,16 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 	enum mt76_rxq_id qid = napi - dev->napi;
 	struct mt76_queue *q = &dev->q_rx[qid];
 	struct airoha_npu_rx_dma_desc *desc = (void *)q->desc;
+	int max_len = SKB_WITH_OVERHEAD(q->buf_size);
 	int nframes, ret = 0;
 	struct sk_buff *skb;
 	u32 info = 0;
+	bool drop;
 
 	spin_lock_bh(&q->lock);
 
 	nframes = q->pending;
+	drop = nframes && !q->rx_head;
 	do {
 		struct mt76_queue_entry *e = &q->entry[q->tail];
 		u32 ctrl = READ_ONCE(desc[q->tail].ctrl);
@@ -104,7 +107,7 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 
 		dma_rmb();
 		len = FIELD_GET(NPU_RX_DMA_DESC_CUR_LEN_MASK, ctrl);
-		info = desc[q->tail].info;
+		info = READ_ONCE(desc[q->tail].info);
 		if (nframes == q->pending && !nframes) {
 			nframes = FIELD_GET(NPU_RX_DMA_PKT_COUNT_MASK, info);
 			nframes = max_t(int, nframes, 1);
@@ -114,7 +117,17 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 					e->dma_len[0],
 					page_pool_get_dma_dir(q->page_pool));
 
-		if (!q->rx_head) {
+		if (drop || !len || len > max_len) {
+			if (!drop) {
+				dev_warn_ratelimited(dev->dev,
+						     "invalid NPU RX fragment length %d (max %d)\n",
+						     len, max_len);
+				dev_kfree_skb(q->rx_head);
+				q->rx_head = NULL;
+				drop = true;
+			}
+			mt76_put_page_pool_buf(e->buf, false);
+		} else if (!q->rx_head) {
 			q->rx_head = napi_build_skb(e->buf, q->buf_size);
 			if (!q->rx_head) {
 				ret = -ENOMEM;
@@ -129,10 +142,16 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 			struct page *page = virt_to_head_page(e->buf);
 			int nr_frags = shinfo->nr_frags;
 
-			if (nr_frags < ARRAY_SIZE(shinfo->frags))
+			if (nr_frags < ARRAY_SIZE(shinfo->frags)) {
 				skb_add_rx_frag(q->rx_head, nr_frags, page,
 						e->buf - page_address(page),
 						len, q->buf_size);
+			} else {
+				dev_kfree_skb(q->rx_head);
+				q->rx_head = NULL;
+				drop = true;
+				mt76_put_page_pool_buf(e->buf, false);
+			}
 		}
 
 		q->tail = (q->tail + 1) % q->ndesc;
@@ -145,6 +164,9 @@ static int mt76_npu_rx_process_entry(struct napi_struct *napi)
 
 	spin_unlock_bh(&q->lock);
 
+	if (drop)
+		return -EINVAL;
+
 	dev->drv->rx_skb(dev, qid, skb, &info);
 	mt76_rx_poll_complete(dev, qid, napi);
 
@@ -200,7 +222,9 @@ static int mt76_npu_rx_poll(struct napi_struct *napi, int budget)
 		goto out;
 
 	while (done < budget) {
-		if (mt76_npu_rx_process_entry(napi))
+		int err = mt76_npu_rx_process_entry(napi);
+
+		if (err && err != -EINVAL)
 			break;
 		done++;
 	}
-- 
2.43.0


