Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A015606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oQfS58UX;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=On24Juzc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hzVAm6UWCxX87sZ+Frfd37x8tTF+G2jzVM9/jfvO1PU=; b=oQfS58UXGN4+pyRQwb0lUurvSr
	eKuGIHJYL/OFR5fCIB2mhFLBDkfHMe4sXKbTAwgtlWIoFUr5/SeCu7k/GByyjltP7nuf1wbPact44
	w1bnjKDTfcDKn7x2nYQ8z9lbL2QEsqxKCITZBUaweJzravmei6ER49sCYhortC90cc41nSIEKo67G
	MXTmmB0NfaYVBpEjSvQkBHgS2DRxeJN2I0liuf1rcG5fGfbeZZ3Iqyz/yL84xrhCgC8KmCbtryr31
	hLdnPR6lWfWT3VVeVQWZ0jN1Ar8riztTKR/TGyND9AFzb8Po/aoaWa333fCJohhmbOul3M34fsut4
	lvmeR/xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyi-0000000AvED-2hAk;
	Tue, 15 Dec 2026 14:58:08 +0000
Received: from [216.200.240.184] (helo=mailgw01.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyE-0000000AucW-2G0f;
	Tue, 15 Dec 2026 14:57:41 +0000
X-UUID: d5b4a768f89711f1a36277631523a8d6-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=hzVAm6UWCxX87sZ+Frfd37x8tTF+G2jzVM9/jfvO1PU=;
	b=On24Juzc+cNdG43BNip4cmoHyPfYHu8I1UhiDIL9nuQx/6VPpupX/t0LW8Zy2O7gbh1P37ETwjyl4LGL0xOpWihSGfEXcUlef/8bJcNAQ3JEjdY7yLJxGldj6qOhRb9djCTs+FwGcDrtserNDV8snUu/wgOKsGkuOuJafCSpOWY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:62ab4887-560d-49af-a81e-535d68a96ac1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:8ca3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d5b4a768f89711f1a36277631523a8d6-20261215
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 265960103; Tue, 15 Dec 2026 07:57:23 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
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
 Hsin <emery.hsin@mediatek.com>, Allen Chien <yung-lun.chien@mediatek.com>
Subject: [PATCH v2 05/22] wifi: mt76: mt7925: factor out mt7925_mac_link_sta_free_wcid()
Date: Tue, 15 Dec 2026 22:56:54 +0800
Message-ID: <20261215145712.635341-6-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065739_252559_A19CAF0F 
X-CRM114-Status: GOOD (  12.32  )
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

The host-side wcid unwind was open-coded in three places: clear the rcu
wcid pointer, run mt76_wcid_cleanup() and release the wcid mask bit,
unless msta->deflink_idx_kept leaves the deflink index to
__mt76_sta_remove(). Pull it into a single helper that takes the station
and call it from all of them. mt7925_mac_link_sta_remove() marks the
index as kept before the call.

No functional change.

This is a preparation patch before the MT7925 MLO hybrid/EMLSR work.

Co-developed-by: Allen Chien <yung-lun.chien@mediatek.com>
Signed-off-by: Allen Chien <yung-lun.chien@mediatek.com>
Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 34a65f741059..de858aef7607 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -1110,6 +1110,19 @@ mt7925_sta_link_idx_kept(struct mt792x_sta *msta, struct mt792x_link_sta *mlink)
 	return mlink == &msta->deflink && msta->deflink_idx_kept;
 }
 
+/* Undo the host-side publish of a link wcid. */
+static void mt7925_mac_link_sta_free_wcid(struct mt76_dev *mdev,
+					  struct mt792x_sta *msta,
+					  struct mt792x_link_sta *mlink)
+{
+	struct mt76_wcid *wcid = &mlink->wcid;
+
+	rcu_assign_pointer(mdev->wcid[wcid->idx], NULL);
+	mt76_wcid_cleanup(mdev, wcid);
+	if (!mt7925_sta_link_idx_kept(msta, mlink))
+		mt76_wcid_mask_clear(mdev->wcid_mask, wcid->idx);
+}
+
 static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 				   struct ieee80211_vif *vif,
 				   struct ieee80211_link_sta *link_sta,
@@ -1243,14 +1256,8 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 	if (pm_woken)
 		mt76_connac_power_save_sched(&dev->mphy, &dev->pm);
 out_wcid:
-	if (wcid_published) {
-		u16 idx = wcid->idx;
-
-		rcu_assign_pointer(dev->mt76.wcid[idx], NULL);
-		mt76_wcid_cleanup(mdev, wcid);
-		if (!mt7925_sta_link_idx_kept(msta, mlink))
-			mt76_wcid_mask_clear(mdev->wcid_mask, wcid->idx);
-	}
+	if (wcid_published)
+		mt7925_mac_link_sta_free_wcid(mdev, msta, mlink);
 	return ret;
 }
 
@@ -1272,7 +1279,6 @@ mt7925_mac_sta_unwind_links_host(struct mt792x_dev *dev,
 
 	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
 		struct mt792x_link_sta *mlink;
-		u16 idx;
 
 		mlink = rcu_replace_pointer(msta->link[link_id], NULL,
 					    lockdep_is_held(&dev->mt76.mutex));
@@ -1283,11 +1289,7 @@ mt7925_mac_sta_unwind_links_host(struct mt792x_dev *dev,
 		if (msta->deflink_id == link_id)
 			msta->deflink_id = IEEE80211_LINK_UNSPECIFIED;
 
-		idx = mlink->wcid.idx;
-		rcu_assign_pointer(dev->mt76.wcid[idx], NULL);
-		mt76_wcid_cleanup(&dev->mt76, &mlink->wcid);
-		if (!mt7925_sta_link_idx_kept(msta, mlink))
-			mt76_wcid_mask_clear(dev->mt76.wcid_mask, idx);
+		mt7925_mac_link_sta_free_wcid(&dev->mt76, msta, mlink);
 
 		if (mlink != &msta->deflink)
 			kfree_rcu(mlink, rcu_head);
@@ -1544,7 +1546,6 @@ static void mt7925_mac_link_sta_remove(struct mt76_dev *mdev,
 	struct mt76_wcid *wcid = &mlink->wcid;
 	struct ieee80211_bss_conf *link_conf;
 	u8 link_id = link_sta->link_id;
-	u16 idx = wcid->idx;
 
 	mt7925_roc_abort_sync(dev);
 
@@ -1575,13 +1576,10 @@ static void mt7925_mac_link_sta_remove(struct mt76_dev *mdev,
 		list_del_init(&mlink->wcid.poll_list);
 	spin_unlock_bh(&mdev->sta_poll_lock);
 
-	rcu_assign_pointer(dev->mt76.wcid[idx], NULL);
-	mt76_wcid_cleanup(mdev, wcid);
 	/* __mt76_sta_remove() frees the index of the embedded wcid */
 	if (mlink == &msta->deflink)
 		msta->deflink_idx_kept = true;
-	else
-		mt76_wcid_mask_clear(mdev->wcid_mask, idx);
+	mt7925_mac_link_sta_free_wcid(mdev, msta, mlink);
 
 	if (vif->type == NL80211_IFTYPE_NAN || vif->type == NL80211_IFTYPE_NAN_DATA)
 		mt7925_nan_peer_wcids_free(mdev, vif, link_sta->sta);
-- 
2.45.2


