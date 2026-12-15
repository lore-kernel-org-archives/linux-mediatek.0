Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11C4606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1NVLV0oR;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hRLpxFJe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q57IXm4IC+jaoTTMJUh54sn36UWCqOxbrvAT7MB65Lo=; b=1NVLV0oRwLXlquXFVvXMN1ibxD
	zpajlcAq91Wpn73vJ2FuG+KQi2JrEUbGfBjCj/0s3N4CKYv7SFmXjV6h/Q7MkFcMaPNbkbGNPXKFc
	UFGldP90tmzmMNeyat+PSrPumcjbmShFyjfuaPQ53ebEkmkhXqsK6c8Wbgl+yeYwLFCwn3WCrZJz6
	2cuYWHAE4nDf89l4GusakJ3KE66/iAwSbD+7pYOb4v8yXZjlE68+BSAH9wVCWXGlwV/xP+V5X/pHE
	aB5i7FH3cELnl505wMl1IPhTn8XweVFDy/Q9fvkOY5ahrw0gOOrBpoyBzBcF9Toei4A+iM1RugIUo
	ZrmLWZww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyh-0000000AvDD-4C7l;
	Tue, 15 Dec 2026 14:58:08 +0000
Received: from [216.200.240.185] (helo=mailgw02.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyE-0000000AufU-3d0C;
	Tue, 15 Dec 2026 14:57:42 +0000
X-UUID: d6f99598f89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=Q57IXm4IC+jaoTTMJUh54sn36UWCqOxbrvAT7MB65Lo=;
	b=hRLpxFJeygYLX3q+9+tzYDquvlC5fRx7J4o5K25BWyo6yidsjIwIhI0tI3XP/r0ip3xmNrnSApsO3W06YN1mS/ALO8XS9hIZQDZV7FioVPFwEhbwhk1pq6cQjynZXeaw8z/d76rCoOl9fHDzwNHIZxD4hsRF3M0T2ZydRWWukDQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:aceb7279-26ae-4d7d-af0c-a344d821d949,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:a3ef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d6f99598f89711f1a170bf5142e12a73-20261215
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 404043348; Tue, 15 Dec 2026 07:57:25 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:21 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:21 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 12/22] wifi: mt76: mt7925: describe the whole MLD in the STA/BSS MLD TLVs
Date: Tue, 15 Dec 2026 22:57:01 +0800
Message-ID: <20261215145712.635341-13-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065739_275432_E1208D1B 
X-CRM114-Status: GOOD (  19.76  )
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

The firmware drops a per-link STA_REC update with link_num == 1, so
mid-add links were never registered. Describe every existing link in
the MLD TLV (now up to 3 links), and limit EMLSR to fewer than 3 links.
Keep recording the link of the secondary entry in msta->seclink_id, so
that mt7925_mac_sta_deflink_move() still prefers it.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 107 +++++++++---------
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |   2 +-
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  11 ++
 3 files changed, 63 insertions(+), 57 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 5e5a97551061..d5239d12db76 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -2613,7 +2613,7 @@ mt7925_mcu_sta_eht_mld_tlv(struct sk_buff *skb,
 		  (ext_capa->eml_capabilities & (IEEE80211_EML_CAP_EML_PADDING_DELAY |
 						IEEE80211_EML_CAP_EML_TRANSITION_DELAY));
 
-	if (eml_cap & IEEE80211_EML_CAP_EMLSR_SUPP) {
+	if (mt7925_mlo_is_emlsr(mvif->phy, vif)) {
 		eht_mld->eml_cap[0] = u16_get_bits(eml_cap, GENMASK(7, 0));
 		eht_mld->eml_cap[1] = u16_get_bits(eml_cap, GENMASK(15, 8));
 	} else {
@@ -2625,86 +2625,77 @@ static void
 mt7925_mcu_sta_mld_tlv(struct sk_buff *skb,
 		       struct ieee80211_vif *vif,
 		       struct ieee80211_sta *sta,
-		       struct mt792x_bss_conf *mconf,
 		       struct mt792x_link_sta *mlink,
 		       struct mt792x_link_sta *pending)
 {
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
-	struct mt792x_link_sta *mlink_pri = NULL;
-	struct mt792x_bss_conf *mconf_pri = NULL;
 	struct mt792x_dev *dev = mvif->phy->dev;
-	unsigned long valid = msta->valid_links;
+	unsigned long valid = mvif->valid_links;
+	struct mt792x_link_sta *pri_mlink;
+	struct mt792x_bss_conf *mconf;
+	unsigned int link_id, cnt = 0;
 	struct sta_rec_mld *mld;
-	unsigned int link_id;
 	struct tlv *tlv;
-	u8 max_links;
-	u8 cnt = 0;
-
-	if (msta->deflink_id != IEEE80211_LINK_UNSPECIFIED) {
-		mlink_pri = mt792x_sta_to_link(msta, msta->deflink_id);
-		mconf_pri = mt792x_vif_to_link(mvif, msta->deflink_id);
-	}
-
-	/* If caller is operating on deflink, reuse its mconf as primary. */
-	if (!mlink_pri && mlink == &msta->deflink) {
-		mlink_pri = mlink;
-		mconf_pri = mconf;
-	}
-
-	if (!mlink_pri) {
-		dev_warn_ratelimited(dev->mt76.dev,
-				     "mt7925: MLD_TLV_LINK skip (no primary mconf) sta=%pM\n",
-			sta->addr);
-		return;
-	}
 
 	tlv = mt76_connac_mcu_add_tlv(skb, STA_REC_MLD, sizeof(*mld));
 	mld = (struct sta_rec_mld *)tlv;
 	memcpy(mld->mac_addr, sta->addr, ETH_ALEN);
 
-	mld->primary_id = cpu_to_le16(mlink_pri->wcid.idx);
-	mld->wlan_id = cpu_to_le16(mlink_pri->wcid.idx);
-
-	/* Always encode primary link first. */
-	mld->link[cnt].wlan_id = cpu_to_le16(mlink_pri->wcid.idx);
-	mld->link[cnt++].bss_idx = mconf_pri->mt76.idx;
-
-	max_links = ARRAY_SIZE(mld->link);
-
-	/* A link being added is not set in msta->valid_links yet */
-	if (pending && pending != mlink_pri)
-		valid |= BIT(pending->wcid.link_id);
+	/* primary_id is the wcid of the primary link; the link being added is
+	 * not in msta->link[] yet.
+	 */
+	pri_mlink = (mlink && mlink->wcid.link_id == msta->deflink_id) ?
+		    mlink : mt792x_sta_to_link(msta, msta->deflink_id);
+	if (!pri_mlink && pending && pending->wcid.link_id == msta->deflink_id)
+		pri_mlink = pending;
+	if (!pri_mlink)
+		pri_mlink = &msta->deflink;
+
+	mld->primary_id = cpu_to_le16(pri_mlink->wcid.idx);
+	/* secondary defaults to primary for a single link */
+	mld->secondary_id = cpu_to_le16(pri_mlink->wcid.idx);
+	mld->wlan_id = cpu_to_le16(pri_mlink->wcid.idx);
+
+	/* Describe every link, primary first; firmware ignores an MLD TLV
+	 * with link_num == 1.
+	 */
+	mconf = mt792x_vif_to_link(mvif, msta->deflink_id);
+	mld->link[cnt].wlan_id = cpu_to_le16(pri_mlink->wcid.idx);
+	mld->link[cnt++].bss_idx = mconf->mt76.idx;
 
+	/* mt7925_mac_sta_deflink_move() prefers the secondary link */
 	msta->seclink_id = IEEE80211_LINK_UNSPECIFIED;
 	for_each_set_bit(link_id, &valid, IEEE80211_MLD_MAX_NUM_LINKS) {
-		struct mt792x_link_sta *mlink_sec;
-		struct mt792x_bss_conf *mconf_sec;
+		struct mt792x_link_sta *mlink_i;
 
-		if (cnt == max_links)
+		if (cnt == ARRAY_SIZE(mld->link))
 			break;
 
 		if (link_id == msta->deflink_id)
 			continue;
 
-		mlink_sec = mt792x_sta_to_link(msta, link_id);
-		if (!mlink_sec && pending && link_id == pending->wcid.link_id)
-			mlink_sec = pending;
-		if (!mlink_sec || mlink_sec == mlink_pri)
+		/* the link being added is not in msta->link[] yet, the
+		 * caller passes it in as mlink or pending
+		 */
+		mlink_i = (mlink && mlink->wcid.link_id == link_id) ?
+			  mlink : mt792x_sta_to_link(msta, link_id);
+		if (!mlink_i && pending && pending->wcid.link_id == link_id)
+			mlink_i = pending;
+		if (!mlink_i || mlink_i == pri_mlink)
 			continue;
 
-		mconf_sec = rcu_dereference_protected(mvif->link_conf[link_id],
-						      lockdep_is_held(&dev->mt76.mutex));
-		if (!mconf_sec)
+		mconf = mt76_dereference(mvif->link_conf[link_id], &dev->mt76);
+		if (!mconf)
 			continue;
 
 		if (cnt == 1) {
-			mld->secondary_id = cpu_to_le16(mlink_sec->wcid.idx);
+			mld->secondary_id = cpu_to_le16(mlink_i->wcid.idx);
 			msta->seclink_id = link_id;
 		}
 
-		mld->link[cnt].wlan_id = cpu_to_le16(mlink_sec->wcid.idx);
-		mld->link[cnt++].bss_idx = mconf_sec->mt76.idx;
+		mld->link[cnt].wlan_id = cpu_to_le16(mlink_i->wcid.idx);
+		mld->link[cnt++].bss_idx = mconf->mt76.idx;
 	}
 
 	mld->link_num = cnt;
@@ -2766,10 +2757,12 @@ mt7925_mcu_sta_cmd(struct mt76_phy *phy,
 					    info->vif, info->rcpi,
 					    info->state);
 
-		if (info->state != MT76_STA_INFO_STATE_NONE) {
+		/* A non-MLD vif needs no MLD TLVs */
+		if (info->state != MT76_STA_INFO_STATE_NONE &&
+		    ieee80211_vif_is_mld(info->vif)) {
 			mt7925_mcu_sta_mld_tlv(skb, info->vif,
-					       info->link_sta->sta,
-					       mconf, mlink, pending);
+					       info->link_sta->sta, mlink,
+					       pending);
 
 			mt7925_mcu_sta_eht_mld_tlv(skb, info->vif, info->link_sta->sta);
 		}
@@ -3508,8 +3501,10 @@ mt7925_mcu_bss_mld_tlv(struct sk_buff *skb,
 	mld->own_mld_id = mconf->mt76.idx + 32;
 	mld->remap_idx = 0xff;
 
-	if ((phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_EML_EN)) &&
-	    (vif->cfg.eml_cap & IEEE80211_EML_CAP_EMLSR_SUPP))
+	/* single active link, STR is not supported */
+	mld->max_link_num = 0;
+
+	if (mt7925_mlo_is_emlsr(phy, vif))
 		mld->eml_enable = mt7925_emlsr_oui_allowed(phy, link_conf);
 	else
 		mld->eml_enable = 0;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index cda3cee843be..9d39a02ff093 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -530,7 +530,7 @@ struct sta_rec_mld {
 		__le16 wlan_id;
 		u8 bss_idx;
 		u8 rsv;
-	} __packed link[2];
+	} __packed link[3];
 } __packed;
 
 struct sta_rec_eht_mld {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index f22358ba1ac7..df4891f815cf 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -305,6 +305,17 @@ mt7925_mlo_is_3_links_hybrid(struct mt792x_phy *phy, u16 links)
 	       hweight16(links) >= 3;
 }
 
+/* EMLSR runs on two links with an EMLSR capable AP */
+static inline bool
+mt7925_mlo_is_emlsr(struct mt792x_phy *phy, struct ieee80211_vif *vif)
+{
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+
+	return (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_EML_EN)) &&
+	       (vif->cfg.eml_cap & IEEE80211_EML_CAP_EMLSR_SUPP) &&
+	       hweight16(mvif->valid_links) < 3;
+}
+
 extern const struct ieee80211_ops mt7925_ops;
 
 int __mt7925_start(struct mt792x_phy *phy);
-- 
2.45.2


