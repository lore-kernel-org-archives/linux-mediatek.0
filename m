Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FD9606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 02:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0odMjsom;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ix1d30RG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o1k3MKCriPMtOwHGMbEYJ8K1gyyiq6F3IHNImM55Bng=; b=0odMjsomFEl7LGNzmi5Yy6gmX2
	gXymz7r0Lt6j7dzsENtH77dedbO+JtfBy+acyE+IRqNUBhPqNCGKfa8jw890/0zKeVKiszyHytWk7
	xI8OAXbE2LiayvEvQzPyUBcEcxRxTkE8hh4/48BWRBvu16Y12/yeu3T/eYur7om/MRSuS2kTBUfUP
	yctO3yDXQH04/x9x2jVVUsLAVPmWi15vKRnyrnlf8E0zlQlonL5LvA2klVQUV5Qd+2SABPutqNFpg
	JRO4dnMLEGDHQ6aDYDuKn8b6lhFLLOgLUZn+/g2ectEFPsBItO4pXpMSui3iuHRNmtPqyc5iNHiT4
	Q4AI/Lhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUS-0000000FvVa-3pkr;
	Fri, 25 Dec 2026 02:57:08 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvUP-0000000FvV5-3AyZ
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 02:57:07 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-33fb4680717so3849273eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 18:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167425; x=1798772225; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o1k3MKCriPMtOwHGMbEYJ8K1gyyiq6F3IHNImM55Bng=;
        b=Ix1d30RGRIgWoZGzyhJUrH/7pB+dH5RzGq9O0KZwoAxcQLJE6Ud/1rO98Sl6guHKGQ
         7QAnS/scuex2Lx8ovq0wm8OudoKhHhHHcIO+DxmPgqHX2VIddccO0FtF0SCtpv0wXLK+
         7MmwUaBiTI4KfrtZ1w6QvId9RHcG7i6vkMvIZrXvFedxynKONc4XVT7XF0j0hZVoc4IP
         /LFGLARoK7QElUHz+y7hJJ9+AfEeHgNhAzOdDmCKH8PeTPjXlZQ0Vhb69A7XS70Jd5gI
         z13dSdSvfXziD91LmzUQkOjzXy1uVk5896DQgCjKklL8fjR0booiG1UtZ4pjw2eAvrVO
         OteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167425; x=1798772225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o1k3MKCriPMtOwHGMbEYJ8K1gyyiq6F3IHNImM55Bng=;
        b=MscJlAJ6H7R2bhaL8cTZUV79vXSB3gG/EbWfoS/xpErH/cPqEyYa1byYF06yO9K+vR
         NTYBJQIIDyMvwYUyF9Nfe8OpEVKUXt3bu4Ytt7LImTB9uc81uF/WXQW1aeOAUntELgu7
         caqlWuRNTT96As9J+ldQKu8Qn8P7IMdAtFO/cvc26/p/Uw/qpmAw8ax/eanukN0vCYdv
         7cFHWdu+YgGMQ/Lxc+HgHR4hy1g5GsY6rdZAqmxcJ0Ga+S5Uow/RaV4GjNW2Ur7recJ3
         qxrhQUDRR9g49AR61hjCptx2LqXvO6y6G4Vy2X8KDK+pwmXhiIJsKPnlgDcl4qpCXSFU
         JbrQ==
X-Forwarded-Encrypted: i=1; AL+hErHNJ0LsV+8myOVgvu+1x5Ho5XLJ+o2Pl06WAnI9wS/AErWbOOlaS+8CacNMRtVgPgtb5IrAdCCotfRppy8U2Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEaTeJury5kAwOyAJgfkalWzEsUKBr6zAcTp2dDiPSG4h7+27xu
	59Fy2sTuKjPj3ykiUMD7tgJ7zdxANJdaneqVXzewz5kGcNKN+JhlpiibPZL52A==
X-Gm-Gg: AZFdTZfLH2kgU2euRgi7bkjoQhAnYCacUnrDd2cVLUGur7nBVYu+IDu/UO47j9TxeO/
	VopPCnCvvPq8yIxPtzlXsuVNcnyfOZyC4JnyOxiUO5LZf0+94EumYjCQTyqAICHAddDPVm4JxzV
	FbS40NwPLR4H+KaelzZSOaoICZEhc2x8H/5Rqn9+tr+Y4NjtardoO4LmQ4zy8Pp6jlMiabrCXWD
	FoV9ge6TqEocDihkzHYP73O5FjG7hDH0kgAUmdi/TJ+KwkGq0Ij+FTegYRV4JpAROvTrM096mk+
	QCtRzASHM7WO11RzJoGN703sbMEh4n2h3JMUMUKuA7TzZvc8y4SGtUuti/LwGBz3lg5bTGN4w9Y
	OiCINVfeHKvpbgGluP0m+HmyIZHW12bQ6+F9+s+vYRE+G1BBA/qR/6LNNRBd+RER/i6ZI7WkvaP
	Dkq7iBGnSgcYAwxXySri5oIVSg6U4p0c8pA1q3/0cttsoUtkc95hC3ow2IFEFA+Mhuse/OmZEYX
	EC3dXGP29dhBQ8SCSGbWLLHYEwBWHcDPDlwNALmluftQgzvnzgmUOhc0FbbqmV5ziisBERXm4U7
	NKZYOXBYSfgxzmL/ZF3bOPK+t1g46tLfKOKxNUZRXS781IvngEwkOaA=
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr15220354eec.14.1798167424798;
        Thu, 24 Dec 2026 18:57:04 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm56305272eec.18.2026.12.24.18.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:57:04 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: keep host off NPU-owned RRO and TXFREE RX rings
Date: Thu, 24 Dec 2026 18:56:59 -0800
Message-ID: <20261225025659.102791-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_185705_798854_30941CDA 
X-CRM114-Status: GOOD (  14.46  )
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

When Airoha NPU offloading is active (without WED), NPU firmware owns
every HW-RRO RX ring programmed by mt7996_npu_rxd_init() (RRO_BAND0/2,
MSDU_PAGE_BAND0..2, RRO_IND on MT7996) or mt7992_npu_rxd_init()
(RRO_BAND0/1, RRO_RXDMAD_C on MT7992), as well as the MT_NPU_Q_TXFREE
ring (MT_RXQ_TXFREE_BAND0 on MT7996, MT_RXQ_MAIN_WA on MT7992) bound in
mt7996_npu_rx_event_init(). Currently the host still interferes with
those rings:

- mt7996_dma_rro_start() runs right after mt7996_npu_hw_init() and only
  skips enabling MT_INT_RRO_RX_DONE; it still calls mt76_queue_rx_init()
  on every RRO ring, registering unused host NAPIs, filling host
  page-pool buffers, and advancing cpu_idx on live NPU-owned rings.
- mt76_dma_init() and mt76_dma_rx_cleanup() do not skip MT_NPU_Q_TXFREE
  (and mt76_dma_rx_cleanup() does not skip NPU-owned RRO rings upfront).
- mt76_dma_rx_reset() writes MT_DMA_CTL_DMA_DONE across q->desc[] and
  runs mt76_dma_rx_cleanup() before its NPU early-return checks, and
  mt7996_dma_reset() overwrites NPU-owned RRO and TXFREE ring registers
  with host ring addresses/indices.
- mt7996_dma_init() tags MT_RXQ_TXFREE_BAND0 as MT_NPU_Q_TXFREE(0) for
  all non-MT7992 chips instead of restricting it to MT7996.
- mt7996_mac_restart() and mt7996_irq_tasklet() operate on RX NAPIs
  without checking dev->mt76.napi[i].dev, which would hang in
  napi_disable() or schedule an unregistered NAPI on NPU-owned rings.

Fix each of those host/NPU ring ownership gaps while preserving WED
precedence whenever WED is active. Because neither mt76_dma_init() nor
mt7996_dma_rro_start() ever queues host page-pool buffers into NPU-owned
RRO or MT_NPU_Q_TXFREE rings (q->queued stays 0 and q->rx_head stays
NULL), skipping mt76_dma_rx_cleanup() leaves no unreturned buffers
before page_pool_destroy().

Fixes: ae8ee98014ba ("wifi: mt76: mt7996: Move RRO dma start in a dedicated routine")
Fixes: 53afca4329af ("wifi: mt76: Enable NPU support for MT7996 devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c      | 22 ++++++++++++-------
 .../net/wireless/mediatek/mt76/mt7996/dma.c   | 13 ++++++++---
 .../net/wireless/mediatek/mt76/mt7996/mac.c   |  4 ++--
 .../net/wireless/mediatek/mt76/mt7996/mmio.c  |  2 +-
 4 files changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index 6685863..35bd5fe 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -903,6 +903,12 @@ mt76_dma_rx_cleanup(struct mt76_dev *dev, struct mt76_queue *q)
 	if (!q->ndesc)
 		return;
 
+	if (mt76_queue_is_npu_txfree(q) ||
+	    (mt76_npu_device_active(dev) &&
+	     !mtk_wed_device_active(&dev->mmio.wed) &&
+	     mt76_queue_is_wed_rro(q)))
+		return;
+
 	if (mt76_queue_is_npu(q)) {
 		mt76_npu_queue_cleanup(dev, q);
 		return;
@@ -939,6 +945,12 @@ mt76_dma_rx_reset(struct mt76_dev *dev, enum mt76_rxq_id qid)
 	if (!q->ndesc)
 		return;
 
+	if (mt76_queue_is_npu_txfree(q) ||
+	    (mt76_npu_device_active(dev) &&
+	     !mtk_wed_device_active(&dev->mmio.wed) &&
+	     mt76_queue_is_wed_rro(q)))
+		return;
+
 	if (!mt76_queue_is_wed_rro_ind(q) &&
 	    !mt76_queue_is_wed_rro_rxdmad_c(q) && !mt76_queue_is_npu(q)) {
 		int i;
@@ -959,13 +971,6 @@ mt76_dma_rx_reset(struct mt76_dev *dev, enum mt76_rxq_id qid)
 	    mt76_queue_is_wed_rro(q))
 		return;
 
-	if (mt76_npu_device_active(dev) &&
-	    mt76_queue_is_wed_rro(q))
-		return;
-
-	if (mt76_queue_is_npu_txfree(q))
-		return;
-
 	mt76_dma_sync_idx(dev, q);
 	if (mt76_queue_is_npu(q))
 		mt76_npu_fill_rx_queue(dev, q);
@@ -1167,7 +1172,8 @@ mt76_dma_init(struct mt76_dev *dev,
 	init_completion(&dev->mmio.wed_reset_complete);
 
 	mt76_for_each_q_rx(dev, i) {
-		if (mt76_queue_is_wed_rro(&dev->q_rx[i]))
+		if (mt76_queue_is_wed_rro(&dev->q_rx[i]) ||
+		    mt76_queue_is_npu_txfree(&dev->q_rx[i]))
 			continue;
 
 		mt76_dma_rx_queue_init(dev, i, poll);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
index 46d213c..c8da6b9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/dma.c
@@ -635,6 +635,9 @@ void mt7996_dma_rro_start(struct mt7996_dev *dev)
 		return;
 	}
 
+	if (mt76_npu_device_active(&dev->mt76))
+		return;
+
 	if (is_mt7996(&dev->mt76)) {
 		mt76_queue_rx_init(dev, MT_RXQ_MSDU_PAGE_BAND1,
 				   mt76_dma_rx_poll);
@@ -658,8 +661,7 @@ void mt7996_dma_rro_start(struct mt7996_dev *dev)
 				   mt76_dma_rx_poll);
 	}
 
-	if (!mt76_npu_device_active(&dev->mt76))
-		mt7996_irq_enable(dev, MT_INT_RRO_RX_DONE);
+	mt7996_irq_enable(dev, MT_INT_RRO_RX_DONE);
 }
 
 int mt7996_dma_init(struct mt7996_dev *dev)
@@ -892,7 +894,8 @@ int mt7996_dma_init(struct mt7996_dev *dev)
 				/* tx free notify event from WA for band0 */
 				dev->mt76.q_rx[MT_RXQ_TXFREE_BAND0].flags = MT_WED_Q_TXFREE;
 				dev->mt76.q_rx[MT_RXQ_TXFREE_BAND0].wed = wed;
-			} else if (mt76_npu_device_active(&dev->mt76)) {
+			} else if (is_mt7996(&dev->mt76) &&
+				   mt76_npu_device_active(&dev->mt76)) {
 				dev->mt76.q_rx[MT_RXQ_TXFREE_BAND0].flags = MT_NPU_Q_TXFREE(0);
 			}
 
@@ -1057,6 +1060,10 @@ void mt7996_dma_reset(struct mt7996_dev *dev, bool force)
 					mt76_queue_reset(dev, q, false);
 				continue;
 			}
+		} else if (mt76_npu_device_active(&dev->mt76) &&
+			   (mt76_queue_is_wed_rro(q) ||
+			    mt76_queue_is_npu_txfree(q))) {
+			continue;
 		}
 		mt76_queue_reset(dev, q, true);
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index bfe89ac..a68fd3f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2391,7 +2391,7 @@ mt7996_mac_restart(struct mt7996_dev *dev)
 		    mt76_queue_is_wed_rro(&mdev->q_rx[i]))
 			continue;
 
-		if (mdev->q_rx[i].ndesc)
+		if (dev->mt76.napi[i].dev)
 			napi_disable(&dev->mt76.napi[i]);
 	}
 	napi_disable(&dev->mt76.tx_napi);
@@ -2407,7 +2407,7 @@ mt7996_mac_restart(struct mt7996_dev *dev)
 		    mt76_queue_is_wed_rro(&mdev->q_rx[i]))
 			continue;
 
-		if (mdev->q_rx[i].ndesc) {
+		if (dev->mt76.napi[i].dev) {
 			napi_enable(&dev->mt76.napi[i]);
 			local_bh_disable();
 			napi_schedule(&dev->mt76.napi[i]);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
index ff5687d..b21dcbf 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
@@ -790,7 +790,7 @@ static void mt7996_irq_tasklet(struct tasklet_struct *t)
 		napi_schedule(&dev->mt76.tx_napi);
 
 	for (i = 0; i < __MT_RXQ_MAX; i++) {
-		if ((intr & MT_INT_RX(i)))
+		if ((intr & MT_INT_RX(i)) && dev->mt76.napi[i].dev)
 			napi_schedule(&dev->mt76.napi[i]);
 	}
 
-- 
2.43.0


