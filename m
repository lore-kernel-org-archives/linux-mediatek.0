Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC6C606A33F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b3D5sop8;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qQWEhFxO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TnbDp8hxGGBAVJdzdzpWsCElfcudVNMOgZZLsbJudRI=; b=b3D5sop8elQU0YNgdebJN/Dutd
	6mKCexmUexmsXGxkITZvmjds1Ky7wxWwezpg8AvMGJRzOfgUarBGpriNnueZuGoe0ho2tYe43d11k
	9G80X3yijLRF5ZzaOWcBA38AUQeRpajqyuYeYgYEtpUwLu7lrfungf3frBeAYsxKOk/KjKT/TdsQV
	EdIRa2ovd95T6yWdOiq23SnJxmUNWlbkvh1rnibs1EFfD9ULUAq2f5Nl79ZsdgSkbQ2N4JzYJtReb
	xh+EqHaYcg0Ryooq11Dq+/RkDiLVJKJaH5M6MWfZ7t4XAnV9APBagNy2f4KFUXdrFiLROuaH0LCjC
	u9JvIwYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyS-0000000Av0w-2FHx;
	Tue, 15 Dec 2026 14:57:52 +0000
Received: from [216.200.240.185] (helo=mailgw02.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyE-0000000Auc3-3bU9;
	Tue, 15 Dec 2026 14:57:40 +0000
X-UUID: d5567436f89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=TnbDp8hxGGBAVJdzdzpWsCElfcudVNMOgZZLsbJudRI=;
	b=qQWEhFxOozwD0qj9wnJooaCE649s6CoBapFnKbyyfzJpVFLafB5vr7Ky/5cx4U6Cv0MNH6WCC1P0Y1ePZ9uRPzKd+aF1Pe9wEUo56Y1F5E+iqUBkMyIGlEfCy7be2gr4cK+BYKPN6nimqDWTP6iD3YVUVpGtcQFqDMEZhSpJQWs=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:75a16c61-e52a-4d43-8027-182a4e5edaa2,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:919dd665-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d5567436f89711f1a170bf5142e12a73-20261215
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 687992785; Tue, 15 Dec 2026 07:57:22 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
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
Subject: [PATCH v2 01/22] wifi: mt76: mt7925: fix the basic rate sent in the STA phy TLV
Date: Tue, 15 Dec 2026 22:56:50 +0800
Message-ID: <20261215145712.635341-2-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065739_234394_D845994D 
X-CRM114-Status: GOOD (  15.84  )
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

phy->basic_rate took link_conf->basic_rates, indexes into the mac80211
rate table of the band, but the firmware reads its own rate set and pinned
the MMPDU rate to CCK 1M on 5/6 GHz. Convert the BSS basic rates to the
firmware rate set; a NAN vif gets them from the NAN PHY setting instead.

Fixes: 479146078a21 ("wifi: mt76: mt7925: fix connect to 80211b mode fail in 2Ghz band")
Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 40 ++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 96a03f5fcb93..a8c6540dd16c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -2255,18 +2255,45 @@ mt7925_mcu_sta_amsdu_tlv(struct sk_buff *skb,
 	}
 }
 
+/* Convert the basic rates of a BSS, indexes into the mac80211 rate table of
+ * the band, to the firmware rate set. fw_rates[] lists the rates of the
+ * firmware rate set bits in order, in units of 100 kbps.
+ */
+static u16
+mt7925_mcu_basic_rate_set(struct ieee80211_supported_band *sband,
+			  u32 basic_rates)
+{
+	static const u16 fw_rates[] = {
+		10, 20, 55, 110, 220, 330,		/* CCK */
+		60, 90, 120, 180, 240, 360, 480, 540,	/* OFDM */
+	};
+	unsigned long basic = basic_rates;
+	u16 rate_set = 0;
+	int i, j;
+
+	for_each_set_bit(i, &basic, sband->n_bitrates)
+		for (j = 0; j < ARRAY_SIZE(fw_rates); j++)
+			if (sband->bitrates[i].bitrate == fw_rates[j])
+				rate_set |= BIT(j);
+
+	return rate_set;
+}
+
 static void
 mt7925_mcu_sta_phy_tlv(struct sk_buff *skb,
 		       struct ieee80211_vif *vif,
 		       struct ieee80211_link_sta *link_sta)
 {
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+	struct wiphy *wiphy = mvif->phy->mt76->hw->wiphy;
 	struct ieee80211_bss_conf *link_conf;
 	struct cfg80211_chan_def *chandef;
 	struct mt792x_bss_conf *mconf;
 	struct sta_rec_phy *phy;
+	enum nl80211_band band;
 	struct tlv *tlv;
 	u8 af = 0, mm = 0;
+	u16 basic_rate;
 
 	link_conf = mt792x_vif_to_bss_conf(vif, link_sta->link_id);
 	mconf = mt792x_vif_to_link(mvif, link_sta->link_id);
@@ -2287,7 +2314,18 @@ mt7925_mcu_sta_phy_tlv(struct sk_buff *skb,
 							    link_sta);
 	}
 
-	phy->basic_rate = cpu_to_le16((u16)link_conf->basic_rates);
+	/* A NAN vif has no channel or BSS basic rates; its basic rates are set
+	 * by mt7925_nan_update_phy_setting(), so leave the field at 0 here.
+	 */
+	if (!mt7925_vif_is_nan(vif)) {
+		band = chandef->chan->band;
+		basic_rate = mt7925_mcu_basic_rate_set(wiphy->bands[band],
+						       link_conf->basic_rates);
+		if (!basic_rate)
+			basic_rate = band == NL80211_BAND_2GHZ ?
+				     HR_DSSS_ERP_BASIC_RATE : OFDM_BASIC_RATE;
+		phy->basic_rate = cpu_to_le16(basic_rate);
+	}
 	if (link_sta->ht_cap.ht_supported) {
 		af = link_sta->ht_cap.ampdu_factor;
 		mm = link_sta->ht_cap.ampdu_density;
-- 
2.45.2


