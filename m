Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B83606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 07:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lyhjb0Gb;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=cc3jxlww
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=paUr8OHet9QXuzs7rhpiLXNic33JWilinF0PTqL3JZs=; b=lyhjb0Gbm6qSCodzfM6zlBh4uz
	Z8aRURPzsBETU4p9B6WqjeGz1PAK+OaZ/j1XsQsDFPYrUgWOcGmNNhp+K8/GBh4RYrFllupmbEeMr
	AuI7rbCk4CN1DKoe42nlqJ0yRKLQmYwhs7ztUK18+xr9VnRiceBaid17t4ztjivQMUoyzVe6CWCPB
	GjdDvS33+2vRhV9pUrMihez1lIWLyUQ77XrxpVUPI1R3FmV3+Ef5R78pv8hl1K5kVlIBvLD7Bn5Fr
	/kLXdrqQ7nHes+cfIlOiPu9n8qB8cZPas76GU6UIY6/RfLFac4c0YHLF5VUUib3tKZ6gIEAnFpaEB
	HI8nBihg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGWp-0000000CgMS-2AWj;
	Wed, 23 Dec 2026 07:12:51 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGWn-0000000CgM8-2L78
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 07:12:50 +0000
X-UUID: 3f13977efea011f1a36277631523a8d6-20261223
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=paUr8OHet9QXuzs7rhpiLXNic33JWilinF0PTqL3JZs=;
	b=cc3jxlww9/YF0302W+onIG0NtxPtzgNMBaWu9ZJBatW48iAHfE+jhxwzL+Z+Dc77GvrZpUV10OMsVSTKYDu0WLuAj8LoJc0Q/DYe6r4fHitwRyGTrP25f5iXhJdFZtHTyjblyTgC/nzM1iGujBn79Yj4KPbuxFr0FGvuGm1ntEU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:e0817bdc-ebe6-4307-a7a4-cce59c0898e5,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:2cc4bb28-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:102|136|160|836|865|888|898,TC:-5,Content:0|15
	|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3f13977efea011f1a36277631523a8d6-20261223
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1239006580; Wed, 23 Dec 2026 00:12:43 -0700
Received: from mtkmbs13n2.mediatek.inc (172.21.101.108) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 15:12:40 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 23 Dec 2026 15:12:40 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>, <eason.lai@mediatek.com>
Subject: [PATCH v2] wifi: mt76: mt792x: add MLO TTLM support
Date: Wed, 23 Dec 2026 15:12:39 +0800
Message-ID: <20261223071239.874427-1-eason.lai@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_231249_624293_92682512 
X-CRM114-Status: GOOD (  22.99  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add 802.11be TID-to-Link Mapping (TTLM) support for MLO STA. The FW
only applies T2LM per link (TID bitmap 0x00 or 0xFF), so advertise
negotiation as SUPP_SAME (links set for all TIDs). TTLM is enabled
only when the FW reports MLO_TTLM_SAME_SUPPORT (chip cap bit 11).

- Implement .can_neg_ttlm. Reject non-MLD vifs, asymmetric DL/UL maps,
  links outside valid_links, more than 2 links, maps where TIDs differ
  in SUPP_SAME mode, and requests made during a scan or ROC.
- Program the accepted map to the FW with the new STA_REC_T2LM command.
  That work runs on BSS_CHANGED_MLD_TTLM, BSS_CHANGED_MLD_VALID_LINKS
  and vif link changes. On teardown it restores the default map (all
  TIDs on all links).

Signed-off-by: Eason Lai <eason.lai@mediatek.com>
---
v2: remove retry and support all TIDs to 2 links
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |   1 +
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 144 +++++++++++++++++-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  84 ++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |  15 ++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |   7 +
 drivers/net/wireless/mediatek/mt76/mt792x.h   |   1 +
 6 files changed, 251 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 2e2cf2b8822c..df79dbf61745 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -871,6 +871,7 @@ enum {
 	STA_REC_EML_OP = 0x29,
 	STA_REC_HDR_TRANS = 0x2B,
 	STA_REC_PS_LEAVE = 0x45,
+	STA_REC_TTLM = 0x3E,
 	STA_REC_CLEAR_TX_AIRTIME = 0x5A,
 	STA_REC_MAX_NUM
 };
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index d422ec6dd41e..62dd758e9ae6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -287,7 +287,10 @@ int mt7925_init_mlo_caps(struct mt792x_phy *phy)
 
 	ext_capab[0].eml_capabilities = phy->eml_cap;
 	ext_capab[0].mld_capa_and_ops =
-		u16_encode_bits(0, IEEE80211_MLD_CAP_OP_MAX_SIMUL_LINKS);
+		u16_encode_bits(0, IEEE80211_MLD_CAP_OP_MAX_SIMUL_LINKS) |
+		u16_encode_bits(mt7925_ttlm_supported(phy->dev),
+				IEEE80211_MLD_CAP_OP_TID_TO_LINK_MAP_NEG_SUPP);
+
 
 	wiphy->flags |= WIPHY_FLAG_SUPPORTS_MLO;
 	wiphy->iftype_ext_capab = ext_capab;
@@ -2369,6 +2372,53 @@ void mt7925_mlo_pm_work(struct work_struct *work)
 					    mt7925_mlo_pm_iter, dev);
 }
 
+static void
+mt7925_mlo_ttlm(struct mt792x_dev *dev, struct ieee80211_vif *vif)
+{
+	struct ieee80211_neg_ttlm *map = NULL;
+	struct ieee80211_neg_ttlm adv = {};
+	u8 mode = mt7925_ttlm_supported(dev);
+	int ret;
+
+	/* vif links and the AP sta are only stable under the wiphy mutex */
+	lockdep_assert_wiphy(mt76_hw(dev)->wiphy);
+
+	if (!mode || !ieee80211_vif_is_mld(vif) || !vif->cfg.assoc)
+		return;
+
+	dev_info(dev->mt76.dev,
+		 "TTLM: map (valid 0x%x dormant 0x%x active 0x%x)\n",
+		 vif->valid_links, vif->dormant_links,
+		 vif->active_links);
+
+	if (vif->dormant_links & vif->valid_links) {
+		u16 links = vif->valid_links & ~vif->dormant_links;
+		int tid;
+
+		for (tid = 0; tid < IEEE80211_TTLM_NUM_TIDS; tid++) {
+			adv.downlink[tid] = links;
+			adv.uplink[tid] = links;
+		}
+		adv.valid = true;
+		map = &adv;
+	}
+
+	/* The FW defers the link steering while it is busy, so a failure
+	 * here is not transient and is not retried.
+	 */
+	ret = mt792x_mcu_set_ttlm(dev, vif, map);
+	if (ret) {
+		dev_warn(dev->mt76.dev, "TTLM: programming failed: %d\n", ret);
+		return;
+	}
+
+	dev_info(dev->mt76.dev,
+		 "TTLM: programmed %s map (valid_links=0x%x active_links=0x%x dormant_links=0x%x)\n",
+		 !map ? "default" : "target",
+		 vif->valid_links, vif->active_links,
+		 vif->dormant_links);
+}
+
 void mt7925_scan_work(struct work_struct *work)
 {
 	struct mt792x_phy *phy;
@@ -3100,6 +3150,9 @@ static void mt7925_vif_cfg_changed(struct ieee80211_hw *hw,
 		}
 	}
 
+	if (changed & (BSS_CHANGED_MLD_TTLM | BSS_CHANGED_MLD_VALID_LINKS))
+		mt7925_mlo_ttlm(dev, vif);
+
 	mt792x_mutex_release(dev);
 
 	if (vif->type == NL80211_IFTYPE_NAN &&
@@ -3356,6 +3409,94 @@ mt7925_can_activate_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	return !(active_links & ~mvif->valid_links);
 }
 
+static bool mt7925_ttlm_busy(struct mt792x_dev *dev)
+{
+	unsigned long *state = &dev->mt76.phy.state;
+
+	return test_bit(MT76_HW_SCANNING, state) ||
+	       test_bit(MT76_HW_SCHED_SCANNING, state) ||
+	       test_bit(MT76_STATE_ROC, state);
+}
+
+static enum ieee80211_neg_ttlm_res
+mt7925_can_neg_ttlm(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
+		    struct ieee80211_neg_ttlm *neg_ttlm)
+{
+	struct mt792x_dev *dev = mt792x_hw_dev(hw);
+	u16 link_union = 0;
+	u8 mode, i;
+
+	mode = u16_get_bits(hw->wiphy->iftype_ext_capab[0].mld_capa_and_ops,
+			    IEEE80211_MLD_CAP_OP_TID_TO_LINK_MAP_NEG_SUPP);
+
+	mode = mode & mt7925_ttlm_supported(dev);
+	if (!mode)
+		return NEG_TTLM_RES_REJECT;
+
+	if (mt7925_ttlm_busy(dev)) {
+		dev_dbg(dev->mt76.dev, "TTLM: scan/ROC in progress, rejecting\n");
+		return NEG_TTLM_RES_REJECT;
+	}
+
+	/* Only support MLO interfaces */
+	if (!ieee80211_vif_is_mld(vif)) {
+		dev_dbg(dev->mt76.dev, "TTLM: Not an MLO interface\n");
+		return NEG_TTLM_RES_REJECT;
+	}
+
+	if (!neg_ttlm) {
+		dev_dbg(dev->mt76.dev, "TTLM: NULL negotiation data\n");
+		return NEG_TTLM_RES_REJECT;
+	}
+
+	for (i = 0; i < IEEE80211_TTLM_NUM_TIDS; i++) {
+		u16 map = neg_ttlm->uplink[i];
+
+		/* DL/UL must be symmetric (single per-link bitmap in FW cmd) */
+		if (neg_ttlm->downlink[i] != neg_ttlm->uplink[i]) {
+			dev_dbg(dev->mt76.dev,
+				"TTLM: TID %d asymmetric DL(0x%x) != UL(0x%x)\n",
+				i, neg_ttlm->downlink[i], neg_ttlm->uplink[i]);
+			return NEG_TTLM_RES_REJECT;
+		}
+
+		/* Each TID's links must be within the associated links */
+		if (map & ~vif->valid_links) {
+			dev_dbg(dev->mt76.dev,
+				"TTLM: TID %d links 0x%x not in valid_links 0x%x\n",
+				i, map, vif->valid_links);
+			return NEG_TTLM_RES_REJECT;
+		}
+
+		/* SUPP_SAME: reject any TID deviating from TID 0's mapping */
+		if (mode ==
+		    IEEE80211_MLD_CAP_OP_TID_TO_LINK_MAP_NEG_SUPP_SAME &&
+		    map != neg_ttlm->uplink[0]) {
+			dev_dbg(dev->mt76.dev,
+				"TTLM: TID %d map 0x%x != TID0 0x%x (SAME mode)\n",
+				i, map, neg_ttlm->uplink[0]);
+			return NEG_TTLM_RES_REJECT;
+		}
+
+		link_union |= map;
+	}
+
+	/* HW handles at most 2 links active simultaneously */
+	if (hweight16(link_union) > 2) {
+		dev_dbg(dev->mt76.dev,
+			"TTLM: too many links in mapping 0x%x (max 2)\n",
+			link_union);
+		return NEG_TTLM_RES_REJECT;
+	}
+
+	dev_info(dev->mt76.dev,
+		 "TTLM: Accepting negotiation (%s) - link union 0x%x\n",
+		 mode == IEEE80211_MLD_CAP_OP_TID_TO_LINK_MAP_NEG_SUPP_DIFF ?
+		 "per-TID" : "uniform", link_union);
+
+	return NEG_TTLM_RES_ACCEPT;
+}
+
 static int mt7925_assign_vif_chanctx(struct ieee80211_hw *hw,
 				     struct ieee80211_vif *vif,
 				     struct ieee80211_bss_conf *link_conf,
@@ -3764,6 +3905,7 @@ const struct ieee80211_ops mt7925_ops = {
 	.can_activate_links = mt7925_can_activate_links,
 	.change_vif_links = mt7925_change_vif_links,
 	.change_sta_links = mt7925_change_sta_links,
+	.can_neg_ttlm = mt7925_can_neg_ttlm,
 	.rfkill_poll = mt7925_rfkill_poll,
 
 	.switch_vif_chanctx = mt7925_switch_vif_chanctx,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 6e8af8337310..9ee49babeb01 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -4928,3 +4928,87 @@ int mt7925_mcu_set_hybrid_mlo_ctrl(struct mt792x_dev *dev,
 	return mt76_mcu_send_msg(&dev->mt76, MCU_UNI_CMD(HYBRID_MLO), &req,
 				 sizeof(req), true);
 }
+
+int mt792x_mcu_set_ttlm(struct mt792x_dev *dev, struct ieee80211_vif *vif,
+			struct ieee80211_neg_ttlm *neg_ttlm)
+{
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+	struct mt792x_bss_conf *pri_mconf;
+	struct mt792x_link_sta *pri_mlink;
+	struct sta_rec_ttlm *ttlm;
+	struct ieee80211_sta *sta;
+	struct mt792x_sta *msta;
+	unsigned long valid_links;
+	struct sk_buff *skb;
+	struct tlv *tlv;
+	u8 link_id, link_num = 0;
+
+	if (!mt7925_ttlm_supported(dev))
+		return -EOPNOTSUPP;
+
+	if (!ieee80211_vif_is_mld(vif)) {
+		dev_dbg(dev->mt76.dev, "TTLM: cannot configure on non-MLO vif\n");
+		return -EINVAL;
+	}
+
+	rcu_read_lock();
+	sta = ieee80211_find_sta(vif, vif->cfg.ap_addr);
+	rcu_read_unlock();
+	if (!sta) {
+		dev_dbg(dev->mt76.dev, "TTLM: no AP sta %pM\n",
+			vif->cfg.ap_addr);
+		return -ENOENT;
+	}
+	msta = (struct mt792x_sta *)sta->drv_priv;
+
+	pri_mlink = mt792x_sta_to_link(msta, msta->deflink_id);
+	pri_mconf = mt792x_vif_to_link(mvif, msta->deflink_id);
+	if (!pri_mlink || !pri_mconf)
+		return -EINVAL;
+
+	skb = __mt76_connac_mcu_alloc_sta_req(&dev->mt76, &pri_mconf->mt76,
+					      &pri_mlink->wcid,
+					      MT7925_STA_UPDATE_MAX_SIZE);
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
+
+	tlv = mt76_connac_mcu_add_tlv(skb, STA_REC_TTLM, sizeof(*ttlm));
+	ttlm = (struct sta_rec_ttlm *)tlv;
+
+	valid_links = vif->valid_links;
+	for_each_set_bit(link_id, &valid_links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct mt792x_link_sta *mlink;
+		struct mt792x_bss_conf *mconf;
+		u8 tid_bitmap = 0xff;
+
+		mlink = mt792x_sta_to_link(msta, link_id);
+		mconf = mt792x_vif_to_link(mvif, link_id);
+
+		if (!mlink || !mconf || link_num >= ARRAY_SIZE(ttlm->link))
+			continue;
+
+		if (neg_ttlm && neg_ttlm->valid) {
+			int tid;
+
+			tid_bitmap = 0;
+			for (tid = 0; tid < IEEE80211_TTLM_NUM_TIDS; tid++)
+				if (neg_ttlm->uplink[tid] & BIT(link_id))
+					tid_bitmap |= BIT(tid);
+		}
+
+		ttlm->link[link_num].wlan_id = cpu_to_le16(mlink->wcid.idx);
+		ttlm->link[link_num].bss_idx = mconf->mt76.idx;
+		ttlm->link[link_num].tid_bitmap = tid_bitmap;
+		link_num++;
+
+		dev_dbg(dev->mt76.dev,
+			"TTLM: link=%u bss=%u wcid=%u tid_bitmap=0x%02x\n",
+			link_id, mconf->mt76.idx, mlink->wcid.idx, tid_bitmap);
+	}
+
+	ttlm->link_num = link_num;
+
+	return mt76_mcu_skb_send_msg(&dev->mt76, skb,
+				     MCU_UNI_CMD(STA_REC_UPDATE), true);
+}
+EXPORT_SYMBOL_GPL(mt792x_mcu_set_ttlm);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index ebfff298d9c4..f188a3c67d60 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -533,6 +533,18 @@ struct sta_rec_mld {
 	} __packed link[3];
 } __packed;
 
+struct sta_rec_ttlm {
+	__le16 tag;
+	__le16 len;
+	u8 link_num;
+	u8 rsv[3];
+	struct {
+		__le16 wlan_id;
+		u8 bss_idx;
+		u8 tid_bitmap;
+	} __packed link[3];
+} __packed;
+
 struct sta_rec_eht_mld {
 	__le16 tag;
 	__le16 len;
@@ -593,6 +605,7 @@ struct bss_rlm_tlv {
 					 sizeof(struct sta_rec_eht) +		\
 					 sizeof(struct sta_rec_hdr_trans) +	\
 					 sizeof(struct sta_rec_mld) +		\
+					 sizeof(struct sta_rec_ttlm) +      \
 					 sizeof(struct tlv) * 2 +		\
 					 sizeof(struct sta_rec_remove))
 
@@ -832,4 +845,6 @@ struct mt7925_hybrid_mlo_ctrl {
 
 int mt7925_mcu_set_hybrid_mlo_ctrl(struct mt792x_dev *dev,
 				   const struct mt7925_hybrid_mlo_ctrl *ctrl);
+int mt792x_mcu_set_ttlm(struct mt792x_dev *dev, struct ieee80211_vif *vif,
+			struct ieee80211_neg_ttlm *neg_ttlm);
 #endif
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index 611883192ad5..ee58bad0ea3e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -339,6 +339,13 @@ mt7925_mlo_is_emlsr(struct mt792x_phy *phy, struct ieee80211_vif *vif)
 	       hweight16(mvif->valid_links) < 3;
 }
 
+static inline u8 mt7925_ttlm_supported(struct mt792x_dev *dev)
+{
+	if (dev->phy.chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_TTLM_SAME_EN))
+		return IEEE80211_MLD_CAP_OP_TID_TO_LINK_MAP_NEG_SUPP_SAME;
+	return 0;
+}
+
 extern const struct ieee80211_ops mt7925_ops;
 
 int __mt7925_start(struct mt792x_phy *phy);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 2ece85a0022b..a29b3b8fdd94 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -58,6 +58,7 @@ enum mt792x_chip_cap {
 	MT792x_CHIP_CAP_MLO_EN = 8,		/* MLO_MLSR_SUPPORT */
 	MT792x_CHIP_CAP_MLO_EML_EN = 9,		/* MLO_EMLSR_SUPPORT */
 	MT792x_CHIP_CAP_MLO_HYBRID_EN = 10,	/* MLO_HYBRID_SUPPORT */
+	MT792x_CHIP_CAP_MLO_TTLM_SAME_EN = 11,  /* TTLM SAME_TID SUPPORT */
 	MT792x_CHIP_CAP_AXIDMA_EN = 16,		/* WF_AXIDMA_SUPPORT */
 };
 
-- 
2.45.2


