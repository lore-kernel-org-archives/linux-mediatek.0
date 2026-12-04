Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180B1606A330
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 16:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W0iam2hK;
	dkim=temperror header.d=stu.xidian.edu.cn header.i=@stu.xidian.edu.cn header.a=rsa-sha256 header.s=dkim header.b=xRQvPodg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ag+Kx5FMWRWEPxsXX0g39bK1A6KIPcf7Ebg9cCQm2As=; b=W0iam2hKFt3xweaHVMBvo+Ps0V
	pu0+170yv2SWGCELNEj7lvLATnm8m/DNMniEGylKdEMOs00NMZpTdmzlVeZsj7Sebo7Zznwu6nfWM
	0W6xTI2MSG+75hzUUa9cid8bzGz9G9TzzZlhrWcJcaRz+g9NlPZyDXwBNXTnluYxOOJNk1UEAtgfJ
	jefiVBqqaPQzq+8ThM8nAK82sLR2fFF390SbG8lYrzlzma0cdJh3RPFD751llAO95rBkMOWY82FDd
	OAw54aWhB9xrHjRqfoopSjwayEDW1Blc1VkvpBYJYQhQ3uXGOZ6xK/iGnoIWR05DZmtE5w5tlleOe
	acSCikgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZW0D-00000000uNF-1BBh;
	Fri, 04 Dec 2026 16:19:17 +0000
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVze-00000000uJy-48Oe
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 16:19:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Ag+Kx5FMWR
	WEPxsXX0g39bK1A6KIPcf7Ebg9cCQm2As=; b=xRQvPodg6gW+CIInbH430mT/vv
	SKCONJAGgixHi3e/VjH935GyjgH8Ic39aIZwec9djSfqmuQFUklH9BHO6ofqg7T6
	tm7a+aZI5j/thLN7rH5iZxzoIaTLrXUSub8xaJ3jRpm9sncHxFwb+QlT90GAmAEC
	ZHmMCI/5FvPAasLrM=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDW2v3G5xJreT6NAg--.45170S2;
	Sat, 05 Dec 2026 00:18:14 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Kalle Valo <kvalo@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] wifi: mt7601u: handle out-of-order RX URB completion
Date: Sat,  5 Dec 2026 00:18:13 +0800
Message-Id: <20261204161813.17351-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BbQMCkDW2v3G5xJreT6NAg--.45170S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWrW5GrWDKFWDWF1UXr1DZFb_yoWrCFW7pF
	WDKayakFy8Xr1Dtw4xC3WxZ3W3Wa4fXr17GFZakw15Xry5Ar1Fqa4FqFWUAayDXasFkFy3
	tF1UtF45GrykZa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVWUMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr
	1UYxBIdaVFxhVjvjDU0xZFpf9x07bc-BiUUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sS2c0JawABsX
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_081902_972574_893B3D0B 
X-CRM114-Status: GOOD (  15.90  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RX queue assumes that URBs complete in the order they were submitted
and advances rx_q.end for every completion.  USB does not guarantee such
ordering.  In particular, a buffer that completes while the initial
submit loop is still running is resubmitted by the RX tasklet and can
then complete ahead of URBs that have not been submitted yet.

The completion no longer matches rx_q.e[rx_q.end] and the driver reports

  RX urb mismatch
  WARNING: ... at mt7601u_complete_rx

and drops the completion without resubmitting the buffer, so that RX
buffer is lost until the queue is torn down.

Store the queue context in each RX entry, record completion per entry
and advance rx_q.end only over the entries that have completed
contiguously.  Out-of-order completions are then processed in queue
order instead of being discarded, and the warning remains as a check
for duplicate completions.

Fixes: c869f77d6abb5 ("add mt7601u driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/net/wireless/mediatek/mt7601u/dma.c   | 32 +++++++++++++++----
 .../net/wireless/mediatek/mt7601u/mt7601u.h   |  2 ++
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/dma.c b/drivers/net/wireless/mediatek/mt7601u/dma.c
index 9a2e8b0511c7..ed6b243e7a9b 100644
--- a/drivers/net/wireless/mediatek/mt7601u/dma.c
+++ b/drivers/net/wireless/mediatek/mt7601u/dma.c
@@ -190,9 +190,12 @@ mt7601u_rx_get_pending_entry(struct mt7601u_dev *dev)
 
 static void mt7601u_complete_rx(struct urb *urb)
 {
-	struct mt7601u_dev *dev = urb->context;
-	struct mt7601u_rx_queue *q = &dev->rx_q;
+	struct mt7601u_dma_buf_rx *e = urb->context;
+	struct mt7601u_rx_queue *q = e->q;
+	struct mt7601u_dev *dev = q->dev;
+	unsigned int in_flight, pos;
 	unsigned long flags;
+	bool queued = false;
 
 	/* do no schedule rx tasklet if urb has been unlinked
 	 * or the device has been removed
@@ -212,14 +215,28 @@ static void mt7601u_complete_rx(struct urb *urb)
 	}
 
 	spin_lock_irqsave(&dev->rx_lock, flags);
-	if (WARN_ONCE(q->e[q->end].urb != urb, "RX urb mismatch"))
+
+	/* URBs do not necessarily complete in submission order.  Record the
+	 * completion on its own entry and only retire entries that have
+	 * completed contiguously.
+	 */
+	in_flight = q->entries - q->pending;
+	pos = (e - q->e + q->entries - q->end) % q->entries;
+	if (WARN_ONCE(pos >= in_flight, "RX urb mismatch"))
 		goto out;
 
-	q->end = (q->end + 1) % q->entries;
-	q->pending++;
-	tasklet_schedule(&dev->rx_tasklet);
+	e->done = true;
+	while (q->e[q->end].done) {
+		q->e[q->end].done = false;
+		q->end = (q->end + 1) % q->entries;
+		q->pending++;
+		queued = true;
+	}
 out:
 	spin_unlock_irqrestore(&dev->rx_lock, flags);
+
+	if (queued)
+		tasklet_schedule(&dev->rx_tasklet);
 }
 
 static void mt7601u_rx_tasklet(struct tasklet_struct *t)
@@ -406,7 +423,7 @@ static int mt7601u_submit_rx_buf(struct mt7601u_dev *dev,
 	pipe = usb_rcvbulkpipe(usb_dev, dev->in_eps[MT_EP_IN_PKT_RX]);
 
 	usb_fill_bulk_urb(e->urb, usb_dev, pipe, buf, MT_RX_URB_SIZE,
-			  mt7601u_complete_rx, dev);
+			  mt7601u_complete_rx, e);
 
 	trace_mt_submit_urb(dev, e->urb);
 	ret = usb_submit_urb(e->urb, gfp);
@@ -448,6 +465,7 @@ static int mt7601u_alloc_rx(struct mt7601u_dev *dev)
 	dev->rx_q.entries = N_RX_ENTRIES;
 
 	for (i = 0; i < N_RX_ENTRIES; i++) {
+		dev->rx_q.e[i].q = &dev->rx_q;
 		dev->rx_q.e[i].urb = usb_alloc_urb(0, GFP_KERNEL);
 		dev->rx_q.e[i].p = dev_alloc_pages(MT_RX_ORDER);
 
diff --git a/drivers/net/wireless/mediatek/mt7601u/mt7601u.h b/drivers/net/wireless/mediatek/mt7601u/mt7601u.h
index 118d43707853..4301cbb871a9 100644
--- a/drivers/net/wireless/mediatek/mt7601u/mt7601u.h
+++ b/drivers/net/wireless/mediatek/mt7601u/mt7601u.h
@@ -70,6 +70,8 @@ struct mt7601u_rx_queue {
 	struct mt7601u_dma_buf_rx {
 		struct urb *urb;
 		struct page *p;
+		struct mt7601u_rx_queue *q;
+		bool done;
 	} e[N_RX_ENTRIES];
 
 	unsigned int start;
-- 
2.34.1


