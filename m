Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77347606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 22:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z+RGZd0G;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=EL5zLH6a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qg7fpTr0dId2ExUo8f07pOLpE3i931sp/vNEnwBZwzM=; b=z+RGZd0Gi3UHK6nlenJ459EhXY
	9jThoQowJlnX1lkeQVlMs9nojL9rhLCzrVGYK/TlHZCixynGcACIhF/Aedf1peDNm2u8AGPIToy5t
	KaFuzql/GUxGqaknuQLOyk5vSvfBa7ZtRnrciuNB2OgIvfvdIlNQM13SoGo/ZUsa8bLIqIBUaGMQR
	a/b6SufJY1gJaz6L2ndoqwX3WknBPL/i/3MDPe1ghmTngHYACyw09eV6eeceG4C92iKx58phkvi0v
	cOLKbELirfnHri8vVf/RisjQNxZzQ0NqP9EBRG16pHyQncTZph50mADqa+Uyn7mymrF8uqWJ6K19H
	n638REPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjP0o-00000000bmh-0jPa;
	Thu, 31 Dec 2026 22:52:46 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjP0k-00000000bkg-1R5P
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 22:52:43 +0000
X-UUID: dd300b68056c11f28e51952ba0515d3f-20261231
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=qg7fpTr0dId2ExUo8f07pOLpE3i931sp/vNEnwBZwzM=;
	b=EL5zLH6aUOBJac0zRHQW1+6SQ9P8Ew+HxVrPDDbGsF8rK2f+dX6+mTho7Zy+5YMYx5zInRCpvF/pd3rP9O2BDl+1St6W4jZZzaCpb5ID2apEogk/vcinzUN08ojLugtOFyB0HDVFC6ON60l6YFQblt4qOOTQqQFPezJQCMJmEwc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:854c0686-28a1-46b1-9380-2afdd81a9d9c,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:f10e0f29-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: dd300b68056c11f28e51952ba0515d3f-20261231
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1222182339; Thu, 31 Dec 2026 15:52:32 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 1 Jan 2027 06:52:30 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 1 Jan 2027 06:52:28 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Felix Fietkau <nbd@nbd.name>
CC: Lorenzo Bianconi <lorenzo@kernel.org>, Shayne Chen
	<shayne.chen@mediatek.com>, Evelyn Tsai <evelyn.tsai@mediatek.com>, Chad
 Monroe <chad@monroe.io>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-kernel@vger.kernel.org>, Ryder
 Lee <ryder.lee@mediatek.com>
Subject: [PATCH 1/4] wifi: mt76: add mt76_bus_is_hung() helper
Date: Thu, 31 Dec 2026 14:52:13 -0800
Message-ID: <20261231225217.3932381-1-ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_145242_389439_D8208079 
X-CRM114-Status: GOOD (  19.63  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a helper to read dev->bus_hung and use it in the drivers that read
the flag directly.

Also skip the DMA ring register access, the TX cleanup, the RX
processing and the wait for an MCU response in the common code while the
bus is hung, so that a driver that sets the flag does not access a dead
bus.

Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c      | 33 ++++++++++++++-----
 drivers/net/wireless/mediatek/mt76/mcu.c      |  7 ++--
 drivers/net/wireless/mediatek/mt76/mt76.h     |  5 +++
 .../net/wireless/mediatek/mt76/mt76x0/usb.c   |  2 +-
 .../wireless/mediatek/mt76/mt76x02_usb_mcu.c  |  2 +-
 .../net/wireless/mediatek/mt76/mt76x2/usb.c   |  2 +-
 .../net/wireless/mediatek/mt76/mt7921/mac.c   |  4 +--
 .../wireless/mediatek/mt76/mt7921/sdio_mac.c  |  6 ++--
 .../net/wireless/mediatek/mt76/mt7921/usb.c   |  4 +--
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  4 +--
 .../net/wireless/mediatek/mt76/mt7925/mac.c   |  4 +--
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  6 ++--
 .../net/wireless/mediatek/mt76/mt792x_usb.c   |  4 +--
 drivers/net/wireless/mediatek/mt76/npu.c      |  3 +-
 drivers/net/wireless/mediatek/mt76/usb.c      |  2 +-
 15 files changed, 56 insertions(+), 32 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index 66858634b9c0..8683041af968 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -191,9 +191,14 @@ mt76_dma_queue_magic_cnt_init(struct mt76_dev *dev, struct mt76_queue *q)
  * corrupting q->head/q->tail.
  */
 static int
-mt76_dma_read_dma_idx(struct mt76_queue *q, int fallback)
+mt76_dma_read_dma_idx(struct mt76_dev *dev, struct mt76_queue *q, int fallback)
 {
-	u32 idx = Q_READ(q, dma_idx);
+	u32 idx;
+
+	if (mt76_bus_is_hung(dev))
+		return fallback;
+
+	idx = Q_READ(q, dma_idx);
 
 	return idx < q->ndesc ? idx : fallback;
 }
@@ -201,6 +206,9 @@ mt76_dma_read_dma_idx(struct mt76_queue *q, int fallback)
 static void
 mt76_dma_sync_idx(struct mt76_dev *dev, struct mt76_queue *q)
 {
+	if (mt76_bus_is_hung(dev))
+		return;
+
 	if ((q->flags & MT_QFLAG_WED_RRO_EN) &&
 	    (!is_mt7992(dev) || !mt76_npu_device_active(dev)))
 		Q_WRITE(q, ring_size, MT_DMA_RRO_EN | q->ndesc);
@@ -214,7 +222,7 @@ mt76_dma_sync_idx(struct mt76_dev *dev, struct mt76_queue *q)
 
 	Q_WRITE(q, desc_base, q->desc_dma);
 
-	q->head = mt76_dma_read_dma_idx(q, 0);
+	q->head = mt76_dma_read_dma_idx(dev, q, 0);
 	q->tail = q->head;
 }
 
@@ -234,7 +242,7 @@ void mt76_dma_queue_reset(struct mt76_dev *dev, struct mt76_queue *q,
 	}
 
 	mt76_dma_queue_magic_cnt_init(dev, q);
-	if (reset_idx) {
+	if (reset_idx && !mt76_bus_is_hung(dev)) {
 		if (mt76_queue_is_emi(q))
 			*q->emi_cpu_idx = 0;
 		else
@@ -412,6 +420,9 @@ mt76_dma_tx_cleanup_idx(struct mt76_dev *dev, struct mt76_queue *q, int idx,
 static void
 mt76_dma_kick_queue(struct mt76_dev *dev, struct mt76_queue *q)
 {
+	if (mt76_bus_is_hung(dev))
+		return;
+
 	wmb();
 	if (mt76_queue_is_emi(q))
 		*q->emi_cpu_idx = cpu_to_le16(q->head);
@@ -428,11 +439,14 @@ mt76_dma_tx_cleanup(struct mt76_dev *dev, struct mt76_queue *q, bool flush)
 	if (!q || !q->ndesc)
 		return;
 
+	if (!flush && mt76_bus_is_hung(dev))
+		return;
+
 	spin_lock_bh(&q->cleanup_lock);
 	if (flush)
 		last = -1;
 	else
-		last = mt76_dma_read_dma_idx(q, q->tail);
+		last = mt76_dma_read_dma_idx(dev, q, q->tail);
 
 	while (q->queued > 0 && q->tail != last) {
 		mt76_dma_tx_cleanup_idx(dev, q, q->tail, &entry);
@@ -445,7 +459,7 @@ mt76_dma_tx_cleanup(struct mt76_dev *dev, struct mt76_queue *q, bool flush)
 		}
 
 		if (!flush && q->tail == last)
-			last = mt76_dma_read_dma_idx(q, q->tail);
+			last = mt76_dma_read_dma_idx(dev, q, q->tail);
 	}
 	spin_unlock_bh(&q->cleanup_lock);
 
@@ -1011,10 +1025,13 @@ mt76_dma_rx_process(struct mt76_dev *dev, struct mt76_queue *q, int budget)
 			    !mt76_queue_is_wed_rro_rxdmad_c(q);
 	bool more;
 
+	if (mt76_bus_is_hung(dev))
+		return 0;
+
 	if ((q->flags & MT_QFLAG_WED_RRO_EN) ||
 	    (IS_ENABLED(CONFIG_NET_MEDIATEK_SOC_WED) &&
 	     mt76_queue_is_wed_tx_free(q))) {
-		dma_idx = mt76_dma_read_dma_idx(q, q->tail);
+		dma_idx = mt76_dma_read_dma_idx(dev, q, q->tail);
 		check_ddone = true;
 	}
 
@@ -1024,7 +1041,7 @@ mt76_dma_rx_process(struct mt76_dev *dev, struct mt76_queue *q, int budget)
 
 		if (check_ddone) {
 			if (q->tail == dma_idx)
-				dma_idx = mt76_dma_read_dma_idx(q, q->tail);
+				dma_idx = mt76_dma_read_dma_idx(dev, q, q->tail);
 
 			if (q->tail == dma_idx)
 				break;
diff --git a/drivers/net/wireless/mediatek/mt76/mcu.c b/drivers/net/wireless/mediatek/mt76/mcu.c
index e66420ceef65..b3a1964606b5 100644
--- a/drivers/net/wireless/mediatek/mt76/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mcu.c
@@ -40,7 +40,8 @@ struct sk_buff *mt76_mcu_get_response(struct mt76_dev *dev,
 	timeout = expires - jiffies;
 	wait_event_timeout(dev->mcu.wait,
 			   (!skb_queue_empty(&dev->mcu.res_q) ||
-			    test_bit(MT76_MCU_RESET, &dev->phy.state)),
+			    test_bit(MT76_MCU_RESET, &dev->phy.state) ||
+			    (mt76_is_mmio(dev) && mt76_bus_is_hung(dev))),
 			   timeout);
 	return skb_dequeue(&dev->mcu.res_q);
 }
@@ -92,9 +93,9 @@ int mt76_mcu_skb_send_and_get_msg(struct mt76_dev *dev, struct sk_buff *skb,
 	mutex_lock(&dev->mcu.mutex);
 
 	if (((mt76_is_mmio(dev) || mt76_is_usb(dev)) &&
-	     atomic_read(&dev->bus_hung)) ||
+	     mt76_bus_is_hung(dev)) ||
 	    (mt76_is_sdio(dev) && test_bit(MT76_RESET, &dev->phy.state) &&
-	    atomic_read(&dev->bus_hung))) {
+	    mt76_bus_is_hung(dev))) {
 		orig_skb = skb;
 		ret = -EIO;
 		goto out;
diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index fecbd240032b..5704182c2791 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1300,6 +1300,11 @@ void mt76_mmio_init(struct mt76_dev *dev, void __iomem *regs);
 void mt76_pci_disable_aspm(struct pci_dev *pdev);
 bool mt76_pci_aspm_supported(struct pci_dev *pdev);
 
+static inline bool mt76_bus_is_hung(struct mt76_dev *dev)
+{
+	return unlikely(atomic_read(&dev->bus_hung));
+}
+
 static inline u16 mt76_chip(struct mt76_dev *dev)
 {
 	return dev->rev >> 16;
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index b124eaa1a4e3..e4cf02e53786 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -332,7 +332,7 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 		goto err;
 
 	ret = mt76x0u_init_hardware(dev, false);
-	if (!ret && atomic_read(&dev->mt76.bus_hung))
+	if (!ret && mt76_bus_is_hung(&dev->mt76))
 		ret = -EIO;
 	if (ret)
 		goto err;
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
index 8a729569e99c..80360f64beac 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
@@ -79,7 +79,7 @@ __mt76x02u_mcu_send_msg(struct mt76_dev *dev, struct sk_buff *skb,
 		goto out;
 	}
 
-	if (atomic_read(&dev->bus_hung)) {
+	if (mt76_bus_is_hung(dev)) {
 		ret = -EIO;
 		goto out;
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index d27101f9c6c2..b5bf728a566c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -149,7 +149,7 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 		goto err;
 
 	err = mt76x2u_init_hardware(dev);
-	if (!err && atomic_read(&dev->mt76.bus_hung))
+	if (!err && mt76_bus_is_hung(&dev->mt76))
 		err = -EIO;
 	if (err < 0)
 		goto err;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
index 0df0848c38f0..96501288e41b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
@@ -685,7 +685,7 @@ void mt7921_mac_reset_work(struct work_struct *work)
 	cancel_work_sync(&pm->wake_work);
 
 	for (i = 0; i < 10; i++) {
-		if (atomic_read(&dev->mt76.bus_hung))
+		if (mt76_bus_is_hung(&dev->mt76))
 			return;
 
 		mutex_lock(&dev->mt76.mutex);
@@ -697,7 +697,7 @@ void mt7921_mac_reset_work(struct work_struct *work)
 	}
 
 	if ((mt76_is_sdio(&dev->mt76) || mt76_is_usb(&dev->mt76)) &&
-	    atomic_read(&dev->mt76.bus_hung))
+	    mt76_bus_is_hung(&dev->mt76))
 		return;
 
 	if (i == 10)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c
index 887abd8ff0b0..d62501c2ece7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c
@@ -37,7 +37,7 @@ int mt7921s_wfsys_reset(struct mt792x_dev *dev)
 	struct mt76_sdio *sdio = &dev->mt76.sdio;
 	u32 val, status;
 
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return 0;
 
 	mt7921s_mcu_drv_pmctrl(dev);
@@ -128,7 +128,7 @@ static int mt7921s_host_reset(struct mt792x_dev *dev)
 	struct mt76_dev *mdev = &dev->mt76;
 	int err = -1;
 
-	if (!atomic_read(&mdev->bus_hung))
+	if (!mt76_bus_is_hung(mdev))
 		err = mt7921s_check_bus(&dev->mt76);
 
 	if (err) {
@@ -151,7 +151,7 @@ int mt7921s_mac_reset(struct mt792x_dev *dev)
 	mt76_connac_free_pending_tx_skbs(&dev->pm, NULL);
 
 	mt7921s_host_reset(dev);
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return 0;
 
 	mt76_txq_schedule_all(&dev->mphy);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
index fdcc40b77e24..de7ac0cae3f0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/usb.c
@@ -64,7 +64,7 @@ mt7921u_mcu_send_message(struct mt76_dev *mdev, struct sk_buff *skb,
 	 * a USB reset. Once the bus is marked hung, the reset is already asked
 	 * for.
 	 */
-	if (ret == -EPROTO && !atomic_read(&dev->mt76.bus_hung))
+	if (ret == -EPROTO && !mt76_bus_is_hung(&dev->mt76))
 		mt792xu_bus_error(dev, ret);
 
 	return ret;
@@ -99,7 +99,7 @@ static int mt7921u_mac_reset(struct mt792x_dev *dev)
 	int err;
 
 	mt792xu_reset_on_bus_error(dev);
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return 0;
 
 	mt76_txq_schedule_all(&dev->mphy);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index 88d3eecd89a1..8536d4cb01ce 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -139,7 +139,7 @@ static int mt7925_init_hardware(struct mt792x_dev *dev)
 	set_bit(MT76_STATE_INITIALIZED, &dev->mphy.state);
 
 	for (i = 0; i < MT792x_MCU_INIT_RETRY_COUNT; i++) {
-		if (atomic_read(&dev->mt76.bus_hung)) {
+		if (mt76_bus_is_hung(&dev->mt76)) {
 			ret = -EIO;
 			break;
 		}
@@ -148,7 +148,7 @@ static int mt7925_init_hardware(struct mt792x_dev *dev)
 		if (!ret)
 			break;
 
-		if (atomic_read(&dev->mt76.bus_hung))
+		if (mt76_bus_is_hung(&dev->mt76))
 			break;
 
 		mt792x_init_reset(dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 2c53360af8e8..ffc934cad2ac 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -1684,7 +1684,7 @@ void mt7925_mac_reset_work(struct work_struct *work)
 	struct mt76_connac_pm *pm = &dev->pm;
 	int i, ret;
 
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return;
 
 	dev_dbg(dev->mt76.dev, "chip reset\n");
@@ -1708,7 +1708,7 @@ void mt7925_mac_reset_work(struct work_struct *work)
 			break;
 	}
 
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return;
 
 	if (i == 10)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index 86ff336c8523..04120717f07f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -55,7 +55,7 @@ mt7925u_mcu_send_message(struct mt76_dev *mdev, struct sk_buff *skb,
 	 * a USB reset. Once the bus is marked hung, the reset is already asked
 	 * for.
 	 */
-	if (ret == -EPROTO && !atomic_read(&dev->mt76.bus_hung))
+	if (ret == -EPROTO && !mt76_bus_is_hung(&dev->mt76))
 		mt792xu_bus_error(dev, ret);
 
 	return ret;
@@ -89,11 +89,11 @@ static int mt7925u_mac_reset(struct mt792x_dev *dev)
 {
 	int err;
 
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return 0;
 
 	mt792xu_reset_on_bus_error(dev);
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return 0;
 
 	mt76_txq_schedule_all(&dev->mphy);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index 3aba0cc0cf8e..98ef3356067b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -370,7 +370,7 @@ int mt792xu_reset_on_bus_error(struct mt792x_dev *dev)
 	 * reset re-probes the device. Do not clear bus_hung here, or the caller
 	 * would run a full reset over dropped register I/O and report success.
 	 */
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return -EIO;
 
 	err = mt792xu_check_bus(dev);
@@ -670,7 +670,7 @@ int mt792xu_wfsys_reset(struct mt792x_dev *dev)
 	u32 val;
 	int i;
 
-	if (atomic_read(&dev->mt76.bus_hung))
+	if (mt76_bus_is_hung(&dev->mt76))
 		return -EIO;
 
 	mt792xu_wait_udma_idle(dev);
diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index 65b15757ff44..326986665a90 100644
--- a/drivers/net/wireless/mediatek/mt76/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/npu.c
@@ -44,7 +44,8 @@ int mt76_npu_fill_rx_queue(struct mt76_dev *dev, struct mt76_queue *q)
 	}
 
 	wmb();
-	Q_WRITE(q, dma_idx, q->tail);
+	if (!mt76_bus_is_hung(dev))
+		Q_WRITE(q, dma_idx, q->tail);
 
 	spin_unlock_bh(&q->lock);
 
diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index 402fb28b43cc..3b400eb19e05 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -31,7 +31,7 @@ int __mt76u_vendor_request(struct mt76_dev *dev, u8 req, u8 req_type,
 	for (i = 0; i < MT_VEND_REQ_MAX_RETRY; i++) {
 		if (test_bit(MT76_REMOVED, &dev->phy.state))
 			return -EIO;
-		if (dev->usb.ctrl_timeout && atomic_read(&dev->bus_hung))
+		if (dev->usb.ctrl_timeout && mt76_bus_is_hung(dev))
 			return -EIO;
 
 		ret = usb_control_msg(udev, pipe, req, req_type, val,

