Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFDD606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OsvWtUOn;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=s4HMgKr8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XIBxXibPjBSvkNFSMVA0bb6WLRyYe1dgbeJGcQz9mJg=; b=OsvWtUOn2JXJUSvv8LMGMy61Fs
	SvRH/ri1tJzCZE2XZttqxtl6jpPmMQe5yLRz+Ro34vz/mTBERahXb1xoVaM4M/s7SKNQ7u7WMOEZw
	aoy0N26fg00iJs+6c0fsuryvSayYVkMigHfE3EewcnSdhSEGCwBbC9v4CMyNxtuBD4U3i7C5VY3+Q
	mipNUgg1nR0tUF5Wrs8qYepMOwlpno1+Kry1Z2uESCM3MjRkeFNCGVOxCRI93Xus9cggnPgoOGY8y
	6DMKBT+lwWkmr4IGIML5PWFmX9tcC1we/vpbz1u2yZkn8+LSVk2tAKeRunKBZMgwfFxXOybXMXdS6
	crfku/bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTzl-0000000AwBn-2ycP;
	Tue, 15 Dec 2026 14:59:13 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyH-0000000Audo-2XwF;
	Tue, 15 Dec 2026 14:57:46 +0000
X-UUID: d57d04a2f89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=XIBxXibPjBSvkNFSMVA0bb6WLRyYe1dgbeJGcQz9mJg=;
	b=s4HMgKr8ipr+fVEgRGtTSAnX9OAydzlDMTOjTkCiL0JUw87rCSP7Vd0HRJ9QiTFehRPkwXJlVJLeJ2Wa5PWCG7Z2INzUly/6XBQDTjHDSg9U9cNBr8UVlBj04cChLG7lBA7uyl8wp06E/0tSK8b1Qi3yFmmvP3tAi2jeGPJsSbY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:773d04a9-7341-4900-983d-9395e094e76d,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:7ea3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d57d04a2f89711f1a170bf5142e12a73-20261215
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 40694898; Tue, 15 Dec 2026 07:57:23 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:20 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:20 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 02/22] wifi: mt76: mt792x: turn chip_cap bits into an enum of bit positions
Date: Tue, 15 Dec 2026 22:56:51 +0800
Message-ID: <20261215145712.635341-3-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065741_725150_5111806B 
X-CRM114-Status: GOOD (  15.74  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the MT792x_CHIP_CAP_* shifted-mask #defines with an enum of bit
positions, tested with BIT_ULL() as chip_cap is u64. New bits can be added
by index without hand-shifting masks. Also add the hybrid MLO capability
bit, MT792x_CHIP_CAP_MLO_HYBRID_EN.

No functional change.

This is a preparation patch before the MT7925 MLO hybrid/EMLSR work.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7921/main.c  |  4 ++--
 .../net/wireless/mediatek/mt76/mt7921/mcu.c   |  2 +-
 .../net/wireless/mediatek/mt76/mt7921/pci.c   |  2 +-
 .../net/wireless/mediatek/mt76/mt7921/regd.c  |  4 ++--
 .../net/wireless/mediatek/mt76/mt7921/regd.h  |  2 +-
 .../net/wireless/mediatek/mt76/mt7925/main.c  |  6 ++---
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  2 +-
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  4 ++--
 .../net/wireless/mediatek/mt76/mt7925/regd.c  |  4 ++--
 .../net/wireless/mediatek/mt76/mt7925/regd.h  |  2 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h   | 22 ++++++++++++-------
 11 files changed, 30 insertions(+), 24 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index e8e439b5525a..3d896a23c716 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -260,7 +260,7 @@ int __mt7921_start(struct mt792x_phy *phy)
 			return err;
 	}
 
-	if (phy->chip_cap & MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN) {
+	if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN)) {
 		mt7921_mcu_wf_rf_pin_ctrl(phy, WF_RF_PIN_INIT);
 		wiphy_rfkill_start_polling(mphy->hw->wiphy);
 	}
@@ -351,7 +351,7 @@ mt7921_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	}
 
 	vif->driver_flags |= IEEE80211_VIF_BEACON_FILTER;
-	if (phy->chip_cap & MT792x_CHIP_CAP_RSSI_NOTIFY_EVT_EN)
+	if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_RSSI_NOTIFY_EVT_EN))
 		vif->driver_flags |= IEEE80211_VIF_SUPPORTS_CQM_RSSI;
 
 	INIT_WORK(&mvif->csa_work, mt7921_csa_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
index 6171fa567d6b..95685748e832 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
@@ -1466,7 +1466,7 @@ int __mt7921_mcu_set_clc(struct mt792x_dev *dev, u8 *alpha2,
 	if (!clc)
 		return 0;
 
-	if (dev->phy.chip_cap & MT792x_CHIP_CAP_CLC_EVT_EN)
+	if (dev->phy.chip_cap & BIT_ULL(MT792x_CHIP_CAP_CLC_EVT_EN))
 		req.cap |= CLC_CAP_EVT_EN;
 
 	np = mt76_find_power_limits_node(&dev->mt76);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/pci.c b/drivers/net/wireless/mediatek/mt76/mt7921/pci.c
index 08e3535dd2f3..fdf03e80c9ee 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/pci.c
@@ -47,7 +47,7 @@ static void mt7921e_unregister_device(struct mt792x_dev *dev)
 	struct pci_dev *pdev = to_pci_dev(dev->mt76.dev);
 	struct ieee80211_hw *hw = mt76_hw(dev);
 
-	if (dev->phy.chip_cap & MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN)
+	if (dev->phy.chip_cap & BIT_ULL(MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN))
 		wiphy_rfkill_stop_polling(hw->wiphy);
 
 	mt7921_unregister_device(dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/regd.c b/drivers/net/wireless/mediatek/mt76/mt7921/regd.c
index 11a806e49c1e..dd636d3ce3c7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/regd.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/regd.c
@@ -417,7 +417,7 @@ int mt7921_regd_change(struct mt792x_phy *phy, char *alpha2)
 
 	if (MT7921_REGD_SUPPORTED(phy))
 		return mt7921_regd_update(phy, alpha2);
-	else if (phy->chip_cap & MT792x_CHIP_CAP_11D_EN)
+	else if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_11D_EN))
 		return regulatory_hint(wiphy, alpha2);
 	else
 		return mt7921_mcu_set_clc(dev, alpha2, ENVIRON_INDOOR);
@@ -434,7 +434,7 @@ int mt7921_regd_init(struct mt792x_phy *phy)
 		wiphy->regulatory_flags |= REGULATORY_WIPHY_SELF_MANAGED |
 					   REGULATORY_DISABLE_BEACON_HINTS;
 		return mt7921_regd_update(phy, "00");
-	} else if (phy->chip_cap & MT792x_CHIP_CAP_11D_EN)
+	} else if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_11D_EN))
 		wiphy->regulatory_flags |= REGULATORY_COUNTRY_IE_IGNORE |
 					   REGULATORY_DISABLE_BEACON_HINTS;
 	else
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/regd.h b/drivers/net/wireless/mediatek/mt76/mt7921/regd.h
index d4223ba8fbd5..d847da665bd4 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/regd.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/regd.h
@@ -53,7 +53,7 @@ struct mt7921_regd_query_req {
 };
 
 #define MT7921_REGD_SUPPORTED(phy) \
-	(((phy)->chip_cap & MT792x_CHIP_CAP_REGD_EN) && \
+	(((phy)->chip_cap & BIT_ULL(MT792x_CHIP_CAP_FWREGDCH_EN)) && \
 	(phy)->clc[MT792x_CLC_REGD])
 
 int mt7921_mcu_regd_update(struct mt792x_dev *dev, u8 *alpha2,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 266431f514e5..e8e00793b87c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -282,7 +282,7 @@ int mt7925_init_mlo_caps(struct mt792x_phy *phy)
 		},
 	};
 
-	if (!(phy->chip_cap & MT792x_CHIP_CAP_MLO_EN))
+	if (!(phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_EN)))
 		return 0;
 
 	ext_capab[0].eml_capabilities = phy->eml_cap;
@@ -357,7 +357,7 @@ int __mt7925_start(struct mt792x_phy *phy)
 	ieee80211_queue_delayed_work(mphy->hw, &mphy->mac_work,
 				     MT792x_WATCHDOG_TIME);
 
-	if (phy->chip_cap & MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN)
+	if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN))
 		wiphy_rfkill_start_polling(mphy->hw->wiphy);
 
 	return 0;
@@ -514,7 +514,7 @@ mt7925_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	}
 
 	vif->driver_flags |= IEEE80211_VIF_BEACON_FILTER;
-	if (phy->chip_cap & MT792x_CHIP_CAP_RSSI_NOTIFY_EVT_EN)
+	if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_RSSI_NOTIFY_EVT_EN))
 		vif->driver_flags |= IEEE80211_VIF_SUPPORTS_CQM_RSSI;
 
 	INIT_WORK(&mvif->csa_work, mt7925_csa_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index a8c6540dd16c..f0d2d4ff02ab 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -3339,7 +3339,7 @@ mt7925_mcu_bss_mld_tlv(struct sk_buff *skb,
 	mld->own_mld_id = mconf->mt76.idx + 32;
 	mld->remap_idx = 0xff;
 
-	if (phy->chip_cap & MT792x_CHIP_CAP_MLO_EML_EN) {
+	if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_EML_EN)) {
 		mld->eml_enable = !!(link_conf->vif->cfg.eml_cap &
 				     IEEE80211_EML_CAP_EMLSR_SUPP);
 	} else {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
index ab58e272f038..b99d4e148d61 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
@@ -45,7 +45,7 @@ static int mt7925e_init_reset(struct mt792x_dev *dev)
  */
 void mt7925e_axidma_cal_cache_init(struct mt792x_dev *dev)
 {
-	if (!(dev->phy.chip_cap & MT792x_CHIP_CAP_AXIDMA_EN))
+	if (!(dev->phy.chip_cap & BIT_ULL(MT792x_CHIP_CAP_AXIDMA_EN)))
 		return;
 
 	if (dev->cached_cal.va) {
@@ -101,7 +101,7 @@ static void mt7925e_unregister_device(struct mt792x_dev *dev)
 	struct mt76_connac_pm *pm = &dev->pm;
 	struct ieee80211_hw *hw = mt76_hw(dev);
 
-	if (dev->phy.chip_cap & MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN)
+	if (dev->phy.chip_cap & BIT_ULL(MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN))
 		wiphy_rfkill_stop_polling(hw->wiphy);
 
 	/* mt7925_init_work() sets hw_init_done, so cancel it first.
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/regd.c b/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
index 4c18f43892c7..690e074b5bd1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/regd.c
@@ -451,7 +451,7 @@ int mt7925_regd_change(struct mt792x_phy *phy, char *alpha2)
 
 	if (MT7925_REGD_SUPPORTED(phy)) {
 		return mt7925_regd_update(phy, alpha2);
-	} else if (phy->chip_cap & MT792x_CHIP_CAP_11D_EN) {
+	} else if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_11D_EN)) {
 		return regulatory_hint(wiphy, alpha2);
 	} else {
 		return mt7925_mcu_set_clc(dev, alpha2, ENVIRON_INDOOR);
@@ -470,7 +470,7 @@ int mt7925_regd_init(struct mt792x_phy *phy)
 		wiphy->regulatory_flags |= REGULATORY_WIPHY_SELF_MANAGED |
 					   REGULATORY_DISABLE_BEACON_HINTS;
 		return mt7925_regd_update(phy, "00");
-	} else if (phy->chip_cap & MT792x_CHIP_CAP_11D_EN) {
+	} else if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_11D_EN)) {
 		wiphy->regulatory_flags |= REGULATORY_COUNTRY_IE_IGNORE |
 					   REGULATORY_DISABLE_BEACON_HINTS;
 	} else {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/regd.h b/drivers/net/wireless/mediatek/mt76/mt7925/regd.h
index 65ef2b140f51..768887abb419 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/regd.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/regd.h
@@ -56,7 +56,7 @@ struct mt7925_regd_query_req {
 };
 
 #define MT7925_REGD_SUPPORTED(phy) \
-	(((phy)->chip_cap & MT792x_CHIP_CAP_REGD_EN) && \
+	(((phy)->chip_cap & BIT_ULL(MT792x_CHIP_CAP_FWREGDCH_EN)) && \
 	(phy)->clc[MT792x_CLC_REGD])
 
 int mt7925_mcu_regd_update(struct mt792x_dev *dev, u8 *alpha2,
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 893d22fa4bad..52ace8932e87 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -34,14 +34,20 @@
 #define MT792x_FW_CAP_NAN	BIT(5)
 #define MT792x_FW_CAP_CNM	BIT(7)
 
-#define MT792x_CHIP_CAP_CLC_EVT_EN BIT(0)
-#define MT792x_CHIP_CAP_RSSI_NOTIFY_EVT_EN BIT(1)
-#define MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN BIT(3)
-#define MT792x_CHIP_CAP_11D_EN BIT(4)
-#define MT792x_CHIP_CAP_REGD_EN BIT(5)
-#define MT792x_CHIP_CAP_MLO_EN BIT(8)
-#define MT792x_CHIP_CAP_MLO_EML_EN BIT(9)
-#define MT792x_CHIP_CAP_AXIDMA_EN BIT(16)
+/* Chip capability bit positions reported by firmware.
+ * Use with BIT_ULL(): chip_cap & BIT_ULL(MT792x_CHIP_CAP_x).
+ */
+enum mt792x_chip_cap {
+	MT792x_CHIP_CAP_CLC_EVT_EN = 0,		/* FWREGD_EVENT_SUPPORT */
+	MT792x_CHIP_CAP_RSSI_NOTIFY_EVT_EN = 1,
+	MT792x_CHIP_CAP_WF_RF_PIN_CTRL_EVT_EN = 3,
+	MT792x_CHIP_CAP_11D_EN = 4,		/* WF_DYNAMIC_11D_SUPPORT */
+	MT792x_CHIP_CAP_FWREGDCH_EN = 5,	/* WF_REGDCH_SUPPORT */
+	MT792x_CHIP_CAP_MLO_EN = 8,		/* MLO_MLSR_SUPPORT */
+	MT792x_CHIP_CAP_MLO_EML_EN = 9,		/* MLO_EMLSR_SUPPORT */
+	MT792x_CHIP_CAP_MLO_HYBRID_EN = 10,	/* MLO_HYBRID_SUPPORT */
+	MT792x_CHIP_CAP_AXIDMA_EN = 16,		/* WF_AXIDMA_SUPPORT */
+};
 
 /* NOTE: used to map mt76_rates. idx may change if firmware expands table */
 #define MT792x_BASIC_RATES_TBL	14
-- 
2.45.2


