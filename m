Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0795606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jjDxJBXB;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=f9OT7xiD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FNVA23w3vLbH/LDGZxq36sxV2py5X3LT+8DLfIf1cUw=; b=jjDxJBXBKlIGk2kPokPYr6RfMx
	wE+hjOubBdGoX2vPhrbyIpw8hMphe3heHHyeu/Atu/WOk3A1a7eXRY2MwYkIkPfmzeDkkfBbiDht6
	queu//Izp1lVjfzLXtyR4KunQ7sYK2VHpIiKRQ5N0hYITU4w0ipPTGUqXWstiAgwZNE/j7c4kf4Wp
	V3ceidkJLdZhXFtlabK70hSjLP2Yf6jEjUI5uSBm5LS2jAgOBi3n44adVr8BpyerTOZfm0eWtwEql
	BMRRNK/12c3STH/sW5Nm771O4LMmtcrgBpshVSkIHZfzYccg2V9MOEZic3fXXCP8gVXjoMGVhHs2+
	G9+7abgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTzo-0000000AwFp-0cMu;
	Tue, 15 Dec 2026 14:59:16 +0000
Received: from [216.200.240.185] (helo=mailgw02.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyI-0000000AufU-16bU;
	Tue, 15 Dec 2026 14:57:48 +0000
X-UUID: d7b5e52cf89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=FNVA23w3vLbH/LDGZxq36sxV2py5X3LT+8DLfIf1cUw=;
	b=f9OT7xiDxwpz3t9Vl60ImOTwasSW6/RYQDA5gSqxjPj1kUt9iCB7ti8NLrCcNAxJ8q2YHY6iYivp939erZjZknUaLoPoZ2UaedFE2/DOSoSfMJiwcdSOeSDliE0CNTiyOFSHOR0Jx6Cz5EQCsLpPcJGVzz7RIUcYWWxUEagHRmg=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f53cba7c-615b-47e3-ad12-822787c0fd14,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:cfef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d7b5e52cf89711f1a170bf5142e12a73-20261215
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1415940649; Tue, 15 Dec 2026 07:57:26 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:22 +0800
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
Subject: [PATCH v2 17/22] wifi: mt76: mt7925: publish every link before sending any STA_REC
Date: Tue, 15 Dec 2026 22:57:06 +0800
Message-ID: <20261215145712.635341-18-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065742_530629_A16458F3 
X-CRM114-Status: GOOD (  20.65  )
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

The MLD setup TLV is built from msta->link[], so a STA_REC sent while
later links are missing carries a partial MLD. Publish every link first,
then program them primary first.

With every link in msta->link[], the MLD TLV no longer needs the pending
link parameter added by commit dd3f17ef69ed ("wifi: mt76: mt7925: keep
MLD membership consistent during link add"), nor the link of the STA_REC
being sent, so drop both.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mac.c   |  2 +-
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 45 ++++++++++++++-----
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 32 ++++---------
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  3 +-
 4 files changed, 44 insertions(+), 38 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index a404765c379b..27088c921610 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -1657,7 +1657,7 @@ mt7925_vif_connect_iter(void *priv, u8 *mac,
 					    true, NULL);
 		mt7925_mcu_sta_update(dev, NULL, vif,
 				      &mvif->sta.deflink, true,
-				      MT76_STA_INFO_STATE_NONE, NULL);
+				      MT76_STA_INFO_STATE_NONE);
 		mt7925_mcu_uni_add_beacon_offload(dev, hw, vif, true);
 	}
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index d5950bb8c297..6ca3fc196625 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -1272,7 +1272,7 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 
 	/* Raise this link's STA_REC to STATE_NONE, after its BSS_INFO. */
 	ret = mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
-				    MT76_STA_INFO_STATE_NONE, NULL);
+				    MT76_STA_INFO_STATE_NONE);
 	if (ret)
 		goto out_pm;
 
@@ -1345,12 +1345,12 @@ mt7925_mac_sec_link_sta_assoc(struct mt792x_dev *dev,
 		return -EINVAL;
 
 	ret = mt7925_mcu_sta_update(dev, pri_link_sta, vif, pri_mlink, true,
-				    MT76_STA_INFO_STATE_ASSOC, mlink);
+				    MT76_STA_INFO_STATE_ASSOC);
 	if (ret)
 		return ret;
 
 	return mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
-				     MT76_STA_INFO_STATE_ASSOC, mlink);
+				     MT76_STA_INFO_STATE_ASSOC);
 }
 
 static int
@@ -1362,6 +1362,9 @@ mt7925_mac_sta_add_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 	unsigned int link_id;
 	int err = 0;
 
+	/* Publish every link before sending any STA_REC, so the MLD setup TLV
+	 * describes the whole MLD.
+	 */
 	for_each_set_bit(link_id, &new_links, IEEE80211_MLD_MAX_NUM_LINKS) {
 		struct ieee80211_link_sta *link_sta;
 		struct mt792x_link_sta *mlink;
@@ -1397,16 +1400,36 @@ mt7925_mac_sta_add_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 			mt76_sta_txq_wcid_set(sta, mlink->wcid.idx);
 		}
 
-		/* published into msta->link[]; let the unwind path free it */
 		added_links |= BIT(link_id);
+	}
+
+	/* Configure the primary link first, it anchors the MLD. */
+	if (!err && msta->deflink_id != IEEE80211_LINK_UNSPECIFIED &&
+	    (added_links & BIT(msta->deflink_id))) {
+		struct mt792x_link_sta *mlink =
+			mt792x_sta_to_link(msta, msta->deflink_id);
+		struct ieee80211_link_sta *link_sta =
+			mt792x_sta_to_link_sta(vif, sta, msta->deflink_id);
+
+		err = mt7925_mac_link_sta_add(&dev->mt76, vif, link_sta, mlink);
+	}
+	for_each_set_bit(link_id, &added_links,
+			 IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct ieee80211_link_sta *link_sta;
+		struct mt792x_link_sta *mlink;
+
+		if (err)
+			break;
+		if (link_id == msta->deflink_id)
+			continue;
 
+		mlink = mt792x_sta_to_link(msta, link_id);
+		link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
 		err = mt7925_mac_link_sta_add(&dev->mt76, vif, link_sta,
 					      mlink);
-		if (!err && !is_deflink)
+		if (!err)
 			err = mt7925_mac_sec_link_sta_assoc(dev, vif, sta,
 							    link_sta, mlink);
-		if (err)
-			break;
 	}
 
 	if (err && added_links)
@@ -1519,7 +1542,7 @@ static void mt7925_mac_link_sta_assoc(struct mt76_dev *mdev,
 		memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
 
 	mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
-			      MT76_STA_INFO_STATE_ASSOC, NULL);
+			      MT76_STA_INFO_STATE_ASSOC);
 
 	mt792x_mutex_release(dev);
 }
@@ -1626,7 +1649,7 @@ static void mt7925_mac_link_sta_remove(struct mt76_dev *mdev,
 	mt76_connac_pm_wake(&dev->mphy, &dev->pm);
 
 	mt7925_mcu_sta_update(dev, link_sta, vif, mlink, false,
-			      MT76_STA_INFO_STATE_NONE, NULL);
+			      MT76_STA_INFO_STATE_NONE);
 	mt7925_mac_wtbl_update(dev, mlink->wcid.idx,
 			       MT_WTBL_UPDATE_ADM_COUNT_CLEAR);
 
@@ -2440,7 +2463,7 @@ mt7925_start_ap(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 
 	err = mt7925_mcu_sta_update(dev, NULL, vif,
 				    &mvif->sta.deflink, true,
-				    MT76_STA_INFO_STATE_NONE, NULL);
+				    MT76_STA_INFO_STATE_NONE);
 out:
 	mt792x_mutex_release(dev);
 
@@ -2632,7 +2655,7 @@ static void mt7925_vif_cfg_changed(struct ieee80211_hw *hw,
 	if (changed & BSS_CHANGED_ASSOC) {
 		mt7925_mcu_sta_update(dev, NULL, vif,
 				      &mvif->sta.deflink, true,
-				      MT76_STA_INFO_STATE_ASSOC, NULL);
+				      MT76_STA_INFO_STATE_ASSOC);
 		mt7925_mcu_set_beacon_filter(dev, vif, vif->cfg.assoc);
 		if (!vif->cfg.assoc)
 			mt792x_rx_group_pn_forget(vif);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 09aae60e089b..0d8857e2e4a5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -2624,9 +2624,7 @@ mt7925_mcu_sta_eht_mld_tlv(struct sk_buff *skb,
 static void
 mt7925_mcu_sta_mld_tlv(struct sk_buff *skb,
 		       struct ieee80211_vif *vif,
-		       struct ieee80211_sta *sta,
-		       struct mt792x_link_sta *mlink,
-		       struct mt792x_link_sta *pending)
+		       struct ieee80211_sta *sta)
 {
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
@@ -2642,13 +2640,8 @@ mt7925_mcu_sta_mld_tlv(struct sk_buff *skb,
 	mld = (struct sta_rec_mld *)tlv;
 	memcpy(mld->mac_addr, sta->addr, ETH_ALEN);
 
-	/* primary_id is the wcid of the primary link; the link being added is
-	 * not in msta->link[] yet.
-	 */
-	pri_mlink = (mlink && mlink->wcid.link_id == msta->deflink_id) ?
-		    mlink : mt792x_sta_to_link(msta, msta->deflink_id);
-	if (!pri_mlink && pending && pending->wcid.link_id == msta->deflink_id)
-		pri_mlink = pending;
+	/* primary_id is the wcid of the primary link */
+	pri_mlink = mt792x_sta_to_link(msta, msta->deflink_id);
 	if (!pri_mlink)
 		pri_mlink = &msta->deflink;
 
@@ -2675,13 +2668,7 @@ mt7925_mcu_sta_mld_tlv(struct sk_buff *skb,
 		if (link_id == msta->deflink_id)
 			continue;
 
-		/* the link being added is not in msta->link[] yet, the
-		 * caller passes it in as mlink or pending
-		 */
-		mlink_i = (mlink && mlink->wcid.link_id == link_id) ?
-			  mlink : mt792x_sta_to_link(msta, link_id);
-		if (!mlink_i && pending && pending->wcid.link_id == link_id)
-			mlink_i = pending;
+		mlink_i = mt792x_sta_to_link(msta, link_id);
 		if (!mlink_i || mlink_i == pri_mlink)
 			continue;
 
@@ -2714,8 +2701,7 @@ mt7925_mcu_sta_remove_tlv(struct sk_buff *skb)
 
 static int
 mt7925_mcu_sta_cmd(struct mt76_phy *phy,
-		   struct mt76_sta_cmd_info *info,
-		   struct mt792x_link_sta *pending)
+		   struct mt76_sta_cmd_info *info)
 {
 	struct mt792x_vif *mvif = (struct mt792x_vif *)info->vif->drv_priv;
 	struct ieee80211_bss_conf *link_conf;
@@ -2761,8 +2747,7 @@ mt7925_mcu_sta_cmd(struct mt76_phy *phy,
 		if (info->state != MT76_STA_INFO_STATE_NONE &&
 		    ieee80211_vif_is_mld(info->vif)) {
 			mt7925_mcu_sta_mld_tlv(skb, info->vif,
-					       info->link_sta->sta, mlink,
-					       pending);
+					       info->link_sta->sta);
 
 			mt7925_mcu_sta_eht_mld_tlv(skb, info->vif, info->link_sta->sta);
 		}
@@ -2795,8 +2780,7 @@ int mt7925_mcu_sta_update(struct mt792x_dev *dev,
 			  struct ieee80211_vif *vif,
 			  struct mt792x_link_sta *mlink,
 			  bool enable,
-			  enum mt76_sta_info_state state,
-			  struct mt792x_link_sta *pending)
+			  enum mt76_sta_info_state state)
 {
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	int rssi = -ewma_rssi_read(&mvif->bss_conf.rssi);
@@ -2814,7 +2798,7 @@ int mt7925_mcu_sta_update(struct mt792x_dev *dev,
 	info.wcid = &mlink->wcid;
 	info.newly = state != MT76_STA_INFO_STATE_ASSOC;
 
-	return mt7925_mcu_sta_cmd(&dev->mphy, &info, pending);
+	return mt7925_mcu_sta_cmd(&dev->mphy, &info);
 }
 
 int mt7925_mcu_set_beacon_filter(struct mt792x_dev *dev,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index df4891f815cf..873e648b6827 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -330,8 +330,7 @@ int mt7925_mcu_sta_update(struct mt792x_dev *dev,
 			  struct ieee80211_vif *vif,
 			  struct mt792x_link_sta *mlink,
 			  bool enable,
-			  enum mt76_sta_info_state state,
-			  struct mt792x_link_sta *pending);
+			  enum mt76_sta_info_state state);
 int mt7925_mcu_set_chan_info(struct mt792x_phy *phy, u16 tag);
 int mt7925_mcu_set_tx(struct mt792x_dev *dev, struct ieee80211_bss_conf *bss_conf);
 int mt7925_mcu_set_eeprom(struct mt792x_dev *dev);
-- 
2.45.2


