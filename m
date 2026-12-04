Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A35E606A32C
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 02:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zBHxkeyk;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=hrhWwd8e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=98Nt5poFT3JAocX5TwIIIbp18nSMsB5/aFhy0aT5JuI=; b=zBHxkeyk6AkOhs
	1d4+TJzrsVQ7Uzko5MvzHUj7xgYglon1CfmiDaLCXd8dkLOfqemISyTesgAXGaQmHXNI7TdF65IOd
	ihBj+qZfQEzUyYq8oAQvpdx+G5F21PJ2RQZce6qvWYszZgqCnF+/J4CMQvOXXnfebWWlQz9w3coGR
	S+YwER94O+QWNQlz123ASyRlTdA0AH7qyeIV3+vOpsSdp6nB2mcUs9ytC6M5alUPHEWbp0LTr87G0
	4Fh94Zr69wvUfTBLHQkJZSlCguXVLuAOYiOVuqQUOw9CDm8q/i9SxIQq5Vaseyylc84CjyRcydnnM
	z6DNsoKF2t0kY2WQKVxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIgK-0000000GOUl-38fi;
	Fri, 04 Dec 2026 02:05:52 +0000
Received: from out-47.mta1.migadu.com ([2001:41d0:203:375::2f] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIgE-0000000GOTF-1R90
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 02:05:50 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=SE5klNCi2G0dHFc+qGP7Ep+IiGxtv4MDfnT8F7Gj07k=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796349944; v=1; x=1796954744;
 b=hrhWwd8edfjwuxRkDwiWW9ZR3bdefXGA+3Xm2s8kXts9IKN85LGvc/5d9SSfnsOPSVdFYQwJ
 z/7fFtJM8F9Ro4/pfIjssnWXa9C4SbpkpHN9pEg/0lJN+OcHbn0vqMDik8QzI+RsY+Rq4ZX8JKS
 UgYKRcoCjTrYB7yu+VXda8CU93fa3GbfHf9Dsfe976ZUMTWX49FTbYSYOK7dQ5EARbq043L9m6u
 BO7itfVq74sjfoOhv/4v2zSxe3b7xE0fhhi2QXt7YDZOe2kfV3IGxFx7a/O32cooTMgOur9QrNJ
 RRm1YSxqbTlC1IRXMr6+xT6awBixlhfSGaZd6e/oLV6PA==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 7b6e82a44a32ebdf;
	Fri, 04 Dec 2026 02:05:44 +0000
X-Mizu-Trace-ID: 7b6e82a44a32ebdf
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware handle TX block ack
Date: Thu,  3 Dec 2026 19:05:17 -0700
Message-ID: <20261204020518.10166-2-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204020518.10166-1-lucid_duck@justthetip.ca>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_180548_366230_6D29741C 
X-CRM114-Status: GOOD (  13.55  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Firmware 20261126 sets up block ack sessions itself. The driver still
has mac80211 start its own TX session, which replaces the firmware's
at the AP. The AP's reply never reaches mac80211, so mac80211 gives up
after a second and tears the session down. It tries again every 15
seconds, and throughput drops each time.

Stop starting TX sessions once the firmware sends its first block ack
report. The 15 second dips are gone on a Netgear A9000.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h |  1 +
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c      | 10 ++++++----
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c      |  7 +++++++
 drivers/net/wireless/mediatek/mt76/mt792x.h          |  1 +
 4 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 2ced2a526fb9..b178999996f1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -1103,6 +1103,7 @@ enum {
 	MCU_UNI_EVENT_ROC = 0x27,
 	MCU_UNI_EVENT_MBMC = 0x28,
 	MCU_UNI_EVENT_BSS_IS_ABSENCE = 0x29,
+	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,
 	MCU_UNI_EVENT_TX_DONE = 0x2d,
 	MCU_UNI_EVENT_THERMAL = 0x35,
 	MCU_UNI_EVENT_RSSI_MONITOR = 0x41,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 6d5abedcd507..2714a995ee37 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -946,7 +946,8 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 }
 EXPORT_SYMBOL_GPL(mt7925_mac_write_txwi);
 
-static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
+static void mt7925_tx_check_aggr(struct mt792x_dev *dev,
+				 struct ieee80211_sta *sta, struct sk_buff *skb,
 				 struct mt76_wcid *wcid)
 {
 	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
@@ -955,7 +956,7 @@ static void mt7925_tx_check_aggr(struct ieee80211_sta *sta, struct sk_buff *skb,
 	bool is_8023;
 	u16 fc, tid;
 
-	if (!sta)
+	if (!sta || dev->fw_ba_offload)
 		return;
 
 	link_sta = rcu_dereference(sta->link[wcid->link_id]);
@@ -1365,7 +1366,7 @@ void mt7925_txwi_free(struct mt792x_dev *dev, struct mt76_txwi_cache *t,
 	txwi = (__le32 *)mt76_get_txwi_ptr(mdev, t);
 	if (sta) {
 		if (likely(t->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-			mt7925_tx_check_aggr(sta, t->skb, wcid);
+			mt7925_tx_check_aggr(dev, sta, t->skb, wcid);
 
 		wcid_idx = wcid->idx;
 	} else {
@@ -1821,7 +1822,8 @@ void mt7925_usb_sdio_tx_complete_skb(struct mt76_dev *mdev,
 	sta = wcid_to_sta(wcid);
 
 	if (sta && likely(e->skb->protocol != cpu_to_be16(ETH_P_PAE)))
-		mt7925_tx_check_aggr(sta, e->skb, wcid);
+		mt7925_tx_check_aggr(container_of(mdev, struct mt792x_dev, mt76),
+				     sta, e->skb, wcid);
 	rcu_read_unlock();
 
 	skb_pull(e->skb, headroom);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index f01172f01984..b7413da2a2d1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -751,6 +751,13 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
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
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index b6de25eccc43..23c308ffcb15 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -393,6 +393,7 @@ struct mt792x_dev {
 	bool hif_resumed:1;
 	bool regd_change:1;
 	bool skip_wpdma_reinit:1;
+	bool fw_ba_offload;
 	wait_queue_head_t wait;
 
 	struct work_struct init_work;
-- 
2.56.1


