Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C8A606A321
	for <linux-mediatek@archiver.kernel.org>; Sun,  6 Dec 2026 16:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b6k+jdFI;
	dkim=temperror header.d=stu.xidian.edu.cn header.i=@stu.xidian.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Cmtwg+NK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+Jwzwd2rrT9ijTBDJS0ATHF3+7kp1uvTIS37Kra/1dc=; b=b6k+jdFIJrMU0H
	HPCXMmEm1gYJaif+Em2lQAHLjNac0q5pBHY74pyAPB04qlHvvniJU0+7fyNvz7qzeL7l53iNa5y72
	+T74olkKEbZIADUbDnv3p2jqQflK+mOMwYKYRXXIL9OCYhnRAVGdvLitnvnBtt4OO+fqCFp1LC/nH
	nwMO7uGcN5bScc1OzPsrthk5AkBOOW8CTxiLmMwwHixlOaeXi/p3CxQIP/O6YF60NG6C2uR+9TSRS
	hkrY9mcGlhzsciB03BuyfEiAZw9VgZKJKRTRYzT6MXHeqSOyA61pjUcGuwm384D/S8Aw9Wy41PmTH
	t2Yd4PkfxfWetEOUxwEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaEuy-00000003joW-0z9q;
	Sun, 06 Dec 2026 16:16:52 +0000
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaEus-00000003jnl-2P1q
	for linux-mediatek@lists.infradead.org;
	Sun, 06 Dec 2026 16:16:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=+Jwzwd2rrT9ijTBDJS0ATHF3+7kp1uvTIS
	37Kra/1dc=; b=Cmtwg+NK/KopqPUPEa6dQDmNJnU478q630RiGCtzP4UG6dzdbY
	4DkNq4LU+9J71AO0kaYT+3r3WnFFMdF+rgVaBIviQVPpWUfJTfVNo2IgEI5ayvcq
	VTlts1nvrKk4FA94LNyqvxSPu67WEho7uYGZ/asgRB6FJYGEmml4nhxz4=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDW+5FfihVrG2EAAA--.455S2;
	Mon, 07 Dec 2026 00:16:32 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Kalle Valo <kvalo@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] wifi: mt7601u: serialise RX URB submission
Date: Mon,  7 Dec 2026 00:16:31 +0800
Message-Id: <20261206161631.18081-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204161813.17351-1-25031212351@stu.xidian.edu.cn>
References: <20261204161813.17351-1-25031212351@stu.xidian.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: BbQMCkDW+5FfihVrG2EAAA--.455S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWF17AF18Xw1fZFyUCFWktFb_yoW5GF1UpF
	Z0ga4akFykXFn7KwsrAr1xAwn5Aas3Jry7WFWrtw1rA3s8JrnY9a45tFWUJaykJas2kFya
	qFWUtFsxCry5uaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUs8nYUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgUTD2sVd14IBQACsD
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_081647_503238_99968FAF 
X-CRM114-Status: GOOD (  12.89  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7601u_submit_rx() submits the RX buffers without holding dev->rx_lock,
so the completion handler can run while the queue is only partially
submitted.  A buffer that completes that early is resubmitted by the RX
tasklet ahead of the buffers that have not been submitted yet, and its
next completion no longer matches rx_q.end:

  RX urb mismatch
  WARNING: ... at mt7601u_complete_rx

The completion is then dropped and the buffer is not resubmitted.

Submit the buffers under dev->rx_lock, as mt76u_submit_rx_buffers() does,
so that no completion is processed until the whole queue is submitted and
the URB order on the endpoint matches the queue order.  Submissions are
made with GFP_ATOMIC while the lock is held.

Fixes: c869f77d6abb5 ("add mt7601u driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
Changes in v2:
 - Serialise the initial submission instead of adding per-entry completion
   accounting.  The accounting fixed the warning but could delay a buffer
   behind up to 15 later completions and deliver its frame out of order.
---
 drivers/net/wireless/mediatek/mt7601u/dma.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/dma.c b/drivers/net/wireless/mediatek/mt7601u/dma.c
index 9a2e8b0511c7..1c8ddb8d9351 100644
--- a/drivers/net/wireless/mediatek/mt7601u/dma.c
+++ b/drivers/net/wireless/mediatek/mt7601u/dma.c
@@ -418,15 +418,23 @@ static int mt7601u_submit_rx_buf(struct mt7601u_dev *dev,
 
 static int mt7601u_submit_rx(struct mt7601u_dev *dev)
 {
-	int i, ret;
+	unsigned long flags;
+	int i, ret = 0;
 
+	/* Hold off completion handling until all buffers are submitted,
+	 * otherwise a buffer that completes early is resubmitted by the RX
+	 * tasklet ahead of the buffers that are not submitted yet and the
+	 * completion order no longer matches the queue order.
+	 */
+	spin_lock_irqsave(&dev->rx_lock, flags);
 	for (i = 0; i < dev->rx_q.entries; i++) {
-		ret = mt7601u_submit_rx_buf(dev, &dev->rx_q.e[i], GFP_KERNEL);
+		ret = mt7601u_submit_rx_buf(dev, &dev->rx_q.e[i], GFP_ATOMIC);
 		if (ret)
-			return ret;
+			break;
 	}
+	spin_unlock_irqrestore(&dev->rx_lock, flags);
 
-	return 0;
+	return ret;
 }
 
 static void mt7601u_free_rx(struct mt7601u_dev *dev)
-- 
2.34.1


