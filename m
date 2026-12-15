Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C08606A326
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QiqNTVvl;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=ACHA0wP+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+96hZNhhpa34C70b+p7YqxPk4bntXo7K0esHyXjLIPA=; b=QiqNTVvlz4z8uv7nVG5+U3pyr3
	Tn4uybAq9kdg14rOqsaRzaXZduYo4APZ5Sh500h7u8rEJE8rgps0GDPRG5pHSHcZADS8o5M6s2bCt
	lxi1HKxfWDAtCVe7jD2SCqmeSFMuTI5SmX7o4l+UFM+OJaiPwTH8Y9EFhxo5Uh3HNMVg1ihgzs9eX
	IyBYzgZbR8cxstg8DpL2K2vFP8T5xIhLL79vt9RfJnkOrJc/BLYIi2rhWFyiewcufrTBDK0rRBbY1
	G3TLypLuMumNSnkyHA2NhUh0LDOrKELjhRoBLU6D/2U8gYSypIpSHLq0XlNcgvxvmXDgUznnvA5E2
	/cLP1yLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyK-0000000Aur4-1tod;
	Tue, 15 Dec 2026 14:57:44 +0000
Received: from [216.200.240.184] (helo=mailgw01.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTy6-0000000AubL-2h8f;
	Tue, 15 Dec 2026 14:57:31 +0000
X-UUID: d6b38c10f89711f1a36277631523a8d6-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=+96hZNhhpa34C70b+p7YqxPk4bntXo7K0esHyXjLIPA=;
	b=ACHA0wP+rBrqsvKn6z7YrpCmHRH1eGaldzPvRT3RY1mzwVHmxk8hXcgAzNzfuWO3YKWWqSYctlF1B6zvfDGTyF7cELoBlZ1Er4lwNo0b2iG1nLWYjzm8xHVPiy0nKSV5SJIw3UJ+u7jfOhKeeZ8VzzVEb1Jzxbxu5BG4gNoeqtc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:74a10401-db6a-4725-8304-66502c6142a0,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:8ea3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d6b38c10f89711f1a36277631523a8d6-20261215
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1398925136; Tue, 15 Dec 2026 07:57:25 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:22 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 19/22] wifi: mt76: mt7925: apply FW-reported MLO link state
Date: Tue, 15 Dec 2026 22:57:08 +0800
Message-ID: <20261215145712.635341-20-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065730_699092_776B523F 
X-CRM114-Status: GOOD (  19.29  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Handle the UNI STA_REC event (0x0f) carrying the MLO link-state TLV
(tag 0x27) and apply the reported ACTIVE/INACTIVE state to
vif->active_links via ieee80211_set_active_links_async().

Keep the reported state in mvif->fw_active_links and build each request
from it: vif->active_links changes only once the async work runs, so a
second event would undo the first. Leave out the links mac80211 cannot
use, such as dormant ones, as it silently drops a set holding one, and
warn once when one shows up. An empty set is not sent.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |   1 +
 .../net/wireless/mediatek/mt76/mt7925/main.c  |   4 +
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 107 ++++++++++++++++++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  23 ++++
 drivers/net/wireless/mediatek/mt76/mt792x.h   |   4 +
 5 files changed, 139 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 9f6695628d9b..35ed60962066 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -1100,6 +1100,7 @@ enum {
 	MCU_UNI_EVENT_BSS_BEACON_LOSS = 0x0c,
 	MCU_UNI_EVENT_PS_SYNC = 0x0d,
 	MCU_UNI_EVENT_SCAN_DONE = 0x0e,
+	MCU_UNI_EVENT_STAREC = 0x0f,
 	MCU_UNI_EVENT_RDD_REPORT = 0x11,
 	MCU_UNI_EVENT_SAP = 0x1c,
 	MCU_UNI_EVENT_ROC = 0x27,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index a0ece6e9c350..39e5b656117d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -508,6 +508,8 @@ mt7925_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	mvif->sta.vif = mvif;
 	mvif->deflink_id = IEEE80211_LINK_UNSPECIFIED;
 	mvif->mlo_pm_state = MT792x_MLO_LINK_DISASSOC;
+	mvif->fw_active_links = U16_MAX;
+	mvif->fw_unusable_links = 0;
 
 	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink,
 				      true, 0);
@@ -1859,6 +1861,8 @@ void mt7925_mac_sta_remove(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 	}
 
 	mvif->mlo_pm_state = MT792x_MLO_LINK_DISASSOC;
+	mvif->fw_active_links = U16_MAX;
+	mvif->fw_unusable_links = 0;
 }
 EXPORT_SYMBOL_GPL(mt7925_mac_sta_remove);
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 78786e21dff7..855328da6c45 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -837,6 +837,110 @@ mt7925_mcu_handle_mbmc_event(struct mt792x_dev *dev, struct sk_buff *skb)
 	}
 }
 
+/* Apply the link state reported by firmware to the vif active links. */
+static void
+mt7925_mcu_starec_link_state(struct mt792x_dev *dev, u16 wlan_idx,
+			     struct mt7925_starec_mlo_link_state_tlv *state)
+{
+	struct mt792x_link_sta *mlink;
+	struct ieee80211_vif *vif;
+	struct mt792x_vif *mvif;
+	struct mt792x_sta *msta;
+	struct mt76_wcid *wcid;
+	u16 links, unusable;
+	u8 link_id;
+
+	rcu_read_lock();
+
+	wcid = mt76_wcid_ptr(dev, wlan_idx);
+	if (!wcid || !wcid->sta)
+		goto out;
+
+	mlink = container_of(wcid, struct mt792x_link_sta, wcid);
+	msta = mlink->sta;
+	if (!msta || !msta->vif)
+		goto out;
+
+	vif = container_of((void *)msta->vif, struct ieee80211_vif, drv_priv);
+	if (!ieee80211_vif_is_mld(vif))
+		goto out;
+
+	mvif = (struct mt792x_vif *)vif->drv_priv;
+	link_id = wcid->link_id;
+
+	/* Build on the reported state, not on vif->active_links, which the
+	 * async work updates only later. U16_MAX: no event since association.
+	 */
+	links = mvif->fw_active_links;
+	if (links == U16_MAX)
+		links = vif->active_links;
+
+	switch (state->link_state) {
+	case MT7925_MLO_LINK_STATE_ACTIVE:
+		links |= BIT(link_id);
+		break;
+	case MT7925_MLO_LINK_STATE_INACTIVE:
+		links &= ~BIT(link_id);
+		break;
+	default:
+		/* unknown state, leave the links as they are */
+		goto out;
+	}
+
+	mvif->fw_active_links = links;
+
+	/* mac80211 silently drops a set with an unusable (e.g. dormant)
+	 * link, so leave it out and keep it in fw_active_links.
+	 */
+	unusable = links & ~ieee80211_vif_usable_links(vif);
+	if (unusable & ~mvif->fw_unusable_links)
+		dev_warn(dev->mt76.dev, "FW active links 0x%x, usable 0x%x\n",
+			 links, ieee80211_vif_usable_links(vif));
+	mvif->fw_unusable_links = unusable;
+	links &= ~unusable;
+
+	/* mac80211 rejects an empty set, wait for the next ACTIVE event */
+	if (links)
+		ieee80211_set_active_links_async(vif, links);
+
+out:
+	rcu_read_unlock();
+}
+
+static void
+mt7925_mcu_starec_event(struct mt792x_dev *dev, struct sk_buff *skb)
+{
+	struct mt7925_uni_starec_event *event;
+	struct tlv *tlv;
+	u16 wlan_idx;
+	u32 tlv_len;
+
+	if (skb->len < sizeof(struct mt7925_mcu_rxd) + sizeof(event->hdr))
+		return;
+
+	skb_pull(skb, sizeof(struct mt7925_mcu_rxd));
+	event = (struct mt7925_uni_starec_event *)skb->data;
+	wlan_idx = le16_to_cpu(event->hdr.wlan_idx);
+
+	tlv = (struct tlv *)event->tlv;
+	tlv_len = skb->len - sizeof(event->hdr);
+
+	mt7925_for_each_tlv(tlv, tlv_len) {
+		switch (le16_to_cpu(tlv->tag)) {
+		case MT7925_STAREC_TAG_MLO_LINK_STATE:
+			if (le16_to_cpu(tlv->len) <
+			    sizeof(struct mt7925_starec_mlo_link_state_tlv))
+				break;
+
+			mt7925_mcu_starec_link_state(dev, wlan_idx,
+						     (void *)tlv);
+			break;
+		default:
+			break;
+		}
+	}
+}
+
 static void
 mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 				    struct sk_buff *skb)
@@ -873,6 +977,9 @@ mt7925_mcu_uni_rx_unsolicited_event(struct mt792x_dev *dev,
 	case MCU_UNI_EVENT_BSS_IS_ABSENCE:
 		mt7925_p2p_mcu_bss_is_absence_event(dev, skb);
 		break;
+	case MCU_UNI_EVENT_STAREC:
+		mt7925_mcu_starec_event(dev, skb);
+		break;
 	case MCU_UNI_EVENT_RSSI_MONITOR:
 		mt7925_mcu_rssi_monitor_event(dev, skb);
 		break;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index 873e648b6827..ca098f832fc8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -129,6 +129,29 @@ struct mt7925_uni_beacon_loss_event {
 	struct mt7925_beacon_loss_tlv beacon_loss;
 } __packed;
 
+/* STA_REC event: MLO link state */
+#define MT7925_STAREC_TAG_MLO_LINK_STATE	0x27
+
+/* link_state values */
+#define MT7925_MLO_LINK_STATE_ACTIVE		0
+#define MT7925_MLO_LINK_STATE_INACTIVE		1
+
+struct mt7925_starec_mlo_link_state_tlv {
+	__le16 tag;
+	__le16 len;
+	u8 link_state;
+	u8 reason;
+	u8 pad[2];
+} __packed;
+
+struct mt7925_uni_starec_event {
+	struct {
+		__le16 wlan_idx;
+		u8 pad[2];
+	} __packed hdr;
+	u8 tlv[];
+} __packed;
+
 struct mt7925_uni_rssi_monitor_event {
 		__le16 tag;
 		__le16 len;
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index e8523fe59a1d..0fbcd407645e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -296,6 +296,10 @@ struct mt792x_vif {
 	u8 roc_token; /* token of the last ROC this vif requested */
 	bool gtk_rekey_offload;
 	u16 valid_links;
+	/* Links the firmware reports active, U16_MAX before the first report */
+	u16 fw_active_links;
+	/* Links of fw_active_links left out as unusable */
+	u16 fw_unusable_links;
 	u8 deflink_id;
 	enum mt792x_mlo_pm_state mlo_pm_state;
 
-- 
2.45.2


