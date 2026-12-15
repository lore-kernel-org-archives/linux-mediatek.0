Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF162606A338
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j3jJaU+S;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Wcw7TFwh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zRHGnzaftdr1DSXbNHMyWYmHnuKgzBnsvzyqz09rqtA=; b=j3jJaU+SwfxlL3mVBx2D95yvRW
	xwE0Ow3tOWQbCWs2v1wKgTQlYh9WvuG3w++eh0M5JbYSLmOhNxZ+SKznBydJGYlgvz4P4TLTb9l2Z
	pv0IK/3xZM2VZS7xB/py2dRMDcUrtHu5pQpFBTIrjeN+qnq45CTrOZZdX+kSC9GFbtytQZogj5kkL
	FThv2wt6tVUdP2J+Q1HAmU+DOz7Rayjo+7WoA3NdUZkt25EWsk5Mw4tZmFjVtMnZt0lXyy8sRs/Do
	KfCKL3Y9Ca9gStvRZafTBCvTQvHcVoEjp+iLKBUx0YBYIQFnkpGo1C4V2Vf4UU2Jm1JobxaMpOFUE
	AGhbQokg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyS-0000000Av0f-1p9t;
	Tue, 15 Dec 2026 14:57:52 +0000
Received: from [216.200.240.184] (helo=mailgw01.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyE-0000000Aubt-2GMk;
	Tue, 15 Dec 2026 14:57:40 +0000
X-UUID: d67c0826f89711f1a36277631523a8d6-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=zRHGnzaftdr1DSXbNHMyWYmHnuKgzBnsvzyqz09rqtA=;
	b=Wcw7TFwhr5cnuQMC5g/WlYrNMZKuZmrog4i77quVWDuluq3Xpf7dvW0qml6AYY7VOVCQyc0P1ObRT9FvI9PTEuzn9WT7doaCIiPYWVyKOuDYmtZXMKz7JsrljtD2x6BsU2eXk8hscP4hoASnbHSH+SzLvOZd5v4DNi6+AskSWdU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:63da0635-e547-4045-ac6c-d84f9677a402,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:87a3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d67c0826f89711f1a36277631523a8d6-20261215
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 556914646; Tue, 15 Dec 2026 07:57:24 -0700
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
Subject: [PATCH v2 14/22] wifi: mt76: mt7925: share the primary OMAC across MLO links
Date: Tue, 15 Dec 2026 22:57:03 +0800
Message-ID: <20261215145712.635341-15-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065739_230380_240F1121 
X-CRM114-Status: GOOD (  11.47  )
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

Previously every MLD link used OMAC 0, which can clash with another
interface. Make each link reuse the primary link OMAC instead; only a
3-link hybrid MLD gives every link its own OMAC so each band's own MAC
is programmed independently.

Fixes: 0cb349d742d1 ("wifi: mt76: mt7925: update mt7925_mac_link_bss_add for MLO")
Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c    | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 3611b7e23db2..5485777c2199 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -390,7 +390,7 @@ static void mt7925_mac_link_bss_unwind(struct mt792x_dev *dev,
 static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 				   struct ieee80211_bss_conf *link_conf,
 				   struct mt792x_link_sta *mlink,
-				   u8 link_idx)
+				   bool share_omac, u8 link_idx)
 {
 	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(link_conf);
 	struct ieee80211_vif *vif = link_conf->vif;
@@ -409,8 +409,11 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 		}
 	}
 
-	mconf->mt76.omac_idx = ieee80211_vif_is_mld(vif) ?
-			       0 : mconf->mt76.idx;
+	/* Links share the primary OMAC except in 3-link hybrid mode. */
+	if (share_omac)
+		mconf->mt76.omac_idx = mvif->bss_conf.mt76.idx;
+	else
+		mconf->mt76.omac_idx = mconf->mt76.idx;
 	mconf->mt76.band_idx = MT792x_BAND_AUTO;
 
 	mconf->absent = false;
@@ -506,7 +509,8 @@ mt7925_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	mvif->deflink_id = IEEE80211_LINK_UNSPECIFIED;
 	mvif->mlo_pm_state = MT792x_MLO_LINK_DISASSOC;
 
-	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink, 0);
+	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink,
+				      true, 0);
 	if (ret < 0) {
 		struct mt76_wcid *wcid = &mvif->sta.deflink.wcid;
 
@@ -2729,6 +2733,7 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	unsigned long keep = old_links & ~rem;
 	struct ieee80211_bss_conf *link_conf;
 	unsigned int link_id;
+	bool share_omac;
 	u8 link_idx;
 	int err;
 
@@ -2784,6 +2789,7 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			used_idx |= BIT(mconf->mt76.link_idx);
 	}
 
+	share_omac = !mt7925_mlo_is_3_links_hybrid(phy, new_links);
 	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
 		mconf = mconfs[link_id];
 		mlink = mlinks[link_id];
@@ -2795,7 +2801,8 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		link_idx = ffz(used_idx);
 		used_idx |= BIT(link_idx);
 
-		err = mt7925_mac_link_bss_add(dev, link_conf, mlink, link_idx);
+		err = mt7925_mac_link_bss_add(dev, link_conf, mlink,
+					      share_omac, link_idx);
 		if (err < 0)
 			goto free;
 
-- 
2.45.2


