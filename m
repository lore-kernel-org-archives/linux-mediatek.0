Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08404606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 02:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0c52GdNk;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=XKT1D3oz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RRnIGs5KUou2RlNCK8S2D35GrG5f6qmZSLcCrW2JZhg=; b=0c52GdNkZhh4+u
	AUVjh3KCcWjzPtpoYnrXi3r4Cb7RrGe/5GQSXAplFVkWQnRF7ugBjdjj8yPQHS9YpamoFOt693Kbd
	SVAg8Sx5wSfTp7/zeaxLAuI1LER+0lB002LaJGpmO3A2GELk1NexLCbFKs2VbdUF66PDk+gcQT/CF
	zr6fnkJXG608PcNDwQmpZgC8huxgmn+mteztQCUGxWDXHxPBxInJs9mInADuz8kW7pwLHZQ84nEQA
	ew6g0b2V323PXpZZuB8b6VSqhNY2ioJdm/0tggPbZMmgmshNcYC/G6qdyk1HG+z6RIZKg5MYOhS8z
	nsFu3fXNkTfjAG5+j5BA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0eC-00000001THL-2miE;
	Mon, 28 Dec 2026 02:39:40 +0000
Received: from out-21.mta0.migadu.com ([2001:41d0:1004:224b::15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0eA-00000001TG7-1oCv
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 02:39:39 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=mhN3s1kg1ycCntaCx/rPlD+dyjgwjbsj7HBuG03omkU=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425576; v=1; x=1799030376;
 b=XKT1D3ozS5dZiJ0n+eE87V7PeCm0Vs9hKb3KXiOsLmkEzX8GBiPt6J1h4FeT5Mmfh0bKTN9L
 7OHvm8acqX/aTsQwhTAeaDqpLoVHAbYBM+miVb6gUNfEbFrYtRYFtvJXf/8uIFvhZi9PaxiEQ3m
 H76nb5MybUyk0m5QRXOJ3PRMf8Ax+iT0nSO5ndOvKICywpsroV+JO3WI5M6rGUcaKJTiP/veOyC
 JbXHhDBLSgw4Gh2tHrsA2Gf7wRnQf3t+o3iuZNzwpWeY6vZ7hjUZUimv+HdGAcO5JOckjunD5/e
 2yOEyqOGTYnIqRmW83a++0sCd72/fLykxTpmqCWqo1BEg==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 67348df7f43c2f25;
	Mon, 28 Dec 2026 02:39:36 +0000
X-Mizu-Trace-ID: 67348df7f43c2f25
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	Zhi-Jun You <hujy652@gmail.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH mt76 v2 1/2] wifi: mt76: mt7925: let the firmware handle TX block ack
Date: Sun, 27 Dec 2026 19:39:22 -0700
Message-ID: <20261228023923.88006-2-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228023923.88006-1-lucid_duck@justthetip.ca>
References: <20261228023923.88006-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_183938_634875_85E0B549 
X-CRM114-Status: GOOD (  15.63  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Firmware 20261126 sets up block ack with the AP by itself. The driver
doesn't know that and has mac80211 set it up too. mac80211 never gets
the AP's answer, gives up after a second and tries again every 15
seconds. Throughput drops each time.

Leave it to the firmware when the firmware says it does it. MT7925 has
a flag for this in its start-up reply. The flag has no public name, I
found it by comparing firmware versions, so the first block ack event
from the firmware counts too.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h |  2 ++
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c      | 10 ++++++----
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c      | 11 +++++++++++
 drivers/net/wireless/mediatek/mt76/mt792x.h          |  1 +
 4 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index df79dbf61745..e50b7311c471 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -1107,6 +1107,7 @@ enum {
 	MCU_UNI_EVENT_ROC = 0x27,
 	MCU_UNI_EVENT_MBMC = 0x28,
 	MCU_UNI_EVENT_BSS_IS_ABSENCE = 0x29,
+	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,
 	MCU_UNI_EVENT_TX_DONE = 0x2d,
 	MCU_UNI_EVENT_THERMAL = 0x35,
 	MCU_UNI_EVENT_RSSI_MONITOR = 0x41,
@@ -1505,6 +1506,7 @@ enum {
 	MT_NIC_CAP_CHIP_CAP = 0x20,
 	MT_NIC_CAP_EML_CAP = 0x22,
 	MT_NIC_CAP_VEFUSE_INFO = 0x44,
+	MT_NIC_CAP_BA_OFFLOAD = 0x48,
 };
 
 #define UNI_WOW_DETECT_TYPE_MAGIC		BIT(0)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 2c53360af8e8..aa1cfad1a213 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -1019,7 +1019,8 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 }
 EXPORT_SYMBOL_GPL(mt7925_mac_write_txwi);
 
-static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
+static void mt7925_tx_check_aggr(struct mt792x_dev *dev,
+				 struct ieee80211_sta *sta, struct sk_buff *skb,
 				 struct mt76_wcid *wcid)
 {
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
@@ -1028,7 +1029,7 @@ static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
 	bool is_8023;
 	u16 fc, tid;
 
-	if (!sta)
+	if (!sta || dev->fw_ba_offload)
 		return;
 
 	link_sta = rcu_dereference(sta->link[wcid->link_id]);
@@ -1438,7 +1439,7 @@ void mt7925_txwi_free(struct mt792x_dev *dev, struct mt76_txwi_cache *t,
 	txwi = (__le32 *)mt76_get_txwi_ptr(mdev, t);
 	if (sta) {
 		if (likely(t->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-			mt7925_tx_check_aggr(sta, t->skb, wcid);
+			mt7925_tx_check_aggr(dev, sta, t->skb, wcid);
 
 		wcid_idx = wcid->idx;
 	} else {
@@ -1897,7 +1898,8 @@ void mt7925_usb_sdio_tx_complete_skb(struct mt76_dev *mdev,
 	sta = wcid_to_sta(wcid);
 
 	if (sta && likely(e->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-		mt7925_tx_check_aggr(sta, e->skb, wcid);
+		mt7925_tx_check_aggr(container_of(mdev, struct mt792x_dev, mt76),
+				     sta, e->skb, wcid);
 	rcu_read_unlock();
 
 	skb_pull(e->skb, headroom);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 7e64d05df5ea..7c9928a78af6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -983,6 +983,13 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 	case MCU_UNI_EVENT_TX_DONE:
 		mt7925_mcu_tx_done_event(dev, skb);
 		break;
+	case MCU_UNI_EVENT_BA_OFFLOAD:
+		/* The firmware negotiates block ack itself and keeps the
+		 * peer's block ack frames, so a TX session started by mac80211
+		 * would replace the firmware's at the peer and then time out.
+		 */
+		dev->fw_ba_offload = true;
+		break;
 	case MCU_UNI_EVENT_BSS_BEACON_LOSS:
 		mt7925_mcu_connection_loss_event(dev, skb);
 		break;
@@ -1666,6 +1673,10 @@ mt7925_mcu_get_nic_capability(struct mt792x_dev *dev)
 		case MT_NIC_CAP_EML_CAP:
 			mt7925_mcu_parse_eml_cap(dev, tlv->data, data_len);
 			break;
+		case MT_NIC_CAP_BA_OFFLOAD:
+			if (is_mt7925(&dev->mt76) && data_len && tlv->data[0])
+				dev->fw_ba_offload = true;
+			break;
 		case MT_NIC_CAP_VEFUSE_INFO: {
 			struct mt7925_vefuse_cap *cap;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 724539a60031..8607ea379af2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -451,6 +451,7 @@ struct mt792x_dev {
 	bool hif_resumed:1;
 	bool regd_change:1;
 	bool skip_wpdma_reinit:1;
+	bool fw_ba_offload;
 	wait_queue_head_t wait;
 
 	struct work_struct init_work;

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.56.1


