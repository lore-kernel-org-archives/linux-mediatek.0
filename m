Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D1D606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aqf322SN;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=TYVmjbl0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sdj8rcPy3pvARNB8tWAfXtCbBDLN2TdmfDFtv/r5wQA=; b=aqf322SNMb4NWfdrVy+zHVS0LF
	zM5YReERBIP24bJGPdQ1Er1Yw0/6hLX6QY1IwsKUYMcGPYuD91UeUrFyyI2ltdZBrBFPRdI+AgbNu
	KFWJBe15k6gX/It8x36fun8/FZ9KPsLedQRbwtk2MYYgzfbKDqyDnc5baIFMkG0fxhtIqRY+7GLNP
	dYhqEFRfmjCZElKHyIAJ80/+jPDUBlsTPHPPU8pULW3F/15EEsK48Z7+vEqmSfJJMD3v62nI6Wwq5
	cc2XXooYQRJdjNbY4xazGSPme0j3poiFVXcAJ/7Q8XAaFStsSVrj18XoiH+Rplm8WzbEMdfUl8J1K
	6KG5l2ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTzp-0000000AwIe-1XQ2;
	Tue, 15 Dec 2026 14:59:17 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyI-0000000AugW-3DL2;
	Tue, 15 Dec 2026 14:57:48 +0000
X-UUID: d75769fcf89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=sdj8rcPy3pvARNB8tWAfXtCbBDLN2TdmfDFtv/r5wQA=;
	b=TYVmjbl06UDgk44GqYBQnoS5mZGgGTuCKVctURQ0JmMV8hHsJtbwZhcpHrc1A9ZrALt2GCTNNd47A/Z58JQn6dfoeqNl1bljBOv75oQwWx6p+pARECcEVaOzwy8onP5vEz13B0ZjmaCrw57dQWBhkZSN77uGMHqwRrWgpnlnBfM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:c44f058f-c5e7-4c55-96d4-aaad7a03d26d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:a7a3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d75769fcf89711f1a170bf5142e12a73-20261215
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1771553947; Tue, 15 Dec 2026 07:57:26 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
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
Subject: [PATCH v2 13/22] wifi: mt76: mt7925: assign a per-MLD firmware link index
Date: Tue, 15 Dec 2026 22:57:02 +0800
Message-ID: <20261215145712.635341-14-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065742_870108_EEF3F3F0 
X-CRM114-Status: GOOD (  16.35  )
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

mt7925_mac_link_bss_add() used hweight16(mvif->valid_links) as the
firmware link index. mvif->valid_links is only updated after the add
loop, so the links added in one call all got the same index. After a
link was removed, a new link could also get the index of a link that is
still in use.

Have the caller pass the index instead: the lowest one that no remaining
link of the MLD uses. Also send it in the BSS_INFO basic TLV, which still
sent the BSS index, so that BSS_INFO and DEV_INFO carry the same value.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 26 +++++++++++++++----
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  2 +-
 2 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index f7eb24cbbfe6..3611b7e23db2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -389,7 +389,8 @@ static void mt7925_mac_link_bss_unwind(struct mt792x_dev *dev,
 
 static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 				   struct ieee80211_bss_conf *link_conf,
-				   struct mt792x_link_sta *mlink)
+				   struct mt792x_link_sta *mlink,
+				   u8 link_idx)
 {
 	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(link_conf);
 	struct ieee80211_vif *vif = link_conf->vif;
@@ -427,7 +428,10 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 
 	mconf->mt76.wmm_idx = ieee80211_vif_is_mld(vif) ?
 			      0 : mconf->mt76.idx % MT76_CONNAC_MAX_WMM_SETS;
-	mconf->mt76.link_idx = hweight16(mvif->valid_links);
+	/* Per-MLD 0-based link index for the firmware, independent of the
+	 * device-wide BSS index (mt76.idx).
+	 */
+	mconf->mt76.link_idx = ieee80211_vif_is_mld(vif) ? link_idx : 0;
 
 	if (mvif->phy->mt76->chandef.chan &&
 	    mvif->phy->mt76->chandef.chan->band != NL80211_BAND_2GHZ)
@@ -502,7 +506,7 @@ mt7925_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	mvif->deflink_id = IEEE80211_LINK_UNSPECIFIED;
 	mvif->mlo_pm_state = MT792x_MLO_LINK_DISASSOC;
 
-	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink);
+	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink, 0);
 	if (ret < 0) {
 		struct mt76_wcid *wcid = &mvif->sta.deflink.wcid;
 
@@ -2721,9 +2725,11 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	unsigned long rem = old_links & ~new_links;
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct mt792x_phy *phy = mt792x_hw_phy(hw);
+	unsigned long added = 0, used_idx = 0;
+	unsigned long keep = old_links & ~rem;
 	struct ieee80211_bss_conf *link_conf;
-	unsigned long added = 0;
 	unsigned int link_id;
+	u8 link_idx;
 	int err;
 
 	if (old_links == new_links)
@@ -2771,6 +2777,13 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		mt792x_mac_link_bss_remove(dev, &mvif->bss_conf,
 					   &mvif->sta.deflink);
 
+	/* firmware link indexes still taken by the links that stay */
+	for_each_set_bit(link_id, &keep, IEEE80211_MLD_MAX_NUM_LINKS) {
+		mconf = mt76_dereference(mvif->link_conf[link_id], &dev->mt76);
+		if (mconf)
+			used_idx |= BIT(mconf->mt76.link_idx);
+	}
+
 	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
 		mconf = mconfs[link_id];
 		mlink = mlinks[link_id];
@@ -2779,7 +2792,10 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		rcu_assign_pointer(mvif->link_conf[link_id], mconf);
 		rcu_assign_pointer(mvif->sta.link[link_id], mlink);
 
-		err = mt7925_mac_link_bss_add(dev, link_conf, mlink);
+		link_idx = ffz(used_idx);
+		used_idx |= BIT(link_idx);
+
+		err = mt7925_mac_link_bss_add(dev, link_conf, mlink, link_idx);
 		if (err < 0)
 			goto free;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index d5239d12db76..09aae60e089b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -3355,7 +3355,7 @@ mt7925_mcu_bss_basic_tlv(struct sk_buff *skb,
 	basic_req->bcn_interval = cpu_to_le16(link_conf->beacon_int);
 	basic_req->dtim_period = link_conf->dtim_period;
 	basic_req->bmc_tx_wlan_idx = cpu_to_le16(bmc_tx_wlan_idx);
-	basic_req->link_idx = mconf->mt76.idx;
+	basic_req->link_idx = mconf->mt76.link_idx;
 	basic_req->sta_idx = cpu_to_le16(sta_wlan_idx);
 	basic_req->omac_idx = mconf->mt76.omac_idx;
 	basic_req->band_idx = mconf->mt76.band_idx;
-- 
2.45.2


