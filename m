Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE4F606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KuhAnHlm;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=AIxk+uIs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nfGtqr8e2Zbzz75zg1jjWFXoWGt2qBkGIdvaJX1n3y4=; b=KuhAnHlmrFCeUyHfiL3wyBSBwH
	Ht+YAcV4ZoX9JHzH1pn1n09rpjL30RLhWtfgEK6GNtevBHg19cql74qbSiR+md7APuJdxqRHv+I1H
	nOKUTSyY0KHAqa7h80vmYB5/p6733EsG8s6wwSkkFR9rLjInzRSTK93uPwZdLPzUTQuyM7nCsq1R8
	MrEPDkyfhVvQtSeMhtBxewBrMd3NPpGMu3hzq8UKwGPNxsZXJkOMdpl8+wG9VvS56axOhw/PA6ioz
	sHvGtuvsHmLvG3AtIE1fZ7gPR5L5OQwR4lZjry5o6HTkqW0uLBRWyThMieDx4AHpQe5sfDhOsxLHf
	heNJrsIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyi-0000000AvES-3JIj;
	Tue, 15 Dec 2026 14:58:08 +0000
Received: from [216.200.240.184] (helo=mailgw01.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyE-0000000Auc2-2Ftz;
	Tue, 15 Dec 2026 14:57:42 +0000
X-UUID: d72cb41ef89711f1a36277631523a8d6-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=nfGtqr8e2Zbzz75zg1jjWFXoWGt2qBkGIdvaJX1n3y4=;
	b=AIxk+uIs90BypLKuvVD/lN56mXZfSq4Fwkx93cqYQ9ng/cmpE9MburBC5oSYmXAdw9GK4DC7v8MZqqW0ClU5ZBdf1lASigmlIvWeuufAbw41cREwJzU71/iqJcvwtsZp1XxohgqcoTGlGcDpnS7p5y8P6Qfxj0a4rqniCS4Ssys=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:73f17b90-ccf4-4211-bfbd-5d31e4312881,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b3ef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d72cb41ef89711f1a36277631523a8d6-20261215
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1007772938; Tue, 15 Dec 2026 07:57:25 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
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
Subject: [PATCH v2 16/22] wifi: mt76: mt7925: split link sta add into alloc and commit phases
Date: Tue, 15 Dec 2026 22:57:05 +0800
Message-ID: <20261215145712.635341-17-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065739_267485_D3520835 
X-CRM114-Status: GOOD (  17.60  )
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

Split mt7925_mac_link_sta_add() in two: mt7925_mac_link_sta_alloc()
allocates and publishes the wcid, and mt7925_mac_link_sta_add() sends
BSS_INFO and the STATE_NONE STA_REC. mt7925_mac_sta_add_links() then
raises the primary and a new secondary link to STATE_ASSOC, and its
unwind path frees the published links.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 158 +++++++++++-------
 1 file changed, 94 insertions(+), 64 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 70440bbf84b1..d5950bb8c297 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -1162,24 +1162,18 @@ static void mt7925_mac_link_sta_free_wcid(struct mt76_dev *mdev,
 		mt76_wcid_mask_clear(mdev->wcid_mask, wcid->idx);
 }
 
-static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
-				   struct ieee80211_vif *vif,
-				   struct ieee80211_link_sta *link_sta,
-				   struct mt792x_link_sta *mlink)
+/* Allocate and publish the wcid only; no MCU command is sent.
+ * Nothing is published when it fails.
+ */
+static int mt7925_mac_link_sta_alloc(struct mt76_dev *mdev,
+				     struct ieee80211_vif *vif,
+				     struct ieee80211_link_sta *link_sta,
+				     struct mt792x_link_sta *mlink)
 {
+	struct mt792x_sta *msta = (struct mt792x_sta *)link_sta->sta->drv_priv;
 	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
-	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
-	struct ieee80211_bss_conf *link_conf;
-	struct mt792x_bss_conf *mconf;
-	u8 link_id = link_sta->link_id;
-	bool wcid_published = false;
-	bool is_secondary_link_sta;
-	struct mt792x_sta *msta;
-	struct mt76_wcid *wcid;
-	bool pm_woken = false;
-	int ret, idx;
-
-	msta = (struct mt792x_sta *)link_sta->sta->drv_priv;
+	struct mt76_wcid *wcid = &mlink->wcid;
+	int idx;
 
 	if (WARN_ON_ONCE(!mlink))
 		return -EINVAL;
@@ -1191,7 +1185,6 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 	if (idx < 0)
 		return -ENOSPC;
 
-	mconf = mt792x_vif_to_link(mvif, link_id);
 	mt76_wcid_init(&mlink->wcid, 0);
 	mlink->wcid.sta = 1;
 	mlink->wcid.idx = idx;
@@ -1208,25 +1201,44 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 	if (msta->decap_offload)
 		set_bit(MT_WCID_FLAG_HDR_TRANS, &mlink->wcid.flags);
 
-	wcid = &mlink->wcid;
 	ewma_signal_init(&wcid->rssi);
 	rcu_assign_pointer(dev->mt76.wcid[wcid->idx], wcid);
-	wcid_published = true;
 	ewma_avg_signal_init(&mlink->avg_ack_signal);
 	memset(mlink->airtime_ac, 0,
 	       sizeof(msta->deflink.airtime_ac));
 
+	return 0;
+}
+
+/* Program BSS_INFO and the STATE_NONE STA_REC of one link. The wcid must
+ * already be allocated and published by mt7925_mac_link_sta_alloc().
+ * On failure the caller unwinds the published state.
+ */
+static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
+				   struct ieee80211_vif *vif,
+				   struct ieee80211_link_sta *link_sta,
+				   struct mt792x_link_sta *mlink)
+{
+	struct mt792x_sta *msta = (struct mt792x_sta *)link_sta->sta->drv_priv;
+	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+	struct ieee80211_bss_conf *link_conf;
+	u8 link_id = link_sta->link_id;
+	struct mt792x_bss_conf *mconf;
+	bool pm_woken = false;
+	int ret;
+
+	mconf = mt792x_vif_to_link(mvif, link_id);
+
 	ret = mt76_connac_pm_wake(&dev->mphy, &dev->pm);
 	if (ret)
-		goto out_wcid;
+		return ret;
 	pm_woken = true;
 
-	mt7925_mac_wtbl_update(dev, idx,
+	mt7925_mac_wtbl_update(dev, mlink->wcid.idx,
 			       MT_WTBL_UPDATE_ADM_COUNT_CLEAR);
 
 	link_conf = mt792x_vif_to_bss_conf(vif, link_id);
-	is_secondary_link_sta = ieee80211_vif_is_mld(vif) &&
-				msta->deflink_id != IEEE80211_LINK_UNSPECIFIED;
 
 	/* NAN_DATA (NDI) peers skip association - fill link_sta caps
 	 * from sband and push BSS_INFO with correct phymode + RLM.
@@ -1252,41 +1264,17 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 						  link_conf, link_sta,
 						  mconf->mt76.bmc_wcid ?: mlink_bc->wcid.idx,
 						  mlink->wcid.idx,
-						  is_secondary_link_sta);
+						  ieee80211_vif_is_mld(vif) &&
+						  link_id != msta->deflink_id);
 		if (ret)
 			goto out_pm;
 	}
 
-	if (!is_secondary_link_sta) {
-		ret = mt7925_mcu_sta_update(dev, link_sta, vif,
-					    mlink, true,
-					    MT76_STA_INFO_STATE_NONE, NULL);
-		if (ret)
-			goto out_pm;
-	} else {
-		struct ieee80211_link_sta *pri_link_sta;
-		struct mt792x_link_sta *pri_mlink;
-
-		pri_link_sta = mt792x_sta_to_link_sta(vif, link_sta->sta,
-						      msta->deflink_id);
-		pri_mlink = mt792x_sta_to_link(msta, msta->deflink_id);
-		if (WARN_ON_ONCE(!pri_link_sta || !pri_mlink)) {
-			ret = -EINVAL;
-			goto out_pm;
-		}
-
-		ret = mt7925_mcu_sta_update(dev, pri_link_sta, vif,
-					    pri_mlink, true,
-					    MT76_STA_INFO_STATE_ASSOC, mlink);
-		if (ret)
-			goto out_pm;
-
-		ret = mt7925_mcu_sta_update(dev, link_sta, vif,
-					    mlink, true,
-					    MT76_STA_INFO_STATE_ASSOC, mlink);
-		if (ret)
-			goto out_pm;
-	}
+	/* Raise this link's STA_REC to STATE_NONE, after its BSS_INFO. */
+	ret = mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
+				    MT76_STA_INFO_STATE_NONE, NULL);
+	if (ret)
+		goto out_pm;
 
 	if (vif->type == NL80211_IFTYPE_NAN || vif->type == NL80211_IFTYPE_NAN_DATA)
 		mt7925_nan_sta_wcids_init(msta);
@@ -1298,9 +1286,6 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 out_pm:
 	if (pm_woken)
 		mt76_connac_power_save_sched(&dev->mphy, &dev->pm);
-out_wcid:
-	if (wcid_published)
-		mt7925_mac_link_sta_free_wcid(mdev, msta, mlink);
 	return ret;
 }
 
@@ -1339,6 +1324,35 @@ mt7925_mac_sta_unwind_links_host(struct mt792x_dev *dev,
 	}
 }
 
+/* A secondary link joins the MLD: raise the primary and the new link to
+ * STATE_ASSOC, primary first.
+ */
+static int
+mt7925_mac_sec_link_sta_assoc(struct mt792x_dev *dev,
+			      struct ieee80211_vif *vif,
+			      struct ieee80211_sta *sta,
+			      struct ieee80211_link_sta *link_sta,
+			      struct mt792x_link_sta *mlink)
+{
+	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
+	struct ieee80211_link_sta *pri_link_sta;
+	struct mt792x_link_sta *pri_mlink;
+	int ret;
+
+	pri_link_sta = mt792x_sta_to_link_sta(vif, sta, msta->deflink_id);
+	pri_mlink = mt792x_sta_to_link(msta, msta->deflink_id);
+	if (WARN_ON_ONCE(!pri_link_sta || !pri_mlink))
+		return -EINVAL;
+
+	ret = mt7925_mcu_sta_update(dev, pri_link_sta, vif, pri_mlink, true,
+				    MT76_STA_INFO_STATE_ASSOC, mlink);
+	if (ret)
+		return ret;
+
+	return mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
+				     MT76_STA_INFO_STATE_ASSOC, mlink);
+}
+
 static int
 mt7925_mac_sta_add_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 			 struct ieee80211_sta *sta, unsigned long new_links)
@@ -1368,22 +1382,31 @@ mt7925_mac_sta_add_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 		mlink->wcid.def_wcid = &msta->deflink.wcid;
 
 		link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
-		err = mt7925_mac_link_sta_add(&dev->mt76, vif, link_sta, mlink);
+		err = mt7925_mac_link_sta_alloc(&dev->mt76, vif, link_sta,
+						mlink);
 		if (err) {
 			if (!is_deflink)
-				kfree_rcu(mlink, rcu_head);
+				kfree(mlink);
 			break;
 		}
 
+		rcu_assign_pointer(msta->link[link_id], mlink);
+		msta->valid_links |= BIT(link_id);
 		if (is_deflink) {
 			msta->deflink_id = link_id;
 			mt76_sta_txq_wcid_set(sta, mlink->wcid.idx);
 		}
 
-		rcu_assign_pointer(msta->link[link_id], mlink);
-		msta->valid_links |= BIT(link_id);
-
+		/* published into msta->link[]; let the unwind path free it */
 		added_links |= BIT(link_id);
+
+		err = mt7925_mac_link_sta_add(&dev->mt76, vif, link_sta,
+					      mlink);
+		if (!err && !is_deflink)
+			err = mt7925_mac_sec_link_sta_assoc(dev, vif, sta,
+							    link_sta, mlink);
+		if (err)
+			break;
 	}
 
 	if (err && added_links)
@@ -1413,8 +1436,15 @@ int mt7925_mac_sta_add(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 
 		err = mt7925_mac_sta_add_links(dev, vif, sta, sta->valid_links);
 	} else {
-		err = mt7925_mac_link_sta_add(mdev, vif, &sta->deflink,
-					      &msta->deflink);
+		err = mt7925_mac_link_sta_alloc(mdev, vif, &sta->deflink,
+						&msta->deflink);
+		if (!err) {
+			err = mt7925_mac_link_sta_add(mdev, vif, &sta->deflink,
+						      &msta->deflink);
+			if (err)
+				mt7925_mac_link_sta_free_wcid(mdev, msta,
+							      &msta->deflink);
+		}
 	}
 
 	return err;
-- 
2.45.2


