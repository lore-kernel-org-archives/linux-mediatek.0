Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778E6606A32C
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 00:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uf+y+klq;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Kc9fUuEu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EJZ61RMVGhkkQw/8llnNj8twiHkMqaoPCQ2typdJRd0=; b=uf+y+klq1jES3Iy/kSCgp/c7O0
	PFAMwQXUbJGdK8TmnRz7T9XA/pB0OA9lq+pjYlo2l+PTLiEhyg4XShSasA8xRORe5EFfTTCLCcTnF
	K9rxrA20QtH7VSy8Z5WY9/bqSlGLzdMyOVP6tgcYLRwyx3iW2jj+0zKtLGs/Z19pQtK4cb58hkrTe
	clH2e4zFuiv9wUQFA9o2ljnoGjLWOqvar0hzN74FugwxyB7o021Aa617Nuq/uGGb5xYD9VM7tuivN
	CPw1STdgzRczbBVlY8A72DmMKPPgFW+69GBNyU3RuAODzuk33IOUhVlfJZtp8amYjabl7B8Vh4yip
	TdsD+0WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHJX-0000000GGyI-3P7i;
	Fri, 04 Dec 2026 00:38:15 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHJV-0000000GGxk-3IQq
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 00:38:15 +0000
X-UUID: fa0536bcef7a11f1a36277631523a8d6-20261203
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=EJZ61RMVGhkkQw/8llnNj8twiHkMqaoPCQ2typdJRd0=;
	b=Kc9fUuEuDT1lz2OqPtNN9tcXMZD5e8NA1i9n67bDKHDP4PmoeEBc35XXIap56SZRRSSPhQYDUoxfcATNNWfwRfwKuQ3ICSoWaeDcoKmkhlphpQ8QrYQJG28IRdmFdH3arPS8myKj8Pnx1uUeTEZwSco5zDq1p6yM+X3ieVwsBL0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d76d5a55-2b17-438c-9586-dcf670271020,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6d906e1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: fa0536bcef7a11f1a36277631523a8d6-20261203
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw01.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1579328186; Thu, 03 Dec 2026 17:38:08 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 08:38:06 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 4 Dec 2026 08:38:06 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>, <eason.lai@mediatek.com>
Subject: [PATCH v1] wifi: mt76: mt7928: fix WTBL airtime counter clear
Date: Fri, 4 Dec 2026 08:38:04 +0800
Message-ID: <20261204003804.2864682-1-eason.lai@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_163814_063212_E22004E7 
X-CRM114-Status: GOOD (  20.41  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT7928 drops host writes to the WTBLON CRs, so the ADM_COUNT_CLEAR in
mt7925_mac_wtbl_update() never takes effect. Once an airtime counter
passes BIT(30), every poll reports ~2^30 us of airtime to mac80211 and
ieee80211_next_txq() spins on the airtime deficit, dropping throughput
below 10 Mbps until reconnect.

On the MT7925 successors, clear the counters with the new
STA_REC_CLEAR_TX_AIRTIME MCU command from a work, since it sleeps and
the poll runs in NAPI context. Reset the airtime samples only after the
clear is done, and treat a counter drop as a clear.

The WDUCR group switch write is dropped as well, so skip it on MT7928
and keep MT792x_WTBL_SIZE within group 0 (wcid < 128).

Co-developed-by: Sean Wang <sean.wang@mediatek.com>
Signed-off-by: Sean Wang <sean.wang@mediatek.com>
Signed-off-by: Eason Lai <eason.lai@mediatek.com>
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  1 +
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mac.c   | 91 ++++++++++++++++---
 .../net/wireless/mediatek/mt76/mt7925/mac.h   | 18 ++--
 .../net/wireless/mediatek/mt76/mt7925/main.c  |  6 +-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 20 ++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |  6 ++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  4 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  9 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  6 ++
 11 files changed, 135 insertions(+), 30 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 2ced2a526fb9..df48d84c0923 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -870,6 +870,7 @@ enum {
 	STA_REC_EML_OP = 0x29,
 	STA_REC_HDR_TRANS = 0x2B,
 	STA_REC_PS_LEAVE = 0x45,
+	STA_REC_CLEAR_TX_AIRTIME = 0x5A,
 	STA_REC_MAX_NUM
 };
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index b8d629f9bbe5..499be63c038e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -323,6 +323,8 @@ int mt7925_register_device(struct mt792x_dev *dev)
 
 	INIT_WORK(&dev->reset_work, mt7925_mac_reset_work);
 	wiphy_work_init(&dev->reset_vif_work, mt7925_mac_reset_vif_work);
+	INIT_WORK(&dev->clear_airtime_work, mt7928_mac_clear_tx_airtime_work);
+	spin_lock_init(&dev->wtbl_update_lock);
 	INIT_WORK(&dev->init_work, mt7925_init_work);
 	INIT_WORK(&dev->nan_deferred_work, mt7925_nan_deferred_work);
 	spin_lock_init(&dev->nan_deferred_lock);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 6d5abedcd507..e5fda265b7b5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -11,20 +11,80 @@
 #include "mac.h"
 #include "mcu.h"
 
+static bool mt7928_mac_wtbl_update(struct mt792x_dev *dev, int idx, u32 mask)
+{
+	unsigned long flags;
+
+	if (WARN_ON_ONCE(idx >= MT792x_WTBL_SIZE ||
+			 mask != MT_WTBL_UPDATE_ADM_COUNT_CLEAR))
+		return false;
+
+	spin_lock_irqsave(&dev->wtbl_update_lock, flags);
+	dev->wtbl_update_mask[idx] |= mask;
+	spin_unlock_irqrestore(&dev->wtbl_update_lock, flags);
+
+	schedule_work(&dev->clear_airtime_work);
+
+	return false;
+}
+
 bool mt7925_mac_wtbl_update(struct mt792x_dev *dev, int idx, u32 mask)
 {
-	u32 wtbl_update;
+	if (is_mt7925(&dev->mt76)) {
+		mt76_rmw(dev, MT7925_WTBL_UPDATE, MT_WTBL_UPDATE_WLAN_IDX,
+			 FIELD_PREP(MT_WTBL_UPDATE_WLAN_IDX, idx) | mask);
 
-	if (is_mt7928(&dev->mt76))
-		wtbl_update = MT7928_WTBL_UPDATE;
-	else
-		wtbl_update = MT7925_WTBL_UPDATE;
+		return mt76_poll(dev, MT7925_WTBL_UPDATE, MT_WTBL_UPDATE_BUSY,
+				 0, 5000);
+	}
+
+	return mt7928_mac_wtbl_update(dev, idx, mask);
+}
+
+void mt7928_mac_clear_tx_airtime_work(struct work_struct *work)
+{
+	struct mt792x_dev *dev = container_of(work, struct mt792x_dev,
+					      clear_airtime_work);
+	int i;
+
+	mt792x_mutex_acquire(dev);
+	for (i = 0; i < MT792x_WTBL_SIZE; i++) {
+		struct mt792x_link_sta *mlink;
+		struct mt792x_bss_conf *mconf;
+		struct mt76_wcid *wcid;
+		u32 mask;
+
+		spin_lock_irq(&dev->wtbl_update_lock);
+		mask = dev->wtbl_update_mask[i];
+		dev->wtbl_update_mask[i] = 0;
+		spin_unlock_irq(&dev->wtbl_update_lock);
+
+		if (!mask)
+			continue;
+
+		wcid = mt76_dereference(dev->mt76.wcid[i], &dev->mt76);
+		if (!wcid || !wcid->sta)
+			continue;
+
+		mlink = container_of(wcid, struct mt792x_link_sta, wcid);
+		mconf = mt792x_vif_to_link(mlink->sta->vif, wcid->link_id);
+		if (!mconf)
+			continue;
 
-	mt76_rmw(dev, wtbl_update, MT_WTBL_UPDATE_WLAN_IDX,
-		 FIELD_PREP(MT_WTBL_UPDATE_WLAN_IDX, idx) | mask);
+		if (mt7925_mcu_sta_clear_tx_airtime(dev, mconf, mlink)) {
+			dev_err(dev->mt76.dev,
+				"failed to clear airtime of wtbl idx %d\n", i);
+			continue;
+		}
+
+		memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
+	}
+	mt792x_mutex_release(dev);
+}
 
-	return mt76_poll(dev, wtbl_update, MT_WTBL_UPDATE_BUSY,
-			 0, 5000);
+static u32 mt7925_mac_airtime_delta(u32 cur, u32 last)
+{
+	return cur >= last ? cur - last : cur;
 }
 
 static void mt7925_mac_sta_poll(struct mt792x_dev *dev)
@@ -75,8 +135,10 @@ static void mt7925_mac_sta_poll(struct mt792x_dev *dev)
 			mlink->airtime_ac[i] = mt76_rr(dev, addr);
 			mlink->airtime_ac[i + 4] = mt76_rr(dev, addr + 4);
 
-			tx_time[i] = mlink->airtime_ac[i] - tx_last;
-			rx_time[i] = mlink->airtime_ac[i + 4] - rx_last;
+			tx_time[i] = mt7925_mac_airtime_delta(mlink->airtime_ac[i],
+							      tx_last);
+			rx_time[i] = mt7925_mac_airtime_delta(mlink->airtime_ac[i + 4],
+							      rx_last);
 
 			if ((tx_last | rx_last) & BIT(30))
 				clear = true;
@@ -84,11 +146,10 @@ static void mt7925_mac_sta_poll(struct mt792x_dev *dev)
 			addr += 8;
 		}
 
-		if (clear) {
-			mt7925_mac_wtbl_update(dev, idx,
-					       MT_WTBL_UPDATE_ADM_COUNT_CLEAR);
+		if (clear &&
+		    mt7925_mac_wtbl_update(dev, idx,
+					   MT_WTBL_UPDATE_ADM_COUNT_CLEAR))
 			memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
-		}
 
 		if (!msta || !mlink->wcid.sta)
 			continue;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.h b/drivers/net/wireless/mediatek/mt76/mt7925/mac.h
index 567d072cba02..f13393d132d8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.h
@@ -14,15 +14,15 @@
 
 static inline u32 mt7925_mac_wtbl_lmac_addr(struct mt792x_dev *dev, u16 wcid, u8 dw)
 {
-	u32 wdu_cr;
-
-	if (is_mt7928(&dev->mt76))
-		wdu_cr = MT7928_WTBLON_TOP_WDUCR;
-	else
-		wdu_cr = MT7925_WTBLON_TOP_WDUCR;
-
-	mt76_wr(dev, wdu_cr,
-		FIELD_PREP(MT_WTBLON_TOP_WDUCR_GROUP, (wcid >> 7)));
+	if (is_mt7928(&dev->mt76)) {
+		if (wcid >= 128)
+			dev_err_ratelimited(dev->mt76.dev,
+					    "wtbl idx %u is out of group 0\n",
+					    wcid);
+	} else {
+		mt76_wr(dev, MT7925_WTBLON_TOP_WDUCR,
+			FIELD_PREP(MT_WTBLON_TOP_WDUCR_GROUP, (wcid >> 7)));
+	}
 
 	return MT_WTBL_LMAC_OFFS(wcid, dw);
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 471b18b75162..387e0b898661 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -1429,9 +1429,9 @@ static void mt7925_mac_link_sta_assoc(struct mt76_dev *mdev,
 
 	ewma_avg_signal_init(&mlink->avg_ack_signal);
 
-	mt7925_mac_wtbl_update(dev, mlink->wcid.idx,
-			       MT_WTBL_UPDATE_ADM_COUNT_CLEAR);
-	memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
+	if (mt7925_mac_wtbl_update(dev, mlink->wcid.idx,
+				   MT_WTBL_UPDATE_ADM_COUNT_CLEAR))
+		memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
 
 	mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
 			      MT76_STA_INFO_STATE_ASSOC, NULL);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index f01172f01984..74922f41da74 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1352,6 +1352,26 @@ int mt7925_mcu_wtbl_update_hdr_trans(struct mt792x_dev *dev,
 				     MCU_WMWA_UNI_CMD(STA_REC_UPDATE), true);
 }
 
+int mt7925_mcu_sta_clear_tx_airtime(struct mt792x_dev *dev,
+				    struct mt792x_bss_conf *mconf,
+				    struct mt792x_link_sta *mlink)
+{
+	struct sk_buff *skb;
+
+	skb = __mt76_connac_mcu_alloc_sta_req(&dev->mt76, &mconf->mt76,
+					      &mlink->wcid,
+					      sizeof(struct sta_req_hdr) +
+					      sizeof(struct sta_rec_clear_tx_airtime));
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
+
+	mt76_connac_mcu_add_tlv(skb, STA_REC_CLEAR_TX_AIRTIME,
+				sizeof(struct sta_rec_clear_tx_airtime));
+
+	return mt76_mcu_skb_send_msg(&dev->mt76, skb,
+				     MCU_UNI_CMD(STA_REC_UPDATE), true);
+}
+
 int mt7925_mcu_set_tx(struct mt792x_dev *dev,
 		      struct ieee80211_bss_conf *bss_conf)
 {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index 7a9005db9c00..fbbe785d151d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -476,6 +476,12 @@ struct sta_rec_state_v2 {
 	u8 rsv2[2];
 } __packed;
 
+struct sta_rec_clear_tx_airtime {
+	__le16 tag;
+	__le16 len;
+	u8 rsv[4];
+} __packed;
+
 struct sta_rec_mld {
 	__le16 tag;
 	__le16 len;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index 09c2ba580e67..e7133ea56832 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -327,6 +327,7 @@ int mt7925_mac_init(struct mt792x_dev *dev);
 int mt7925_mac_sta_add(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 		       struct ieee80211_sta *sta);
 bool mt7925_mac_wtbl_update(struct mt792x_dev *dev, int idx, u32 mask);
+void mt7928_mac_clear_tx_airtime_work(struct work_struct *work);
 int mt7925_mac_sta_event(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 			 struct ieee80211_sta *sta, enum mt76_sta_event ev);
 void mt7925_mac_sta_remove(struct mt76_dev *mdev, struct ieee80211_vif *vif,
@@ -433,6 +434,9 @@ int mt7925_mcu_wtbl_update_hdr_trans(struct mt792x_dev *dev,
 				     struct ieee80211_vif *vif,
 				     struct mt792x_bss_conf *mconf,
 				     struct mt792x_link_sta *mlink);
+int mt7925_mcu_sta_clear_tx_airtime(struct mt792x_dev *dev,
+				    struct mt792x_bss_conf *mconf,
+				    struct mt792x_link_sta *mlink);
 int mt7925_mcu_wf_rf_pin_ctrl(struct mt792x_phy *phy);
 
 int mt7925_testmode_cmd(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
index e524f9517a75..ab58e272f038 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
@@ -129,6 +129,7 @@ static void mt7925e_unregister_device(struct mt792x_dev *dev)
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
 	cancel_work_sync(&pm->wake_work);
 	cancel_work_sync(&dev->nan_deferred_work);
+	cancel_work_sync(&dev->clear_airtime_work);
 
 	mt7925_tx_token_put(dev);
 	__mt792x_mcu_drv_pmctrl(dev);
@@ -828,6 +829,7 @@ static int mt7925_pci_suspend(struct device *device)
 	flush_work(&dev->reset_work);
 	if (is_mt7928(&dev->mt76))
 		cancel_delayed_work_sync(&dev->perf.work);
+	flush_work(&dev->clear_airtime_work);
 	cancel_delayed_work_sync(&pm->ps_work);
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
 	cancel_work_sync(&pm->wake_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index b1f6ef35fffb..9bd016efcc78 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -283,6 +283,7 @@ static int mt7925u_suspend(struct usb_interface *intf, pm_message_t state)
 	pm->suspended = true;
 	dev->hif_resumed = false;
 	flush_work(&dev->reset_work);
+	flush_work(&dev->clear_airtime_work);
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
 
 	mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, false);
@@ -359,11 +360,13 @@ static void mt7925u_disconnect(struct usb_interface *usb_intf)
 {
 	struct mt792x_dev *dev = usb_get_intfdata(usb_intf);
 
-	/* mt792xu_disconnect() ends in mt76_free_device(), so the work has to
-	 * go before it rather than after mt76_unregister_device() as on PCI.
+	/* mt792xu_disconnect() ends in mt76_free_device(), so the works have
+	 * to go before it rather than after mt76_unregister_device() as on PCI.
 	 */
-	if (dev)
+	if (dev) {
 		cancel_work_sync(&dev->nan_deferred_work);
+		cancel_work_sync(&dev->clear_airtime_work);
+	}
 
 	mt792xu_disconnect(usb_intf);
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index b6de25eccc43..efaaa10f4dc4 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -16,6 +16,9 @@
 
 #define MT792x_MAX_INTERFACES	4
 #define MT792x_WTBL_SIZE	20
+#if MT792x_WTBL_SIZE > 128
+#error "MT792x_WTBL_SIZE must not exceed 128"
+#endif
 #define MT792x_WTBL_RESERVED	(MT792x_WTBL_SIZE - 1)
 #define MT792x_WTBL_STA		(MT792x_WTBL_RESERVED - MT792x_MAX_INTERFACES)
 /* Sentinel for a lazily-allocated wcid that has not yet been assigned a slot.
@@ -415,6 +418,9 @@ struct mt792x_dev {
 
 	struct work_struct ipv6_ns_work;
 	struct delayed_work mlo_pm_work;
+	struct work_struct clear_airtime_work;
+	spinlock_t wtbl_update_lock;
+	u32 wtbl_update_mask[MT792x_WTBL_SIZE];
 	/* IPv6 addresses for WoWLAN */
 	struct sk_buff_head ipv6_ns_list;
 
-- 
2.45.2


