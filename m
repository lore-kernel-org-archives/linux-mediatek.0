Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FF3606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 09:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1eWSw+cb;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=ORdsSZqF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ow52GoQZpFvp8vnPe07Xp9wN3pwM70xQHoVQAOaDe+E=; b=1eWSw+cbX1YPh2BJzulT9WNEhL
	rw40kPgfIELKTNW9d4pSxsfrQQu+7jquTmnIil6Poibfk5FjySLu6cC6hIYAO4+ssN4ma56XFQDWC
	gd/PflmsdDk94QEddIOfijebsEXKHv+erPYPb8R0HWYQR4gxHumE4bemrEKreT2oTCHpO9x3ivtGF
	JaEM2fBIXtZF98rZVuNrGMhAOlnDMksPxRoM5kHKnM0bF+MOJIFC37jrUTHQsr/NmWGhT6g3TIQ8Y
	qsa1vg92blyUAVR499oFmB1csyjLfCkjSK/QVM3ETyzjw9wzU2nbY2VRPoG9VlDSY8VTkRDqJIbmV
	Tbx64LWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUM1-00000001qcm-33xO;
	Fri, 18 Dec 2026 09:34:21 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeULw-00000001qbo-2hsu
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 09:34:20 +0000
X-UUID: 2c936d1efac611f1a170bf5142e12a73-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=ow52GoQZpFvp8vnPe07Xp9wN3pwM70xQHoVQAOaDe+E=;
	b=ORdsSZqFWivlknV8gRt+PmuCvP2z6N5N1qpUOmEzxsuFjwN3+PuVaO0sJVIGQZCKJ31KDtt8jOFPRmZ0CzdDta0d17X/Hb4gzXdPORFu+U/QEY4Zs3GsGTRT9qi6Jj1XmiCEzM4NA/R8Eiw8YWtNwQ6aSpHP6r0jcsk0uMK8GPI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:104bfd15-db61-4421-9050-844d4f306775,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:498d8e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:102|136|145|160|836|865|888|898,TC:-5,Content:
	0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,
	BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2c936d1efac611f1a170bf5142e12a73-20261218
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 206978546; Fri, 18 Dec 2026 02:34:08 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 17:34:06 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 17:34:05 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>, <eason.lai@mediatek.com>
Subject: [PATCH v1] wifi: mt76: mt792x: add MLO TTLM support
Date: Fri, 18 Dec 2026 17:34:05 +0800
Message-ID: <20261218093405.3607176-1-eason.lai@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_013417_192729_96239482 
X-CRM114-Status: GOOD (  24.86  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add 802.11be TID-to-Link Mapping (TTLM) support for MLO STA. The FW
only applies T2LM per link (TID bitmap 0x00 or 0xFF), so advertise
negotiation as SUPP_SAME (one link set for all TIDs). TTLM is enabled
only when the FW reports MLO_TTLM_SAME_SUPPORT (chip cap bit 11).

- Implement .can_neg_ttlm. Reject non-MLD vifs, asymmetric DL/UL maps,
  links outside valid_links, more than 2 links, maps where TIDs differ
  in SUPP_SAME mode, and requests made during a scan or ROC.
- Program the accepted map to the FW with the new STA_REC_T2LM command.
  That work runs on BSS_CHANGED_MLD_TTLM, BSS_CHANGED_MLD_VALID_LINKS
  and vif link changes. On teardown it restores the default map (all
  TIDs on all links).
- If the MCU command fails, retry every 100 ms, up to 10 times.

Signed-off-by: Eason Lai <eason.lai@mediatek.com>
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |   1 +
 .../net/wireless/mediatek/mt76/mt7925/init.c  |   2 +
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 213 +++++++++++++++++-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  84 +++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |  15 ++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  28 +++
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |   2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |   3 +
 drivers/net/wireless/mediatek/mt76/mt792x.h   |   4 +
 9 files changed, 351 insertions(+), 1 deletion(-)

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
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index d4edee36a727..50db939e8057 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -306,6 +306,8 @@ int mt7925_register_device(struct mt792x_dev *dev)
 	INIT_LIST_HEAD(&dev->monitor_list);
 	INIT_DELAYED_WORK(&dev->pm.ps_work, mt792x_pm_power_save_work);
 	INIT_DELAYED_WORK(&dev->mlo_pm_work, mt7925_mlo_pm_work);
+	wiphy_delayed_work_init(&dev->mlo_ttlm_retry,
+				mt7925_mlo_ttlm_retry_work);
 	INIT_WORK(&dev->pm.wake_work, mt792x_pm_wake_work);
 	spin_lock_init(&dev->pm.wake.lock);
 	mutex_init(&dev->pm.mutex);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index d422ec6dd41e..56b73f2cc065 100644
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
@@ -2369,6 +2372,118 @@ void mt7925_mlo_pm_work(struct work_struct *work)
 					    mt7925_mlo_pm_iter, dev);
 }
 
+static void
+mt7925_mlo_ttlm(struct mt792x_dev *dev, struct ieee80211_vif *vif)
+{
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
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
+		if (mode ==
+		    IEEE80211_MLD_CAP_OP_TID_TO_LINK_MAP_NEG_SUPP_SAME &&
+		    hweight16(links) > 1) {
+			u16 reduce_link = links & vif->active_links;
+
+			if (!reduce_link)
+				reduce_link = links & (~links + 1U);
+			dev_warn(dev->mt76.dev,
+				 "TTLM: unsupported links > 1, reduce link (0x%x to 0x%x)",
+				 links, reduce_link);
+			links = reduce_link;
+		}
+
+		for (tid = 0; tid < IEEE80211_TTLM_NUM_TIDS; tid++) {
+			adv.downlink[tid] = links;
+			adv.uplink[tid] = links;
+		}
+		adv.valid = true;
+		map = &adv;
+	}
+
+	ret = mt792x_mcu_set_ttlm(dev, vif, map);
+	if (ret) {
+		/* The FW can reject the command while it is busy. Keep the
+		 * cached state and retry from a timer: no mac80211 event is
+		 * going to re-trigger us. Any other error (no AP sta, no
+		 * memory, MCU timeout which already triggers a chip reset)
+		 * will not go away by retrying.
+		 */
+		if (mt7925_ttlm_err_retryable(ret) && !dev->hw_full_reset &&
+		    ++mvif->mlo_ttlm_retries <= MT7925_T2LM_MAX_RETRIES) {
+			unsigned long delay;
+
+			delay = msecs_to_jiffies(MT7925_T2LM_RETRY_MS);
+			dev_err(dev->mt76.dev,
+				"TTLM: programming failed: %d, retry %u\n",
+				ret, mvif->mlo_ttlm_retries);
+			wiphy_delayed_work_queue(mt76_hw(dev)->wiphy,
+						 &dev->mlo_ttlm_retry, delay);
+		} else {
+			dev_warn(dev->mt76.dev,
+				 "TTLM: programming failed: %d, giving up\n",
+				 ret);
+			mvif->mlo_ttlm_retries = 0;
+		}
+		return;
+	}
+	mvif->mlo_ttlm_retries = 0;
+
+	dev_info(dev->mt76.dev,
+		 "TTLM: programmed %s map (valid_links=0x%x active_links=0x%x dormant_links=0x%x)\n",
+		 !map ? "default" : "target",
+		 vif->valid_links, vif->active_links,
+		 vif->dormant_links);
+}
+
+static void
+mt7925_mlo_t2lm_iter(void *priv, u8 *mac, struct ieee80211_vif *vif)
+{
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+
+	/* only reprogram the vifs whose last attempt failed */
+	if (!mvif->mlo_ttlm_retries)
+		return;
+
+	mt7925_mlo_ttlm(priv, vif);
+}
+
+void mt7925_mlo_ttlm_retry_work(struct wiphy *wiphy, struct wiphy_work *work)
+{
+	struct mt792x_dev *dev = container_of(work, struct mt792x_dev,
+					      mlo_ttlm_retry.work);
+	struct ieee80211_hw *hw = mt76_hw(dev);
+
+	mt792x_mutex_acquire(dev);
+	/* A chip reset wipes the FW state; mt7925_mac_reset_vif_work()
+	 * brings the links back up and mac80211 will notify us again.
+	 * The reset work cannot take the wiphy mutex to cancel us, so bail
+	 * out here instead.
+	 */
+	if (!dev->hw_full_reset)
+		ieee80211_iterate_active_interfaces_mtx(hw,
+							IEEE80211_IFACE_ITER_RESUME_ALL,
+							mt7925_mlo_t2lm_iter,
+							dev);
+	mt792x_mutex_release(dev);
+}
+
 void mt7925_scan_work(struct work_struct *work)
 {
 	struct mt792x_phy *phy;
@@ -2568,6 +2683,7 @@ static int mt7925_suspend(struct ieee80211_hw *hw,
 
 	cancel_delayed_work_sync(&dev->pm.ps_work);
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
+	wiphy_delayed_work_cancel(hw->wiphy, &dev->mlo_ttlm_retry);
 	mt76_connac_free_pending_tx_skbs(&dev->pm, NULL);
 
 	mt792x_mutex_acquire(dev);
@@ -3057,6 +3173,8 @@ static void mt7925_vif_cfg_changed(struct ieee80211_hw *hw,
 	mt792x_mutex_acquire(dev);
 
 	if (changed & BSS_CHANGED_ASSOC) {
+		mvif->mlo_ttlm_retries = 0;
+
 		mt7925_mcu_sta_update(dev, NULL, vif,
 				      &mvif->sta.deflink, true,
 				      MT76_STA_INFO_STATE_ASSOC);
@@ -3100,6 +3218,9 @@ static void mt7925_vif_cfg_changed(struct ieee80211_hw *hw,
 		}
 	}
 
+	if (changed & (BSS_CHANGED_MLD_TTLM | BSS_CHANGED_MLD_VALID_LINKS))
+		mt7925_mlo_ttlm(dev, vif);
+
 	mt792x_mutex_release(dev);
 
 	if (vif->type == NL80211_IFTYPE_NAN &&
@@ -3356,6 +3477,94 @@ mt7925_can_activate_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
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
@@ -3696,6 +3905,7 @@ static void mt7925_stop(struct ieee80211_hw *hw, bool suspend)
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
+	wiphy_delayed_work_cancel(hw->wiphy, &dev->mlo_ttlm_retry);
 
 	mt792x_stop(hw, suspend);
 	wiphy_work_cancel(hw->wiphy, &dev->reset_vif_work);
@@ -3764,6 +3974,7 @@ const struct ieee80211_ops mt7925_ops = {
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
index 611883192ad5..5be8aa888660 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -151,6 +151,9 @@ struct mt7925_uni_starec_event {
 	} __packed hdr;
 	u8 tlv[];
 } __packed;
+/* retry T2LM programming when the FW rejects the command (e.g. busy) */
+#define MT7925_T2LM_RETRY_MS		100
+#define MT7925_T2LM_MAX_RETRIES		10
 
 struct mt7925_uni_rssi_monitor_event {
 		__le16 tag;
@@ -339,6 +342,30 @@ mt7925_mlo_is_emlsr(struct mt792x_phy *phy, struct ieee80211_vif *vif)
 	       hweight16(mvif->valid_links) < 3;
 }
 
+static inline u8 mt7925_ttlm_supported(struct mt792x_dev *dev)
+{
+	if (dev->phy.chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_TTLM_SAME_EN))
+		return IEEE80211_MLD_CAP_OP_TID_TO_LINK_MAP_NEG_SUPP_SAME;
+	return 0;
+}
+
+/* Only a FW rejection (e.g. FW busy) is worth retrying. An MCU timeout
+ * already triggers a chip reset, the other errors are not transient.
+ */
+static inline bool mt7925_ttlm_err_retryable(int err)
+{
+	return err == -EREMOTEIO || err == -EBUSY;
+}
+
+static inline void mt7925_mlo_ttlm_retry_cancel(struct mt792x_dev *dev)
+{
+	struct wiphy *wiphy = mt76_hw(dev)->wiphy;
+
+	wiphy_lock(wiphy);
+	wiphy_delayed_work_cancel(wiphy, &dev->mlo_ttlm_retry);
+	wiphy_unlock(wiphy);
+}
+
 extern const struct ieee80211_ops mt7925_ops;
 
 int __mt7925_start(struct mt792x_phy *phy);
@@ -399,6 +426,7 @@ int mt7925_mcu_uni_rx_ba(struct mt792x_dev *dev,
 			 struct ieee80211_ampdu_params *params,
 			 struct ieee80211_vif *vif, bool enable);
 void mt7925_mlo_pm_work(struct work_struct *work);
+void mt7925_mlo_ttlm_retry_work(struct wiphy *wiphy, struct wiphy_work *work);
 void mt7925_scan_work(struct work_struct *work);
 void mt7925_roc_work(struct work_struct *work);
 void mt7925_csa_work(struct work_struct *work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
index b99d4e148d61..01e82470caa3 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
@@ -123,6 +123,7 @@ static void mt7925e_unregister_device(struct mt792x_dev *dev)
 	if (is_mt7928(&dev->mt76))
 		cancel_delayed_work_sync(&dev->perf.work);
 	mt792x_reset_vif_work_cancel(dev);
+	mt7925_mlo_ttlm_retry_cancel(dev);
 	mt76_for_each_q_rx(&dev->mt76, i)
 		napi_disable(&dev->mt76.napi[i]);
 	cancel_delayed_work_sync(&pm->ps_work);
@@ -832,6 +833,7 @@ static int mt7925_pci_suspend(struct device *device)
 	flush_work(&dev->clear_airtime_work);
 	cancel_delayed_work_sync(&pm->ps_work);
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
+	mt7925_mlo_ttlm_retry_cancel(dev);
 	cancel_work_sync(&pm->wake_work);
 
 	mt7925_roc_abort_sync(dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index f1dffb5dddac..90559f863cf0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -158,6 +158,7 @@ static void mt7925u_stop(struct ieee80211_hw *hw, bool suspend)
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
+	wiphy_delayed_work_cancel(hw->wiphy, &dev->mlo_ttlm_retry);
 
 	mt792xu_stop(hw, suspend);
 	wiphy_work_cancel(hw->wiphy, &dev->reset_vif_work);
@@ -291,6 +292,7 @@ static int mt7925u_suspend(struct usb_interface *intf, pm_message_t state)
 	flush_work(&dev->reset_work);
 	flush_work(&dev->clear_airtime_work);
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
+	mt7925_mlo_ttlm_retry_cancel(dev);
 
 	mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, false);
 	ret = wait_event_timeout(dev->wait,
@@ -372,6 +374,7 @@ static void mt7925u_disconnect(struct usb_interface *usb_intf)
 	if (dev) {
 		cancel_work_sync(&dev->nan_deferred_work);
 		cancel_work_sync(&dev->clear_airtime_work);
+		mt7925_mlo_ttlm_retry_cancel(dev);
 	}
 
 	mt792xu_disconnect(usb_intf);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 2ece85a0022b..7455c2b13947 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -58,6 +58,7 @@ enum mt792x_chip_cap {
 	MT792x_CHIP_CAP_MLO_EN = 8,		/* MLO_MLSR_SUPPORT */
 	MT792x_CHIP_CAP_MLO_EML_EN = 9,		/* MLO_EMLSR_SUPPORT */
 	MT792x_CHIP_CAP_MLO_HYBRID_EN = 10,	/* MLO_HYBRID_SUPPORT */
+	MT792x_CHIP_CAP_MLO_TTLM_SAME_EN = 11,  /* TTLM SAME_TID SUPPORT */
 	MT792x_CHIP_CAP_AXIDMA_EN = 16,		/* WF_AXIDMA_SUPPORT */
 };
 
@@ -307,6 +308,8 @@ struct mt792x_vif {
 	u16 fw_unusable_links;
 	u8 deflink_id;
 	enum mt792x_mlo_pm_state mlo_pm_state;
+	/* consecutive failed T2LM programming attempts, see mlo_ttlm_retry */
+	u8 mlo_ttlm_retries;
 
 	struct work_struct csa_work;
 	struct timer_list csa_timer;
@@ -474,6 +477,7 @@ struct mt792x_dev {
 
 	struct work_struct ipv6_ns_work;
 	struct delayed_work mlo_pm_work;
+	struct wiphy_delayed_work mlo_ttlm_retry;
 	struct work_struct clear_airtime_work;
 	spinlock_t wtbl_update_lock;
 	u32 wtbl_update_mask[MT792x_WTBL_SIZE];
-- 
2.45.2


