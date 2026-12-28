Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA8A606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 02:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dGigfk9N;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=oiADCEiC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YzssWYQCrGm5BOKA/UcACWrYCfKILeIyTCNJebiMFDY=; b=dGigfk9Ncglf8q
	wl/JVDko54zuc3MT6eqXtKWewfwmtsC2kcXCiXBIM1a3JkJVxemq+VlDzidzDEJagkUO1M5xUNzQa
	LYHTiKe8yRa3F0Rjf6Ezjj6FvkS6YT/F3V8VM5fGW69UWJ2WVG+JiwJ2sU6QwSsG+I6Nx7wp7SClL
	0NWeASQGVIjZ9FJrmEX9EcBi7qsCn6GmujAEXACQ1sB1B+PO4l+wP7YIhZaX4irX0Pch7yYfx7ue8
	uW/yJpdgGE/kHPIrHNDXp9WAskfBN7CkXKUSgcM42rEavT1pnuaT1Eq01mEqohAONfr0HzevgXi/8
	VIlDCiGWaQ3EAJRAky/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0eG-00000001TKH-3hJ4;
	Mon, 28 Dec 2026 02:39:44 +0000
Received: from out-84.mta1.migadu.com ([2001:41d0:203:375::54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0eE-00000001THK-0JL6
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 02:39:43 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=zWljD9OAN0MdzPpADeQRae1CqfIgcFCLIdQq0atvgMs=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425579; v=1; x=1799030379;
 b=oiADCEiChDlU1DMuE1OfBcih5ghIDteVGDbc1la7Zxcbv2zVP15MeuOmhUqsJTFl7uKuS7k+
 cpKcQOHS0SvHJ0ITYGNp1SdUl4wXROsVCmO5K/b1nPChwVN55/myT1nJc1TKpS7XMAE8YmwCIZA
 FL4TNEJ049TQwoO0OaRGyFAXjEJLUHptu0QmV37XTTWOMyMUJSd29QY6Wg2yK73ADEZnGJuPV1e
 +JyIFS6NEPon/qeh0qjn/PpZFd5vu3n6G3d1OXomUoFL8A9DogGO8vvHYyN6nbYaCj6ydDiCKjf
 w9vtRrm/pz9pKDZlq8S4xHiVwC1Uov0XhEiqrxNugRgug==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 98aaca4c2674a28d;
	Mon, 28 Dec 2026 02:39:39 +0000
X-Mizu-Trace-ID: 98aaca4c2674a28d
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
Subject: [PATCH mt76 v2 2/2] wifi: mt76: mt7925: reorder RX frames for firmware block ack sessions
Date: Sun, 27 Dec 2026 19:39:23 -0700
Message-ID: <20261228023923.88006-3-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228023923.88006-1-lucid_duck@justthetip.ca>
References: <20261228023923.88006-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_183942_283016_6C3C2C31 
X-CRM114-Status: GOOD (  14.90  )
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

The firmware also answers the AP's block ack requests itself, so
mac80211 never sees them and never puts the received frames back in
order. Download drops.

The firmware does report each session it starts or stops. Use those
reports to start and stop the reordering.

MT7925 on PCIe, 5 GHz download in Mbit/s:

    patch 1 only    408, 469
    both patches    723, 788, 798, 808

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 87 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 26 ++++++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  2 +
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  3 +
 7 files changed, 123 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index 88d3eecd89a1..f15931577a7e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -321,6 +321,8 @@ int mt7925_register_device(struct mt792x_dev *dev)
 #endif
 	skb_queue_head_init(&dev->phy.scan_event_list);
 	skb_queue_head_init(&dev->coredump.msg_list);
+	INIT_WORK(&dev->ba_offload_work, mt7925_ba_offload_work);
+	skb_queue_head_init(&dev->ba_offload_events);
 
 	INIT_WORK(&dev->reset_work, mt7925_mac_reset_work);
 	wiphy_work_init(&dev->reset_vif_work, mt7925_mac_reset_vif_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 7c9928a78af6..885ea6ead6f0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -989,6 +989,11 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 		 * would replace the firmware's at the peer and then time out.
 		 */
 		dev->fw_ba_offload = true;
+		if (test_bit(MT76_STATE_RUNNING, &dev->mphy.state)) {
+			skb_queue_tail(&dev->ba_offload_events, skb);
+			ieee80211_queue_work(mt76_hw(dev), &dev->ba_offload_work);
+			return;
+		}
 		break;
 	case MCU_UNI_EVENT_BSS_BEACON_LOSS:
 		mt7925_mcu_connection_loss_event(dev, skb);
@@ -1027,6 +1032,88 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 	dev_kfree_skb(skb);
 }
 
+static void
+mt7925_mcu_ba_offload_rx(struct mt792x_dev *dev, struct tlv *tlv)
+{
+	struct mt7925_mcu_rx_addba_tlv *addba = (void *)tlv;
+	struct mt7925_mcu_rx_delba_tlv *delba = (void *)tlv;
+	u16 tag = le16_to_cpu(tlv->tag), len = le16_to_cpu(tlv->len);
+	struct mt76_wcid *wcid;
+	u16 idx;
+	u8 tid;
+
+	if (tag == UNI_EVENT_BA_OFFLOAD_RX_ADDBA && len >= sizeof(*addba)) {
+		idx = le16_to_cpu(addba->wlan_idx);
+		tid = addba->tid;
+	} else if (tag == UNI_EVENT_BA_OFFLOAD_RX_DELBA &&
+		   len >= sizeof(*delba)) {
+		idx = le16_to_cpu(delba->wlan_idx);
+		tid = delba->tid;
+	} else {
+		return;
+	}
+
+	if (idx >= MT76_N_WCIDS || tid >= IEEE80211_NUM_TIDS)
+		return;
+
+	mt792x_mutex_acquire(dev);
+	wcid = rcu_dereference_protected(dev->mt76.wcid[idx],
+					 lockdep_is_held(&dev->mt76.mutex));
+	if (wcid && wcid->sta) {
+		struct mt792x_link_sta *mlink;
+
+		/* Reorder on the station's default link, as ampdu_action does */
+		mlink = container_of(wcid, struct mt792x_link_sta, wcid);
+		wcid = &mlink->sta->deflink.wcid;
+
+		if (tag == UNI_EVENT_BA_OFFLOAD_RX_ADDBA)
+			mt76_rx_aggr_start(&dev->mt76, wcid, tid,
+					   le16_to_cpu(addba->ssn) >> 4,
+					   le16_to_cpu(addba->win_size));
+		else
+			mt76_rx_aggr_stop(&dev->mt76, wcid, tid);
+	}
+	mt792x_mutex_release(dev);
+}
+
+static void
+mt7925_mcu_ba_offload_event(struct mt792x_dev *dev, struct sk_buff *skb)
+{
+	struct tlv *tlv;
+	u32 tlv_len;
+
+	if (!skb_pull(skb, sizeof(struct mt7925_mcu_rxd) + 4))
+		return;
+
+	tlv_len = skb->len;
+	tlv = (struct tlv *)skb->data;
+
+	while (tlv_len >= sizeof(*tlv) &&
+	       le16_to_cpu(tlv->len) >= sizeof(*tlv) &&
+	       le16_to_cpu(tlv->len) <= tlv_len) {
+		mt7925_mcu_ba_offload_rx(dev, tlv);
+
+		tlv_len -= le16_to_cpu(tlv->len);
+		tlv = (struct tlv *)((u8 *)tlv + le16_to_cpu(tlv->len));
+	}
+}
+
+/* The firmware reports the receive block ack sessions it agreed to and
+ * tore down. mac80211 never saw those ADDBA requests, so start and stop
+ * the reordering here instead.
+ */
+void mt7925_ba_offload_work(struct work_struct *work)
+{
+	struct mt792x_dev *dev = container_of(work, struct mt792x_dev,
+					      ba_offload_work);
+	struct sk_buff *skb;
+
+	while ((skb = skb_dequeue(&dev->ba_offload_events))) {
+		mt7925_mcu_ba_offload_event(dev, skb);
+		dev_kfree_skb(skb);
+	}
+}
+
 void mt7925_mcu_rx_event(struct mt792x_dev *dev, struct sk_buff *skb)
 {
 	struct mt7925_mcu_rxd *rxd;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index f188a3c67d60..5b59d4f62d64 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -41,6 +41,32 @@ struct mt7925_mcu_rxd {
 	u8 tlv[];
 };
 
+enum {
+	UNI_EVENT_BA_OFFLOAD_RX_ADDBA = 0,
+	UNI_EVENT_BA_OFFLOAD_RX_DELBA = 1,
+	UNI_EVENT_BA_OFFLOAD_TX_ADDBA = 2,
+};
+
+struct mt7925_mcu_rx_addba_tlv {
+	__le16 tag;
+	__le16 len;
+	__le16 wlan_idx;
+	__le16 win_size;
+	__le16 timeout;
+	__le16 ssn;	/* sequence control, the SSN in bits 4-15 */
+	u8 token;
+	u8 tid;
+	u8 rsv[2];
+} __packed;
+
+struct mt7925_mcu_rx_delba_tlv {
+	__le16 tag;
+	__le16 len;
+	__le16 wlan_idx;
+	u8 tid;
+	u8 rsv;
+} __packed;
+
 struct mt7925_mcu_uni_event {
 	u8 cid;
 	u8 pad[3];
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index ee58bad0ea3e..657569b198e7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -440,6 +440,7 @@ void mt7925_mcu_set_suspend_iter(void *priv, u8 *mac,
 void mt7925_connac_mcu_set_suspend_iter(void *priv, u8 *mac,
 					struct ieee80211_vif *vif);
 void mt7925_set_ipv6_ns_work(struct work_struct *work);
+void mt7925_ba_offload_work(struct work_struct *work);
 void mt7925_nan_deferred_work(struct work_struct *work);
 
 int mt7925_mcu_set_sniffer(struct mt792x_dev *dev, struct ieee80211_vif *vif,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
index b99d4e148d61..047fc5ff8236 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
@@ -120,6 +120,8 @@ static void mt7925e_unregister_device(struct mt792x_dev *dev)
 	mt76_unregister_device(&dev->mt76);
 	set_bit(MT76_REMOVED, &dev->mphy.state);
 	cancel_work_sync(&dev->reset_work);
+	cancel_work_sync(&dev->ba_offload_work);
+	skb_queue_purge(&dev->ba_offload_events);
 	if (is_mt7928(&dev->mt76))
 		cancel_delayed_work_sync(&dev->perf.work);
 	mt792x_reset_vif_work_cancel(dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index 86ff336c8523..d84ece706b23 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -386,6 +386,8 @@ static void mt7925u_disconnect(struct usb_interface *usb_intf)
 		mt792xu_reset_work_cleanup(dev);
 		cancel_work_sync(&dev->nan_deferred_work);
 		cancel_work_sync(&dev->clear_airtime_work);
+		cancel_work_sync(&dev->ba_offload_work);
+		skb_queue_purge(&dev->ba_offload_events);
 	}
 
 	mt792xu_disconnect(usb_intf);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 8607ea379af2..cbfb79307fb0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -486,6 +486,9 @@ struct mt792x_dev {
 	/* IPv6 addresses for WoWLAN */
 	struct sk_buff_head ipv6_ns_list;
 
+	struct work_struct ba_offload_work;
+	struct sk_buff_head ba_offload_events;
+
 	enum environment_cap country_ie_env;
 	u32 backup_l1;
 	u32 backup_l2;
-- 
2.56.1


