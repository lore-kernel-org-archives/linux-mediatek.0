Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEBC606A322
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLj0gQtr;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qFeOp/rC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V6QGtjQvICsfI2QEVu9AJDEog41diO9gfI7WiRFxsjw=; b=jLj0gQtrjtBUY14470jZqBw3L6
	bCvC6wNbLatvst2OTuPhsp5mhnUtdBdj8UkxP06TX0rJ3zBnTgKmqvGOfOkTnPNHoki9yaLiDHs26
	+xGO2UCY7vO4mBwR/vOHD2JiBZjoHtw5il+MBzb4DVl9V3h9NVoAi7LxuTKNxZtVrcWrfguzxj0Z7
	CAPZBCQr0JnYJnr+fJwqEVrNDubRmQIWih9wanCW1IxPUDVM7vvi2H2gdpUvVJJIuKzwJ76mkwoRX
	I9YVKHX+L07EWBglq8jht57UUPPkoC9G6wgBs7/YJowTVrhkwHJfZYAwLUrwf02ui5QpURyK398Av
	pzoLA6uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyi-0000000AvDn-2724;
	Tue, 15 Dec 2026 14:58:08 +0000
Received: from [216.200.240.185] (helo=mailgw02.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyE-0000000Auf1-3cON;
	Tue, 15 Dec 2026 14:57:42 +0000
X-UUID: d5fc199af89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=V6QGtjQvICsfI2QEVu9AJDEog41diO9gfI7WiRFxsjw=;
	b=qFeOp/rC/vPYM85GHaet7RCqws5yvUHMxMZEB+EUKIOmKwPArWE6Qcu5EceaONvm+nykH9IGU3xgLf74GsT3J0rKgBji6UMEXpSKS41z/UIh5kep8fMOIHIwhlHqTXk8dzoOEhmTBxVhE7gOnBTFVvS6vgZJLnpMWChW3O+ZPZ8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:25c031be-7481-4aa1-8c7b-dff069b940b0,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:82a3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d5fc199af89711f1a170bf5142e12a73-20261215
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 171479046; Tue, 15 Dec 2026 07:57:23 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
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
 Hsin <emery.hsin@mediatek.com>, Jacobs Wu <jacobs.wu@mediatek.com>
Subject: [PATCH v2 08/22] wifi: mt76: mt7925: deactivate the DEV on disconnect, reactivate on demand
Date: Tue, 15 Dec 2026 22:56:57 +0800
Message-ID: <20261215145712.635341-9-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065739_277830_AF6DF1ED 
X-CRM114-Status: GOOD (  25.99  )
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

On disconnect the BSS is marked disconnected but stays active, so the
firmware keeps its band binding and the next connection can get a stale
band. This only shows up with the three MLO links of a later patch, so
deactivate the DEV and BSS here in preparation and reset the band to auto
(mt7927 keeps a fixed band).

Reactivate the DEV through the gated helper before a connect, scan,
sched scan, WoWLAN net-detect or off-channel operation, and drop it again
when the sched scan of a disconnected station stops.

The MLO to legacy switch fixed by commit 8f9e5807671e ("wifi: mt76:
mt7925: restore the legacy BSS after MLO teardown") is now covered by
this. Keep only a DEV deactivate on teardown for a failed connection
setup, and restore the legacy WMM index.

This is a preparation patch before the MT7925 MLO hybrid/EMLSR work.

Co-developed-by: Jacobs Wu <jacobs.wu@mediatek.com>
Signed-off-by: Jacobs Wu <jacobs.wu@mediatek.com>
Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 120 ++++++++++++------
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  12 ++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |   2 +
 3 files changed, 96 insertions(+), 38 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 00b80c2b99f0..47cd04ac9ad6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -738,6 +738,8 @@ static int mt7925_remain_on_channel(struct ieee80211_hw *hw,
 	int err;
 
 	mt792x_mutex_acquire(phy->dev);
+	mt792x_mcu_set_dev_active(phy->dev, &vif->bss_conf, &mvif->bss_conf,
+				  &mvif->sta.deflink.wcid, true);
 	err = mt7925_set_roc(phy, &mvif->bss_conf,
 			     chan, duration, MT7925_ROC_REQ_ROC);
 	mt792x_mutex_release(phy->dev);
@@ -1560,15 +1562,37 @@ static void mt7925_mac_link_sta_remove(struct mt76_dev *mdev,
 	link_conf = mt792x_vif_to_bss_conf(vif, link_id);
 
 	if (vif->type == NL80211_IFTYPE_STATION && !link_sta->sta->tdls) {
+		struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 		struct mt792x_bss_conf *mconf;
 
 		mconf = mt792x_link_conf_to_mconf(link_conf);
 
-		if (ieee80211_vif_is_mld(vif))
-			mt792x_mac_link_bss_remove(dev, mconf, mlink);
-		else
+		/* reset to auto band so the deactivate drops the band binding;
+		 * mt7927 keeps a fixed band
+		 */
+		if (!is_mt7927(&dev->mt76))
+			mconf->mt76.band_idx = MT792x_BAND_AUTO;
+		/* back to the legacy WMM index, MLO uses 0 */
+		mconf->mt76.wmm_idx = mconf->mt76.idx %
+				      MT76_CONNAC_MAX_WMM_SETS;
+
+		if (ieee80211_vif_is_mld(vif)) {
+			/* Sub-links are removed. The primary link is kept for
+			 * reconnect but deactivated in firmware.
+			 */
+			if (mconf != &mvif->bss_conf) {
+				mt792x_mac_link_bss_remove(dev, mconf, mlink);
+			} else {
+				mt792x_mcu_set_dev_active(dev, link_conf, mconf,
+							  &mlink->wcid, false);
+			}
+		} else {
+			/* deactivate DEV and BSS, re-activated on the next connect */
 			mt7925_mcu_add_bss_info(&dev->phy, mconf->mt76.ctx, link_conf,
 						link_sta, false);
+			mt792x_mcu_set_dev_active(dev, link_conf, mconf,
+						  &mlink->wcid, false);
+		}
 	}
 
 	spin_lock_bh(&mdev->sta_poll_lock);
@@ -1652,6 +1676,12 @@ mt7925_mac_sta_remove_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 
 		mconf = mt792x_link_conf_to_mconf(link_conf);
 
+		/* reset to auto band before the disconnect command; mt7927
+		 * keeps a fixed band
+		 */
+		if (!is_mt7927(&dev->mt76))
+			mconf->mt76.band_idx = MT792x_BAND_AUTO;
+
 		mt7925_mcu_add_bss_info(&dev->phy, mconf->mt76.ctx, link_conf,
 					link_sta, false);
 	}
@@ -1910,15 +1940,37 @@ void mt7925_scan_work(struct work_struct *work)
 	}
 }
 
+/* A sched scan runs on the DEV, which a disconnected station keeps
+ * deactivated. Drop the DEV again once the scan stops, unless the vif
+ * still uses it.
+ */
+void mt7925_sched_scan_dev_release(struct mt792x_dev *dev,
+				   struct ieee80211_vif *vif)
+{
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+
+	if (vif->type != NL80211_IFTYPE_STATION || vif->cfg.assoc ||
+	    mvif->bss_conf.mt76.ctx ||
+	    test_bit(MT76_HW_SCANNING, &dev->mphy.state) ||
+	    test_bit(MT76_STATE_ROC, &dev->mphy.state))
+		return;
+
+	mt792x_mcu_set_dev_active(dev, &vif->bss_conf, &mvif->bss_conf,
+				  &mvif->sta.deflink.wcid, false);
+}
+
 static int
 mt7925_hw_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	       struct ieee80211_scan_request *req)
 {
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct mt76_phy *mphy = hw->priv;
 	int err;
 
 	mt792x_mutex_acquire(dev);
+	mt792x_mcu_set_dev_active(dev, &vif->bss_conf, &mvif->bss_conf,
+				  &mvif->sta.deflink.wcid, true);
 	err = mt7925_mcu_hw_scan(mphy, vif, req);
 	mt792x_mutex_release(dev);
 
@@ -1941,18 +1993,24 @@ mt7925_start_sched_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			struct cfg80211_sched_scan_request *req,
 			struct ieee80211_scan_ies *ies)
 {
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct mt76_phy *mphy = hw->priv;
 	int err;
 
 	mt792x_mutex_acquire(dev);
 
+	mt792x_mcu_set_dev_active(dev, &vif->bss_conf, &mvif->bss_conf,
+				  &mvif->sta.deflink.wcid, true);
+
 	err = mt7925_mcu_sched_scan_req(mphy, vif, req, ies);
 	if (err < 0)
 		goto out;
 
 	err = mt7925_mcu_sched_scan_enable(mphy, vif, true);
 out:
+	if (err < 0)
+		mt7925_sched_scan_dev_release(dev, vif);
 	mt792x_mutex_release(dev);
 
 	return err;
@@ -1967,6 +2025,7 @@ mt7925_stop_sched_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 
 	mt792x_mutex_acquire(dev);
 	err = mt7925_mcu_sched_scan_enable(mphy, vif, false);
+	mt7925_sched_scan_dev_release(dev, vif);
 	mt792x_mutex_release(dev);
 
 	return err;
@@ -2693,16 +2752,18 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 
 	mvif->valid_links = new_links;
 
-	/* Restore the legacy BSS after disabling MLO */
-	if (old_links && !new_links) {
-		mt792x_mac_link_bss_remove(dev, &mvif->bss_conf,
-					   &mvif->sta.deflink);
-		err = mt7925_mac_link_bss_add(dev, &vif->bss_conf,
-					      &mvif->sta.deflink);
-		if (err < 0) {
-			mt792x_mutex_release(dev);
-			return err;
-		}
+	/* The normal MLO to legacy switch is handled on the sta_remove path,
+	 * which deactivates the DEV and restores the legacy WMM index; the
+	 * next connect, scan or off-channel reactivates the DEV with the
+	 * legacy address. This only covers a failed connection setup in
+	 * ieee80211_prep_connection(), where the links are torn down without
+	 * a station removal.
+	 */
+	if (!new_links) {
+		mvif->bss_conf.mt76.wmm_idx = mvif->bss_conf.mt76.idx %
+					      MT76_CONNAC_MAX_WMM_SETS;
+		mt792x_mcu_set_dev_active(dev, &vif->bss_conf, &mvif->bss_conf,
+					  &mvif->sta.deflink.wcid, false);
 	}
 
 	mt792x_mutex_release(dev);
@@ -2815,27 +2876,6 @@ mt7925_can_activate_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	return active_links & BIT(mvif->deflink_id);
 }
 
-static int
-mt7927_reconfig_band(struct mt792x_dev *dev, struct ieee80211_vif *vif,
-		     struct ieee80211_bss_conf *link_conf,
-		     struct mt792x_bss_conf *mconf,
-		     u8 band_idx)
-{
-	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
-	struct mt792x_link_sta *mlink = &mvif->sta.deflink;
-	int ret;
-
-	ret = mt792x_mcu_set_dev_active(dev, link_conf, mconf,
-					&mlink->wcid, false);
-	if (ret)
-		return ret;
-
-	mconf->mt76.band_idx = band_idx;
-
-	return mt792x_mcu_set_dev_active(dev, link_conf, mconf,
-					 &mlink->wcid, true);
-}
-
 static int mt7925_assign_vif_chanctx(struct ieee80211_hw *hw,
 				     struct ieee80211_vif *vif,
 				     struct ieee80211_bss_conf *link_conf,
@@ -2845,7 +2885,6 @@ static int mt7925_assign_vif_chanctx(struct ieee80211_hw *hw,
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct ieee80211_bss_conf *pri_link_conf;
 	struct mt792x_bss_conf *mconf;
-	u8 band_idx;
 
 	mt792x_mutex_acquire(dev);
 
@@ -2860,11 +2899,16 @@ static int mt7925_assign_vif_chanctx(struct ieee80211_hw *hw,
 	} else {
 		mconf = &mvif->bss_conf;
 
+		/* mt7927 has a fixed band, which the DEV takes on activation */
 		if (is_mt7927(&dev->mt76)) {
-			band_idx = mt7927_band_idx(ctx->def.chan->band);
-
-			mt7927_reconfig_band(dev, vif, link_conf, mconf, band_idx);
+			mt792x_mcu_set_dev_active(dev, link_conf, mconf,
+						  &mvif->sta.deflink.wcid, false);
+			mconf->mt76.band_idx =
+				mt7927_band_idx(ctx->def.chan->band);
 		}
+
+		mt792x_mcu_set_dev_active(dev, link_conf, mconf,
+					  &mvif->sta.deflink.wcid, true);
 	}
 
 	mconf->mt76.ctx = ctx;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 81abdd864834..b6c4a2b5485b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -323,7 +323,9 @@ void mt7925_mcu_set_suspend_iter(void *priv, u8 *mac,
 	bool suspend = !test_bit(MT76_STATE_RUNNING, &phy->state);
 	struct ieee80211_hw *hw = phy->hw;
 	struct cfg80211_wowlan *wowlan = hw->wiphy->wowlan_config;
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
+	bool nd;
 	int i;
 
 	mt76_connac_mcu_set_gtk_rekey(phy->dev, vif, suspend);
@@ -342,8 +344,18 @@ void mt7925_mcu_set_suspend_iter(void *priv, u8 *mac,
 	if (vif->type == NL80211_IFTYPE_STATION &&
 	    !vif->cfg.assoc && !wowlan->nd_config)
 		return;
+
+	/* Net Detect runs a sched scan on the DEV of a disconnected station */
+	nd = vif->type == NL80211_IFTYPE_STATION && !vif->cfg.assoc;
+	if (nd && suspend)
+		mt792x_mcu_set_dev_active(dev, &vif->bss_conf, &mvif->bss_conf,
+					  &mvif->sta.deflink.wcid, true);
+
 	mt7925_connac_mcu_set_wow_ctrl(phy, vif, suspend, wowlan);
 
+	if (nd && !suspend)
+		mt7925_sched_scan_dev_release(dev, vif);
+
 	/*
 	 * Disable NAN low power event reporting while suspended, and
 	 * re-enable it on resume so firmware resumes reporting peer
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index 9811da82e331..9bc9eb7c284f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -373,6 +373,8 @@ void mt7925e_axidma_cal_cache_init(struct mt792x_dev *dev);
 void mt7925_mac_add_txs(struct mt792x_dev *dev, void *data);
 void mt7928_mac_add_txs_msg(struct mt792x_dev *dev, void *evt);
 void mt7925_set_runtime_pm(struct mt792x_dev *dev);
+void mt7925_sched_scan_dev_release(struct mt792x_dev *dev,
+				   struct ieee80211_vif *vif);
 void mt7925_mcu_set_suspend_iter(void *priv, u8 *mac,
 				 struct ieee80211_vif *vif);
 void mt7925_connac_mcu_set_suspend_iter(void *priv, u8 *mac,
-- 
2.45.2


