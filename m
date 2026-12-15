Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEBA606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mXwo9uc9;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=FFDF/Cx/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qeeBsP/pBx1lbSSr9nD1dTzhp5gLtBlpuMDinFXfiJA=; b=mXwo9uc9ctnb20meRoMRBhzAh5
	EN4tLxvb5lNhDQasxWFyn+BaNufx9c3GkVZTI9taRl1m83Hb9x9L5dd7W4Q7+Se5QTlhIG94akNW7
	CSUaHA1OWl0FdFr+P8WvfSnIduwThYuJ6uI0eZs4dAFuQehxHb55A/rIvmhNXpy8Ft2eQ2VIShuvA
	Ed/iOmZMenv95liduDQ7XKLPmcJKZKXenTakMZPfw5PWmxxA6MCvODzMV4zknPZpIqOdef2/pi2jF
	+leNh6I82NQT0IoNqafS6BuiBfgGgYjvRensMz6US/AjaPgrUU9PLmt1AldhUS5slvGc/0sbZPyp4
	LNkwhmTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTzr-0000000AwN1-1fjz;
	Tue, 15 Dec 2026 14:59:19 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyI-0000000Auec-34BX;
	Tue, 15 Dec 2026 14:57:50 +0000
X-UUID: d68c286ef89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=qeeBsP/pBx1lbSSr9nD1dTzhp5gLtBlpuMDinFXfiJA=;
	b=FFDF/Cx/YLBjKVHsOl9cO94WoGe038M0gTXyaC+cerYact0wgLk+WOFANP+1YNjNCzsjpIi2TSqRK4EzAVaKVwdIxXaAEz/AKOlt3UigSsXXif85BP9Nlhq5MK+GyBnIsV7j8usdk/dY0OLMCfB3pMAEjGbyUBvMhuVwBRV/6GU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:c9832a77-13fd-423c-aec0-9fb725b4fec7,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9eef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d68c286ef89711f1a170bf5142e12a73-20261215
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 927515131; Tue, 15 Dec 2026 07:57:24 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:23 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 21/22] wifi: mt76: mt7925: remap hybrid-MLO TX to the primary link OMAC
Date: Tue, 15 Dec 2026 22:57:10 +0800
Message-ID: <20261215145712.635341-22-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065742_862865_B7E25DBA 
X-CRM114-Status: GOOD (  18.06  )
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

In 3-link hybrid MLO the firmware aggregates all links under the primary
link OMAC. Derive the OM remap index from valid_links when the BSS MLD
TLV is built, set it in the TLV and the TXD (OM_MAP is BIT(8) on MT7927,
BIT(9) on the others), and enable hybrid mode in the TLV. Nothing changes
without MT792x_CHIP_CAP_MLO_HYBRID_EN.

On deactivate clear the group, link, remap and hybrid mode of the BSS
MLD TLV, so the firmware drops the OM remap and the deflink TX OWN_MAC
no longer points at the old MLO primary OMAC after a reconnect.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mac.c   | 13 +++++++++-
 .../net/wireless/mediatek/mt76/mt7925/main.c  |  5 ++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 24 ++++++++++++++-----
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  5 ++++
 4 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 27088c921610..7bbeaec60023 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -874,6 +874,7 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 	bool inband_disc = !!(changed & (BSS_CHANGED_UNSOL_BCAST_PROBE_RESP |
 					 BSS_CHANGED_FILS_DISCOVERY));
 	struct mt792x_bss_conf *mconf;
+	u32 om_map = 0;
 
 	mconf = vif ? mt792x_vif_to_link_rcu((struct mt792x_vif *)vif->drv_priv,
 					     wcid->link_id) : NULL;
@@ -885,6 +886,16 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 		band_idx = mvif->band_idx;
 	}
 
+	/* hybrid MLO: send every link under the primary OMAC via the OM remap
+	 * table
+	 */
+	if (mconf && mconf->om_remap_idx != MT792x_OM_REMAP_IDX_NONE) {
+		omac_idx = mconf->om_remap_idx;
+		/* OM_MAP is BIT(8) on MT7927, BIT(9) on the others */
+		om_map = is_mt7925(dev) || is_mt7928(dev) ?
+			 MT_TXD2_OWN_MAC_MAP_V2 : MT_TXD2_OWN_MAC_MAP;
+	}
+
 	if (inband_disc) {
 		p_fmt = MT_TX_TYPE_FW;
 		q_idx = MT_LMAC_ALTX0;
@@ -917,7 +928,7 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 		val |= FIELD_PREP(MT_TXD1_TGID, band_idx);
 
 	txwi[1] = cpu_to_le32(val);
-	txwi[2] = 0;
+	txwi[2] = cpu_to_le32(om_map);
 
 	val = FIELD_PREP(MT_TXD3_REM_TX_COUNT, 15);
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 4dd960b166df..64548bd2bcdf 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -414,6 +414,11 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 		mconf->mt76.omac_idx = mvif->bss_conf.mt76.idx;
 	else
 		mconf->mt76.omac_idx = mconf->mt76.idx;
+	/* The hybrid-MLO TX OM remap index is derived per BSS_INFO from the
+	 * current valid_links in mt7925_mcu_bss_mld_tlv(), not here: the deflink
+	 * is added before the MLD exists.
+	 */
+	mconf->om_remap_idx = MT792x_OM_REMAP_IDX_NONE;
 	mconf->mt76.band_idx = MT792x_BAND_AUTO;
 
 	mconf->absent = false;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 9e5106f17f1b..b9312c7f6077 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -3558,18 +3558,21 @@ mt7925_mcu_bss_bmc_tlv(struct sk_buff *skb, struct mt792x_phy *phy,
 
 static void
 mt7925_mcu_bss_mld_tlv(struct sk_buff *skb,
-		       struct ieee80211_bss_conf *link_conf)
+		       struct ieee80211_bss_conf *link_conf, bool enable)
 {
 	struct ieee80211_vif *vif = link_conf->vif;
 	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(link_conf);
 	struct mt792x_vif *mvif = (struct mt792x_vif *)link_conf->vif->drv_priv;
 	struct mt792x_phy *phy = mvif->phy;
 	struct bss_mld_tlv *mld;
+	bool is_mld, is_hybrid;
 	struct tlv *tlv;
-	bool is_mld;
 
-	is_mld = ieee80211_vif_is_mld(link_conf->vif) ||
-		 (hweight16(mvif->valid_links) > 1);
+	/* deactivate drops the MLD and its OM remap */
+	is_mld = enable && (ieee80211_vif_is_mld(link_conf->vif) ||
+			    (hweight16(mvif->valid_links) > 1));
+	is_hybrid = enable &&
+		    mt7925_mlo_is_3_links_hybrid(phy, mvif->valid_links);
 
 	tlv = mt76_connac_mcu_add_tlv(skb, UNI_BSS_INFO_MLD, sizeof(*mld));
 	mld = (struct bss_mld_tlv *)tlv;
@@ -3578,7 +3581,16 @@ mt7925_mcu_bss_mld_tlv(struct sk_buff *skb,
 	/* apply the index of the primary link */
 	mld->group_mld_id = is_mld ? mvif->bss_conf.mt76.idx : 0xff;
 	mld->own_mld_id = mconf->mt76.idx + 32;
-	mld->remap_idx = 0xff;
+	/* Hybrid MLO remaps every link's TX OWN_MAC to the primary link OMAC;
+	 * derive it here from the current valid_links so the deflink (added
+	 * before the MLD existed) is covered too, and cache it for the TX path.
+	 */
+	mld->remap_idx = is_hybrid ? mvif->bss_conf.mt76.omac_idx :
+				     MT792x_OM_REMAP_IDX_NONE;
+	mconf->om_remap_idx = mld->remap_idx;
+
+	/* enable hybrid MLO in firmware */
+	mld->hybrid_mode = is_hybrid;
 
 	/* single active link, STR is not supported */
 	mld->max_link_num = 0;
@@ -3724,7 +3736,7 @@ int mt7925_mcu_add_bss_info_sta(struct mt792x_phy *phy,
 	mt7925_mcu_bss_sec_tlv(skb, link_conf);
 	mt7925_mcu_bss_bmc_tlv(skb, phy, ctx, link_conf);
 	mt7925_mcu_bss_qos_tlv(skb, link_conf);
-	mt7925_mcu_bss_mld_tlv(skb, link_conf);
+	mt7925_mcu_bss_mld_tlv(skb, link_conf, enable);
 	mt7925_mcu_bss_ifs_tlv(skb, link_conf);
 
 	if (link_conf->he_support) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 08735671cb09..0a007abedaee 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -95,6 +95,9 @@ enum mt792x_chip_cap {
 #define MT792x_SDIO_HDR_TX_BYTES	GENMASK(15, 0)
 #define MT792x_SDIO_HDR_PKT_TYPE	GENMASK(17, 16)
 
+/* no OM remap */
+#define MT792x_OM_REMAP_IDX_NONE	0xff
+
 struct mt792x_vif;
 struct mt792x_sta;
 
@@ -207,6 +210,8 @@ struct mt792x_bss_conf {
 	bool dev_active;
 
 	bool absent;
+	/* TX OM remap index, MT792x_OM_REMAP_IDX_NONE if none */
+	u8 om_remap_idx;
 
 	/* For group-addressed frames that are sent outside a TXQ */
 	struct mt792x_link_sta bmc;
-- 
2.45.2


