Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0696E606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aM/2yzsd;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=WIYDVNCL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pqSlj9Nb2g6MafgW7yllmVmg5yCgCT7/eschJWKoLBk=; b=aM/2yzsdb+bzAskrx08edRD/xh
	k9aY3Yj0ilcZSStdgSBui629raeryr83pSzYQEe3tdSBOq7X1fqApuXUl4RxqXyYzNXDz/Xcokwo5
	BZLIdbkvVL56ioFuUZR+5FCPTb3R9tLVms2WLvLx4O9nfF/6FujjscAgiWH6JZThHpxDr7tt9EoDn
	2hagxpbNChl8ika6FVLES9p/AA5km7tJvOorLl/ekJZjFfrobYzWymJdQ0OY8uylBmWcRGb+Tsvmu
	rNU4mcrHd5myLHq+Pom1Oe/BWv60ozcxgAGGhL+FdEZxj4Hb5O8s9C4ITVNYdqrDPt/5JKIibM0pC
	ffzeBb6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTze-0000000Aw4j-30j9;
	Tue, 15 Dec 2026 14:59:06 +0000
Received: from [216.200.240.185] (helo=mailgw02.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyE-0000000AuhQ-3cA0;
	Tue, 15 Dec 2026 14:57:46 +0000
X-UUID: d85abf3ef89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=pqSlj9Nb2g6MafgW7yllmVmg5yCgCT7/eschJWKoLBk=;
	b=WIYDVNCLCq8HG44HHhaCqU0Kpe03pnmbAFtTnJ/amOgfUcQjV3nRDm9X4uHmuL4V7fna6DDGQJBDThzIGlO7KTqolJ78j36RQ8iaBvUU4ojmoWWDBV0nHgMXZltiQD5+D1jFQpT+oKCh+4aC8wP/dXWdPlJjNu0hxCy37Bmj2XQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:72b3f55a-7475-4d55-83cb-0c277e5d8ef9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:a9a3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d85abf3ef89711f1a170bf5142e12a73-20261215
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1850975074; Tue, 15 Dec 2026 07:57:27 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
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
Subject: [PATCH v2 20/22] wifi: mt76: mt7925: bring up all MLO links on authorization
Date: Tue, 15 Dec 2026 22:57:09 +0800
Message-ID: <20261215145712.635341-21-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065739_333902_D970DB67 
X-CRM114-Status: GOOD (  29.92  )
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

Bring up the MLO links at authorization instead of association: one MLO
ROC for the whole link set, then BSS_INFO and STA_REC for every link, and
re-install the pairwise keys of the AP and the group keys of the primary
link. The primary link is re-added with a new wcid so that it binds to
the granted band. The firmware reports the link state, so the links are
no longer activated with ieee80211_set_active_links_async() in
mt7925_mac_set_links().

Every link gets its BSS_INFO inactive before its STA_REC and activated by
the re-send afterwards, the primary included, so the chanctx ops no
longer resend the primary MLD BSS_INFO.

The links now stay, active or not, until the station is removed:
mt7925_change_sta_links() becomes a no-op and mt7925_change_vif_links()
only sets up links that do not exist yet. As a result:

- The key helper of commit c3ce743bf8ab ("wifi: mt76: mt7925: install
  pairwise keys on station links added later") is no longer used, so
  drop it. The links get the pairwise keys from the re-install above and
  their group keys once mac80211 activates them.

- The default link move of commit 03f88ac6ea48 ("wifi: mt76: mt7925:
  move the default link to a remaining link") is no longer reached, as
  mt7925_change_sta_links() no longer removes the default link. Drop it
  and the seclink_id it used, the rest of that commit still applies.

- Commit 870e1e1b10c6 ("wifi: mt76: mt7925: keep the default link in
  the active links") refused an active link set without the default
  link, as mt7925_change_sta_links() removed the default link once an
  advertised TID-to-link mapping or an ML reconfiguration of the AP MLD
  deactivated it, which left no link to send data on. As
  mt7925_change_sta_links() no longer removes the default link, drop
  .can_activate_links(), so that mac80211 follows the firmware when it
  reports the primary link inactive. The TXD of a data frame still
  carries the wcid of the primary link, which the firmware maps to the
  MLD and sends on the currently active links.

- Commit 361e79eeecd2 ("wifi: mt76: mt7925: keep the MLD record until
  the last link is removed") sent STA_REC_MLD_OFF only with the last
  link, for mt7925_change_sta_links() removing a single link of a
  station that keeps its other links. With this gating, the teardown
  removes the BSS of the first link before STA_REC_MLD_OFF, and the
  firmware then skips the EMLSR teardown on STA_REC_MLD_OFF, so every
  following connection fails. As mt7925_change_sta_links() no longer
  removes links, send STA_REC_MLD_OFF with the STA_REC removal of every
  link again.

When an advertised TID-to-link mapping or an ML reconfiguration of the
AP MLD changes the links, mt7925_change_vif_links() and
mt7925_change_sta_links() neither remove a link nor switch the active
links. Instead, the firmware is to be told with BSS_CHANGED_MLD_TTLM and
BSS_CHANGED_MLD_VALID_LINKS and then report the link state to move off
a removed link. This is not implemented yet; until then, a link removed
by the AP stays set up until the station is removed, which also tears
down its firmware state.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 676 ++++++++++++------
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  18 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h   |   2 +-
 3 files changed, 451 insertions(+), 245 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 39e5b656117d..4dd960b166df 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -510,6 +510,8 @@ mt7925_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	mvif->mlo_pm_state = MT792x_MLO_LINK_DISASSOC;
 	mvif->fw_active_links = U16_MAX;
 	mvif->fw_unusable_links = 0;
+	/* drv_priv is kept over a hardware restart */
+	mvif->valid_links = 0;
 
 	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink,
 				      true, 0);
@@ -1264,8 +1266,7 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 						  link_conf, link_sta,
 						  mconf->mt76.bmc_wcid ?: mlink_bc->wcid.idx,
 						  mlink->wcid.idx,
-						  ieee80211_vif_is_mld(vif) &&
-						  link_id != msta->deflink_id);
+						  false);
 		if (ret)
 			goto out_pm;
 	}
@@ -1324,41 +1325,13 @@ mt7925_mac_sta_unwind_links_host(struct mt792x_dev *dev,
 	}
 }
 
-/* A secondary link joins the MLD: raise the primary and the new link to
- * STATE_ASSOC, primary first.
- */
-static int
-mt7925_mac_sec_link_sta_assoc(struct mt792x_dev *dev,
-			      struct ieee80211_vif *vif,
-			      struct ieee80211_sta *sta,
-			      struct ieee80211_link_sta *link_sta,
-			      struct mt792x_link_sta *mlink)
-{
-	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
-	struct ieee80211_link_sta *pri_link_sta;
-	struct mt792x_link_sta *pri_mlink;
-	int ret;
-
-	pri_link_sta = mt792x_sta_to_link_sta(vif, sta, msta->deflink_id);
-	pri_mlink = mt792x_sta_to_link(msta, msta->deflink_id);
-	if (WARN_ON_ONCE(!pri_link_sta || !pri_mlink))
-		return -EINVAL;
-
-	ret = mt7925_mcu_sta_update(dev, pri_link_sta, vif, pri_mlink, true,
-				    MT76_STA_INFO_STATE_ASSOC);
-	if (ret)
-		return ret;
-
-	return mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
-				     MT76_STA_INFO_STATE_ASSOC);
-}
-
 static int
 mt7925_mac_sta_add_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 			 struct ieee80211_sta *sta, unsigned long new_links)
 {
 	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
 	unsigned long added_links = 0;
+	bool upgraded = false;
 	unsigned int link_id;
 	int err = 0;
 
@@ -1369,10 +1342,35 @@ mt7925_mac_sta_add_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 		struct ieee80211_link_sta *link_sta;
 		struct mt792x_link_sta *mlink;
 		bool is_deflink = false;
+		bool upgrade = false;
 
 		if (msta->deflink_id == IEEE80211_LINK_UNSPECIFIED) {
 			mlink = &msta->deflink;
 			is_deflink = true;
+		} else if (link_id == msta->deflink_id &&
+			   rcu_access_pointer(msta->link[link_id]) ==
+			   &msta->deflink) {
+			/* Single link to MLD upgrade: re-add the primary with
+			 * a new wcid so it binds to the granted band. This runs
+			 * from the AUTHORIZE transition before mac80211 sets
+			 * WLAN_STA_AUTHORIZED. Unpublish the link and wait for
+			 * the TX path before its wcid is set up again.
+			 */
+			link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
+			if (mt7925_mcu_sta_update(dev, link_sta, vif,
+						  &msta->deflink, false,
+						  MT76_STA_INFO_STATE_NONE))
+				dev_dbg(dev->mt76.dev,
+					"failed to tear down the old STA_REC\n");
+			rcu_assign_pointer(msta->link[link_id], NULL);
+			synchronize_rcu();
+			mt76_connac_free_pending_tx_skbs(&dev->pm,
+							 &msta->deflink.wcid);
+			mt7925_mac_link_sta_free_wcid(&dev->mt76, msta,
+						      &msta->deflink);
+			mlink = &msta->deflink;
+			is_deflink = true;
+			upgrade = true;
 		} else {
 			mlink = kzalloc_obj(*mlink);
 			if (!mlink) {
@@ -1388,11 +1386,30 @@ mt7925_mac_sta_add_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 		err = mt7925_mac_link_sta_alloc(&dev->mt76, vif, link_sta,
 						mlink);
 		if (err) {
-			if (!is_deflink)
+			if (!is_deflink) {
 				kfree(mlink);
+			} else if (upgrade) {
+				/* the upgrade path above already freed the
+				 * deflink wcid; drop the link, and hold its old
+				 * index again for __mt76_sta_remove()
+				 */
+				msta->valid_links &= ~BIT(link_id);
+				msta->deflink_id = IEEE80211_LINK_UNSPECIFIED;
+				mt76_wcid_mask_set(dev->mt76.wcid_mask,
+						   msta->deflink.wcid.idx);
+				msta->deflink_idx_kept = true;
+			}
 			break;
 		}
 
+		/* The station stays after the upgrade, so __mt76_sta_remove()
+		 * frees the new deflink index.
+		 */
+		if (upgrade) {
+			msta->deflink_idx_kept = true;
+			upgraded = true;
+		}
+
 		rcu_assign_pointer(msta->link[link_id], mlink);
 		msta->valid_links |= BIT(link_id);
 		if (is_deflink) {
@@ -1427,11 +1444,11 @@ mt7925_mac_sta_add_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 		link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
 		err = mt7925_mac_link_sta_add(&dev->mt76, vif, link_sta,
 					      mlink);
-		if (!err)
-			err = mt7925_mac_sec_link_sta_assoc(dev, vif, sta,
-							    link_sta, mlink);
 	}
 
+	/* an upgraded primary stays for the regular station removal */
+	if (err && upgraded)
+		added_links &= ~BIT(msta->deflink_id);
 	if (err && added_links)
 		mt7925_mac_sta_unwind_links_host(dev, sta, added_links);
 
@@ -1455,7 +1472,6 @@ int mt7925_mac_sta_add(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 
 	if (ieee80211_vif_is_mld(vif)) {
 		msta->deflink_id = IEEE80211_LINK_UNSPECIFIED;
-		msta->seclink_id = IEEE80211_LINK_UNSPECIFIED;
 
 		err = mt7925_mac_sta_add_links(dev, vif, sta, sta->valid_links);
 	} else {
@@ -1474,37 +1490,42 @@ int mt7925_mac_sta_add(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 }
 EXPORT_SYMBOL_GPL(mt7925_mac_sta_add);
 
+struct mt7925_set_links_key_iter {
+	struct ieee80211_sta *sta;
+	unsigned long links;
+};
+
+/* Install the existing keys on the given links. */
 static void
-mt7925_mac_set_links(struct mt76_dev *mdev, struct ieee80211_vif *vif)
+mt7925_set_links_key_iter(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
+			  struct ieee80211_sta *sta,
+			  struct ieee80211_key_conf *key, void *data)
 {
-	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
-	struct ieee80211_bss_conf *link_conf =
-		mt792x_vif_to_bss_conf(vif, mvif->deflink_id);
-	struct cfg80211_chan_def *chandef = &link_conf->chanreq.oper;
-	enum nl80211_band band = chandef->chan->band, secondary_band;
-
-	u16 sel_links = mt76_select_links(vif, 2);
-	u8 secondary_link_id = __ffs(~BIT(mvif->deflink_id) & sel_links);
+	struct mt792x_sta *msta = sta ? (struct mt792x_sta *)sta->drv_priv :
+				 &mvif->sta;
+	struct mt7925_set_links_key_iter *it = data;
+	unsigned long links = key->link_id != -1 ? BIT(key->link_id) : it->links;
+	unsigned int link_id;
 
-	if (!ieee80211_vif_is_mld(vif) || hweight16(sel_links) < 2)
+	/* only the keys of the AP and the group keys */
+	if (sta && sta != it->sta)
 		return;
 
-	link_conf = mt792x_vif_to_bss_conf(vif, secondary_link_id);
-	secondary_band = link_conf->chanreq.oper.chan->band;
+	/* one BIP slot, which is the IGTK, see mt7925_set_key() */
+	if (key->keyidx > 5 && vif->type != NL80211_IFTYPE_NAN)
+		return;
 
-	if (band == NL80211_BAND_2GHZ ||
-	    (band == NL80211_BAND_5GHZ && secondary_band == NL80211_BAND_6GHZ)) {
-		mt7925_abort_roc(mvif->phy, &mvif->bss_conf);
+	links &= it->links;
 
-		mt792x_mutex_acquire(dev);
+	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct mt792x_link_sta *mlink = mt792x_sta_to_link(msta, link_id);
 
-		mt7925_set_mlo_roc(mvif->phy, &mvif->bss_conf, sel_links);
+		if (!mlink)
+			continue;
 
-		mt792x_mutex_release(dev);
+		mt7925_set_link_key(hw, SET_KEY, vif, sta, key, link_id, mlink);
 	}
-
-	ieee80211_set_active_links_async(vif, sel_links);
 }
 
 static void mt7925_mac_link_sta_assoc(struct mt76_dev *mdev,
@@ -1547,51 +1568,98 @@ static void mt7925_mac_link_sta_assoc(struct mt76_dev *mdev,
 	mt792x_mutex_release(dev);
 }
 
-int mt7925_mac_sta_event(struct mt76_dev *mdev, struct ieee80211_vif *vif,
-			 struct ieee80211_sta *sta, enum mt76_sta_event ev)
+/* Re-send each link's BSS_INFO after its STATE_NONE STA_REC, then raise
+ * every link to STATE_ASSOC, primary first.
+ */
+static int mt7925_mac_multi_links_sta_assoc(struct mt76_dev *mdev,
+					    struct ieee80211_vif *vif,
+					    struct ieee80211_sta *sta,
+					    unsigned long new_links)
 {
 	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
-	struct ieee80211_link_sta *link_sta = &sta->deflink;
-	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
+	unsigned int link_id;
+	int err;
 
-	if (mvif->roc_join_held && !sta->tdls &&
-	    (ev == MT76_STA_EVENT_AUTHORIZE || ev == MT76_STA_EVENT_DISASSOC)) {
-		mvif->roc_join_held = false;
-		mt7925_abort_roc(mvif->phy, &mvif->bss_conf);
-	}
+	if (vif->type != NL80211_IFTYPE_STATION)
+		return 0;
 
-	switch (ev) {
-	case MT76_STA_EVENT_ASSOC:
-		if (ieee80211_vif_is_mld(vif)) {
-			struct mt792x_sta *msta =
-				(struct mt792x_sta *)sta->drv_priv;
+	if (msta->deflink_id != IEEE80211_LINK_UNSPECIFIED &&
+	    (new_links & BIT(msta->deflink_id))) {
+		struct ieee80211_bss_conf *link_conf =
+			mt792x_vif_to_bss_conf(vif, msta->deflink_id);
+		struct ieee80211_link_sta *link_sta =
+			mt792x_sta_to_link_sta(vif, sta, msta->deflink_id);
 
-			link_sta = mt792x_sta_to_link_sta(vif, sta,
-							  msta->deflink_id);
-			if (vif->type == NL80211_IFTYPE_STATION)
-				mt7925_mac_set_links(mdev, vif);
+		if (link_conf && link_sta) {
+			struct mt792x_bss_conf *mconf =
+				mt792x_link_conf_to_mconf(link_conf);
+
+			err = mt7925_mcu_add_bss_info(&dev->phy,
+						      mconf->mt76.ctx,
+						      link_conf, link_sta,
+						      true);
+			if (err)
+				return err;
 		}
+	}
 
-		mt7925_mac_link_sta_assoc(mdev, vif, link_sta);
-		break;
-	case MT76_STA_EVENT_AUTHORIZE:
-		if (vif->type == NL80211_IFTYPE_NAN_DATA) {
-			int ret;
+	for_each_set_bit(link_id, &new_links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct ieee80211_bss_conf *link_conf;
+		struct ieee80211_link_sta *link_sta;
+		struct mt792x_bss_conf *mconf;
 
-			mt792x_mutex_acquire(dev);
-			ret = mt792x_nan_map_sta_rec(mdev, vif, sta);
-			mt792x_mutex_release(dev);
+		if (link_id == msta->deflink_id)
+			continue;
 
-			return ret;
+		link_conf = mt792x_vif_to_bss_conf(vif, link_id);
+		link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
+		if (!link_conf || !link_sta)
+			continue;
+		mconf = mt792x_link_conf_to_mconf(link_conf);
+
+		err = mt7925_mcu_add_bss_info(&dev->phy, mconf->mt76.ctx,
+					      link_conf, link_sta, true);
+		if (err)
+			return err;
+	}
+
+	if (msta->deflink_id != IEEE80211_LINK_UNSPECIFIED &&
+	    (new_links & BIT(msta->deflink_id))) {
+		struct mt792x_link_sta *mlink =
+			mt792x_sta_to_link(msta, msta->deflink_id);
+		struct ieee80211_link_sta *link_sta =
+			mt792x_sta_to_link_sta(vif, sta, msta->deflink_id);
+
+		if (mlink && link_sta) {
+			err = mt7925_mcu_sta_update(dev, link_sta, vif,
+						    mlink, true,
+						    MT76_STA_INFO_STATE_ASSOC);
+			if (err)
+				return err;
 		}
-		break;
-	default:
-		break;
+	}
+
+	for_each_set_bit(link_id, &new_links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct ieee80211_link_sta *link_sta;
+		struct mt792x_link_sta *mlink;
+
+		if (link_id == msta->deflink_id)
+			continue;
+
+		mlink = mt792x_sta_to_link(msta, link_id);
+		link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
+		if (!mlink || !link_sta)
+			continue;
+
+		err = mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
+					    MT76_STA_INFO_STATE_ASSOC);
+		if (err)
+			return err;
 	}
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(mt7925_mac_sta_event);
 
 /* Mark per-peer NAN group key WTBLs as unallocated at station add time.
  * Pairs with mt7925_nan_peer_wcids_free() at station remove time.
@@ -1705,32 +1773,12 @@ static void mt7925_mac_link_sta_remove(struct mt76_dev *mdev,
 	mt76_connac_power_save_sched(&dev->mphy, &dev->pm);
 }
 
-static void
-mt7925_mac_sta_deflink_move(struct ieee80211_sta *sta, unsigned long links)
-{
-	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
-	struct mt792x_link_sta *mlink;
-	unsigned int link_id;
-
-	/* prefer the secondary of the firmware's MLD record, so that the TXDs
-	 * keep naming a link of its pair until a link add sends a new record
-	 */
-	if (links & BIT(msta->seclink_id))
-		link_id = msta->seclink_id;
-	else
-		link_id = __ffs(links);
-
-	mlink = mt792x_sta_to_link(msta, link_id);
-	msta->deflink_id = link_id;
-	mt76_sta_txq_wcid_set(sta, mlink->wcid.idx);
-}
-
 static int
 mt7925_mac_sta_remove_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 			    struct ieee80211_sta *sta, unsigned long old_links)
 {
 	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
-	unsigned long links = msta->valid_links & ~old_links;
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt76_dev *mdev = &dev->mt76;
 	unsigned int link_id;
 
@@ -1780,16 +1828,11 @@ mt7925_mac_sta_remove_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 					link_sta, false);
 	}
 
-	if (links && (old_links & BIT(msta->deflink_id)))
-		mt7925_mac_sta_deflink_move(sta, links);
-
 	for_each_set_bit(link_id, &old_links, IEEE80211_MLD_MAX_NUM_LINKS) {
 		struct ieee80211_link_sta *link_sta;
 		struct mt792x_link_sta *mlink;
 
 		link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
-		if (!link_sta)
-			continue;
 
 		mlink = rcu_replace_pointer(msta->link[link_id], NULL,
 					    lockdep_is_held(&mdev->mutex));
@@ -1797,9 +1840,36 @@ mt7925_mac_sta_remove_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 			continue;
 
 		msta->valid_links &= ~BIT(link_id);
-		mlink->sta = NULL;
 
-		mt7925_mac_link_sta_remove(&dev->mt76, vif, link_sta, mlink);
+		if (link_sta) {
+			mt7925_mac_link_sta_remove(&dev->mt76, vif, link_sta,
+						   mlink);
+		} else {
+			struct mt792x_bss_conf *mconf;
+
+			/* The AP removed the link while mac80211 had it
+			 * inactive, so it has no link_sta anymore. Reset the
+			 * band like mt7925_mac_link_sta_remove(), so that the
+			 * DEV deactivation in mt7925_change_vif_links() finds
+			 * the entry of the activation, and send the STA_REC
+			 * removal. __mt76_sta_remove() frees the index of the
+			 * embedded wcid.
+			 */
+			mconf = mt76_dereference(mvif->link_conf[link_id],
+						 mdev);
+			if (mconf) {
+				if (!is_mt7927(mdev))
+					mconf->mt76.band_idx = MT792x_BAND_AUTO;
+				mconf->mt76.wmm_idx = mconf->mt76.idx %
+						      MT76_CONNAC_MAX_WMM_SETS;
+			}
+			mt7925_mcu_sta_update(dev, NULL, vif, mlink, false,
+					      MT76_STA_INFO_STATE_NONE);
+			if (mlink == &msta->deflink)
+				msta->deflink_idx_kept = true;
+			mt7925_mac_link_sta_free_wcid(mdev, msta, mlink);
+		}
+		mlink->sta = NULL;
 
 		if (mlink != &msta->deflink)
 			kfree_rcu(mlink, rcu_head);
@@ -1811,6 +1881,233 @@ mt7925_mac_sta_remove_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 	return 0;
 }
 
+/* Bring up all selected links at once: one MLO ROC for the whole set,
+ * then add every link on its granted band. Keys were installed when only
+ * the primary link existed, so re-install them on all links afterwards.
+ */
+static void
+mt7925_mac_set_links(struct mt76_dev *mdev, struct ieee80211_vif *vif,
+		     struct ieee80211_sta *sta)
+{
+	struct mt792x_bss_conf *mconfs[IEEE80211_MLD_MAX_NUM_LINKS] = {}, *mconf;
+	struct mt792x_link_sta *mlinks[IEEE80211_MLD_MAX_NUM_LINKS] = {}, *mlink;
+	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+	struct mt792x_bss_conf *pri_mconf = &mvif->bss_conf;
+	struct mt7925_set_links_key_iter key_it = { };
+	unsigned long sel_links, add, bss_done = 0;
+	u8 order[IEEE80211_MLD_MAX_NUM_LINKS];
+	struct ieee80211_bss_conf *link_conf;
+	unsigned long valid, used_idx = 0;
+	unsigned int link_id, i;
+	int nadd = 0, err;
+	u8 max_links;
+	u8 link_idx;
+	bool hybrid;
+
+	max_links = MT7925_MLO_MAX_LINKS;
+	if (dev->phy.chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_HYBRID_EN))
+		max_links = MT7925_MLO_MAX_HYBRID_LINKS;
+	sel_links = mt76_select_links(vif, max_links);
+	hybrid = mt7925_mlo_is_3_links_hybrid(&dev->phy, sel_links);
+
+	if (!ieee80211_vif_is_mld(vif) || hweight16(sel_links) < 2)
+		return;
+
+	/* the links are set up once, on the first authorization */
+	if (mvif->valid_links != BIT(mvif->deflink_id))
+		return;
+
+	add = sel_links & ~mvif->valid_links;
+
+	mt792x_mutex_acquire(dev);
+
+	/* allocate and publish the added sub-links' bss_conf / link_sta */
+	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
+		mconf = kzalloc_obj(*mconf);
+		mlink = kzalloc_obj(*mlink);
+		if (!mconf || !mlink) {
+			kfree(mconf);
+			kfree(mlink);
+			err = -ENOMEM;
+			goto free;
+		}
+
+		mconfs[link_id] = mconf;
+		mlinks[link_id] = mlink;
+		mconf->link_id = link_id;
+		mconf->vif = mvif;
+		mlink->wcid.link_id = link_id;
+		mlink->wcid.link_valid = !!vif->valid_links;
+		mlink->wcid.def_wcid = &mvif->sta.deflink.wcid;
+	}
+
+	/* Keep bands the firmware does not allow as the third link off the
+	 * last slot, which the firmware uses for a virtual link.
+	 */
+	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS)
+		order[nadd++] = link_id;
+
+	if (hybrid && nadd >= 2) {
+		link_conf = mt792x_vif_to_bss_conf(vif, order[nadd - 1]);
+		if (link_conf && link_conf->chanreq.oper.chan) {
+			enum nl80211_band b = link_conf->chanreq.oper.chan->band;
+			u8 lim = dev->phy.mlo_third_link_band_limit;
+			bool limited;
+
+			limited = (b == NL80211_BAND_5GHZ &&
+				   (lim & MT792x_THIRD_LINK_LIMIT_5G)) ||
+				  (b == NL80211_BAND_2GHZ &&
+				   (lim & MT792x_THIRD_LINK_LIMIT_2G));
+			if (limited)
+				swap(order[nadd - 1], order[nadd - 2]);
+		}
+	}
+
+	/* firmware link indexes taken by the links set up earlier */
+	valid = mvif->valid_links;
+	for_each_set_bit(link_id, &valid, IEEE80211_MLD_MAX_NUM_LINKS) {
+		mconf = mt76_dereference(mvif->link_conf[link_id], &dev->mt76);
+		if (mconf)
+			used_idx |= BIT(mconf->mt76.link_idx);
+	}
+
+	for (i = 0; i < nadd; i++) {
+		link_id = order[i];
+		mconf = mconfs[link_id];
+		mlink = mlinks[link_id];
+		link_conf = mt792x_vif_to_bss_conf(vif, link_id);
+
+		rcu_assign_pointer(mvif->link_conf[link_id], mconf);
+		rcu_assign_pointer(mvif->sta.link[link_id], mlink);
+
+		link_idx = ffz(used_idx);
+		used_idx |= BIT(link_idx);
+
+		err = mt7925_mac_link_bss_add(dev, link_conf, mlink, !hybrid,
+					      link_idx);
+		if (err < 0)
+			goto free_bss;
+
+		bss_done |= BIT(link_id);
+	}
+
+	/* roc_iter looks up links via valid_links, publish before the ROC */
+	mvif->valid_links |= add;
+
+	/* one channel request covering all links */
+	err = mt7925_set_mlo_roc(&dev->phy, pri_mconf, sel_links);
+	if (err < 0)
+		goto free_bss;
+
+	err = mt7925_mac_sta_add_links(dev, vif, sta, sel_links);
+	if (err < 0)
+		goto free_roc;
+
+	/* Re-send BSS_INFO after the STA_REC so firmware binds own_mld_id on
+	 * every link, then raise every link to STATE_ASSOC.
+	 */
+	err = mt7925_mac_multi_links_sta_assoc(mdev, vif, sta, sel_links);
+	if (err < 0)
+		goto free_roc;
+
+	/* Keys were installed when only the primary link existed; install
+	 * them on all links.
+	 */
+	key_it.sta = sta;
+	key_it.links = sel_links;
+	ieee80211_iter_keys(mdev->hw, vif, mt7925_set_links_key_iter, &key_it);
+
+	mt792x_mutex_release(dev);
+
+	return;
+
+free_roc:
+	if (test_and_clear_bit(MT76_STATE_ROC, &dev->phy.mt76->state)) {
+		timer_delete_sync(&dev->phy.roc_timer);
+		cancel_work(&dev->phy.roc_work);
+		mt7925_mcu_abort_roc(&dev->phy, pri_mconf->mt76.idx,
+				     dev->phy.roc_token_id);
+	}
+	/* roll back the added sta links that mt7925_mac_sta_add_links()
+	 * published. The primary link's STA_REC was reset to STATE_NONE during
+	 * the upgrade and cannot be restored here, so drop the connection
+	 * instead of leaving it half torn down.
+	 */
+	mt7925_mac_sta_remove_links(dev, vif, sta, add);
+	ieee80211_connection_loss(vif);
+free_bss:
+	for_each_set_bit(link_id, &bss_done, IEEE80211_MLD_MAX_NUM_LINKS)
+		mt792x_mac_link_bss_remove(dev, mconfs[link_id],
+					   mlinks[link_id]);
+free:
+	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
+		rcu_assign_pointer(mvif->link_conf[link_id], NULL);
+		rcu_assign_pointer(mvif->sta.link[link_id], NULL);
+	}
+
+	/* wait for the readers before freeing the links */
+	synchronize_rcu();
+
+	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
+		kfree(mconfs[link_id]);
+		kfree(mlinks[link_id]);
+	}
+
+	mvif->valid_links &= ~add;
+
+	mt792x_mutex_release(dev);
+
+	dev_err(dev->mt76.dev, "failed to set up the MLO links: %d\n", err);
+}
+
+int mt7925_mac_sta_event(struct mt76_dev *mdev, struct ieee80211_vif *vif,
+			 struct ieee80211_sta *sta, enum mt76_sta_event ev)
+{
+	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+	struct ieee80211_link_sta *link_sta = &sta->deflink;
+
+	if (mvif->roc_join_held && !sta->tdls &&
+	    (ev == MT76_STA_EVENT_AUTHORIZE || ev == MT76_STA_EVENT_DISASSOC)) {
+		mvif->roc_join_held = false;
+		mt7925_abort_roc(mvif->phy, &mvif->bss_conf);
+	}
+
+	switch (ev) {
+	case MT76_STA_EVENT_ASSOC:
+		if (ieee80211_vif_is_mld(vif)) {
+			struct mt792x_sta *msta =
+				(struct mt792x_sta *)sta->drv_priv;
+
+			link_sta = mt792x_sta_to_link_sta(vif, sta,
+							  msta->deflink_id);
+		}
+		mt7925_mac_link_sta_assoc(mdev, vif, link_sta);
+		break;
+	case MT76_STA_EVENT_AUTHORIZE:
+		if (vif->type == NL80211_IFTYPE_NAN_DATA) {
+			int ret;
+
+			mt792x_mutex_acquire(dev);
+			ret = mt792x_nan_map_sta_rec(mdev, vif, sta);
+			mt792x_mutex_release(dev);
+
+			return ret;
+		}
+
+		if (ieee80211_vif_is_mld(vif) &&
+		    vif->type == NL80211_IFTYPE_STATION && !sta->tdls)
+			mt7925_mac_set_links(mdev, vif, sta);
+		break;
+	default:
+		break;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(mt7925_mac_sta_event);
+
 void mt7925_mac_sta_remove(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 			   struct ieee80211_sta *sta)
 {
@@ -2620,8 +2917,8 @@ static void mt7925_mgd_complete_tx(struct ieee80211_hw *hw,
 
 	/* Keep the join ROC until the station is authorized, so that it
 	 * covers the 4-way handshake. mt7925_mac_sta_event() releases it.
-	 * On MLD, the active ROC is the MLO ROC, which must be released
-	 * before the link activation work sets its own.
+	 * On MLD it is released here, mt7925_mac_set_links() requests the
+	 * MLO ROC at authorization.
 	 */
 	if (vif->type == NL80211_IFTYPE_STATION && !ieee80211_vif_is_mld(vif) &&
 	    info->success &&
@@ -2673,6 +2970,8 @@ static void mt7925_vif_cfg_changed(struct ieee80211_hw *hw,
 	if (changed & BSS_CHANGED_ARP_FILTER) {
 		for_each_set_bit(i, &valid, IEEE80211_MLD_MAX_NUM_LINKS) {
 			bss_conf = mt792x_vif_to_bss_conf(vif, i);
+			if (!bss_conf)
+				continue;
 			mt7925_mcu_update_arp_filter(&dev->mt76, bss_conf);
 		}
 	}
@@ -2688,6 +2987,8 @@ static void mt7925_vif_cfg_changed(struct ieee80211_hw *hw,
 			} else if (mvif->mlo_pm_state == MT792x_MLO_CHANGED_PS) {
 				for_each_set_bit(i, &valid, IEEE80211_MLD_MAX_NUM_LINKS) {
 					bss_conf = mt792x_vif_to_bss_conf(vif, i);
+					if (!bss_conf)
+						continue;
 					mt7925_mcu_uni_bss_ps(dev, bss_conf);
 				}
 			}
@@ -2788,12 +3089,11 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	struct mt792x_bss_conf *mconfs[IEEE80211_MLD_MAX_NUM_LINKS] = {}, *mconf;
 	struct mt792x_link_sta *mlinks[IEEE80211_MLD_MAX_NUM_LINKS] = {}, *mlink;
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
-	unsigned long add = new_links & ~old_links;
-	unsigned long rem = old_links & ~new_links;
+	unsigned long rem = new_links ? 0 : mvif->valid_links;
+	unsigned long add = new_links & ~mvif->valid_links;
+	unsigned long keep = mvif->valid_links & ~rem;
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
-	struct mt792x_phy *phy = mt792x_hw_phy(hw);
 	unsigned long added = 0, used_idx = 0;
-	unsigned long keep = old_links & ~rem;
 	struct ieee80211_bss_conf *link_conf;
 	unsigned int link_id;
 	bool share_omac;
@@ -2803,6 +3103,15 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	if (old_links == new_links)
 		return 0;
 
+	/* Only links that are not set up yet are added. The links stay,
+	 * active or not, until the teardown, which removes all of them as
+	 * mac80211 only passes the active ones.
+	 *
+	 * TODO: ML reconfiguration
+	 */
+	if (!add && new_links)
+		return 0;
+
 	mt792x_mutex_acquire(dev);
 
 	for_each_set_bit(link_id, &rem, IEEE80211_MLD_MAX_NUM_LINKS) {
@@ -2812,7 +3121,11 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		if (!mconf || !mlink)
 			continue;
 
-		mt7925_vif_link_remove(dev, mvif, link_id, old[link_id], mconf,
+		/* A link removed earlier by ML reconfiguration was kept set
+		 * up and has no conf in old[] anymore; use the vif conf.
+		 */
+		mt7925_vif_link_remove(dev, mvif, link_id,
+				       old[link_id] ?: &vif->bss_conf, mconf,
 				       mlink, mconf != &mvif->bss_conf);
 	}
 
@@ -2852,7 +3165,7 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			used_idx |= BIT(mconf->mt76.link_idx);
 	}
 
-	share_omac = !mt7925_mlo_is_3_links_hybrid(phy, new_links);
+	share_omac = !mt7925_mlo_is_3_links_hybrid(&dev->phy, keep | add);
 	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
 		mconf = mconfs[link_id];
 		mlink = mlinks[link_id];
@@ -2870,17 +3183,9 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			goto free;
 
 		added |= BIT(link_id);
-
-		if (mconf != &mvif->bss_conf &&
-		    vif->type == NL80211_IFTYPE_STATION) {
-			err = mt7925_set_mlo_roc(phy, &mvif->bss_conf,
-						 vif->active_links);
-			if (err < 0)
-				goto free;
-		}
 	}
 
-	mvif->valid_links = new_links;
+	mvif->valid_links = keep | add;
 
 	/* The normal MLO to legacy switch is handled on the sta_remove path,
 	 * which deactivates the DEV and restores the legacy WMM index; the
@@ -2919,91 +3224,18 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	return err;
 }
 
-struct mt7925_key_iter_data {
-	struct ieee80211_sta *sta;
-	struct mt792x_link_sta *mlink;
-	unsigned int link_id;
-	int err;
-};
-
-static void
-mt7925_sta_key_iter(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
-		    struct ieee80211_sta *sta, struct ieee80211_key_conf *key,
-		    void *data)
-{
-	struct mt7925_key_iter_data *it = data;
-
-	if (it->err || sta != it->sta || key->link_id >= 0)
-		return;
-
-	it->err = mt7925_set_link_key(hw, SET_KEY, vif, sta, key, it->link_id,
-				      it->mlink);
-}
-
-static void
-mt7925_mac_sta_links_set_keys(struct ieee80211_hw *hw,
-			      struct ieee80211_vif *vif,
-			      struct ieee80211_sta *sta, unsigned long links)
-{
-	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
-	struct mt7925_key_iter_data it = {
-		.sta = sta,
-	};
-	unsigned int link_id;
-
-	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
-		it.link_id = link_id;
-		it.mlink = mt792x_sta_to_link(msta, link_id);
-		ieee80211_iter_keys(hw, vif, mt7925_sta_key_iter, &it);
-		if (it.err) {
-			dev_err(mt792x_hw_dev(hw)->mt76.dev,
-				"failed to set station keys on link %u: %d\n",
-				link_id, it.err);
-			return;
-		}
-	}
-}
-
 static int
 mt7925_change_sta_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			struct ieee80211_sta *sta, u16 old_links, u16 new_links)
 {
-	unsigned long add = new_links & ~old_links;
-	unsigned long rem = old_links & ~new_links;
-	struct mt792x_dev *dev = mt792x_hw_dev(hw);
-	int err = 0;
-
-	if (old_links == new_links)
-		return 0;
-
-	mt792x_mutex_acquire(dev);
-
-	err = mt7925_mac_sta_remove_links(dev, vif, sta, rem);
-	if (err < 0)
-		goto out;
-
-	err = mt7925_mac_sta_add_links(dev, vif, sta, add);
-	if (err < 0)
-		goto out;
-
-	mt7925_mac_sta_links_set_keys(hw, vif, sta, add);
-
-out:
-	mt792x_mutex_release(dev);
-
-	return err;
-}
-
-static bool
-mt7925_can_activate_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
-			  u16 active_links)
-{
-	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
-
-	if (!ieee80211_vif_is_mld(vif) || !vif->cfg.assoc)
-		return true;
-
-	return active_links & BIT(mvif->deflink_id);
+	/* No-op: links are set up in one shot by mt7925_mac_set_links() at
+	 * AUTHORIZE and torn down by mt7925_mac_sta_remove() on the sta_state
+	 * path. Links are not added or removed dynamically here. mac80211
+	 * requires the hook to be present.
+	 *
+	 * TODO: ML reconfiguration
+	 */
+	return 0;
 }
 
 static int mt7925_assign_vif_chanctx(struct ieee80211_hw *hw,
@@ -3013,19 +3245,12 @@ static int mt7925_assign_vif_chanctx(struct ieee80211_hw *hw,
 {
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
-	struct ieee80211_bss_conf *pri_link_conf;
 	struct mt792x_bss_conf *mconf;
 
 	mt792x_mutex_acquire(dev);
 
 	if (ieee80211_vif_is_mld(vif)) {
 		mconf = mt792x_vif_to_link(mvif, link_conf->link_id);
-		pri_link_conf = mt792x_vif_to_bss_conf(vif, mvif->deflink_id);
-
-		if (vif->type == NL80211_IFTYPE_STATION &&
-		    mconf == &mvif->bss_conf)
-			mt7925_mcu_add_bss_info(&dev->phy, NULL, pri_link_conf,
-						NULL, true);
 	} else {
 		mconf = &mvif->bss_conf;
 
@@ -3063,16 +3288,10 @@ static void mt7925_unassign_vif_chanctx(struct ieee80211_hw *hw,
 
 	mt792x_mutex_acquire(dev);
 
-	if (ieee80211_vif_is_mld(vif)) {
+	if (ieee80211_vif_is_mld(vif))
 		mconf = mt792x_vif_to_link(mvif, link_conf->link_id);
-
-		if (vif->type == NL80211_IFTYPE_STATION &&
-		    mconf == &mvif->bss_conf)
-			mt7925_mcu_add_bss_info(&dev->phy, NULL, link_conf,
-						NULL, false);
-	} else {
+	else
 		mconf = &mvif->bss_conf;
-	}
 
 	mconf->mt76.ctx = NULL;
 	mt792x_mutex_release(dev);
@@ -3423,7 +3642,6 @@ const struct ieee80211_ops mt7925_ops = {
 	.mgd_complete_tx = mt7925_mgd_complete_tx,
 	.vif_cfg_changed = mt7925_vif_cfg_changed,
 	.link_info_changed = mt7925_link_info_changed,
-	.can_activate_links = mt7925_can_activate_links,
 	.change_vif_links = mt7925_change_vif_links,
 	.change_sta_links = mt7925_change_sta_links,
 	.rfkill_poll = mt7925_rfkill_poll,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 855328da6c45..9e5106f17f1b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -2764,8 +2764,6 @@ mt7925_mcu_sta_mld_tlv(struct sk_buff *skb,
 	mld->link[cnt].wlan_id = cpu_to_le16(pri_mlink->wcid.idx);
 	mld->link[cnt++].bss_idx = mconf->mt76.idx;
 
-	/* mt7925_mac_sta_deflink_move() prefers the secondary link */
-	msta->seclink_id = IEEE80211_LINK_UNSPECIFIED;
 	for_each_set_bit(link_id, &valid, IEEE80211_MLD_MAX_NUM_LINKS) {
 		struct mt792x_link_sta *mlink_i;
 
@@ -2783,10 +2781,8 @@ mt7925_mcu_sta_mld_tlv(struct sk_buff *skb,
 		if (!mconf)
 			continue;
 
-		if (cnt == 1) {
+		if (cnt == 1)
 			mld->secondary_id = cpu_to_le16(mlink_i->wcid.idx);
-			msta->seclink_id = link_id;
-		}
 
 		mld->link[cnt].wlan_id = cpu_to_le16(mlink_i->wcid.idx);
 		mld->link[cnt++].bss_idx = mconf->mt76.idx;
@@ -2861,17 +2857,9 @@ mt7925_mcu_sta_cmd(struct mt76_phy *phy,
 	}
 
 	if (!info->enable) {
-		struct mt792x_sta *msta;
-
-		msta = (struct mt792x_sta *)info->link_sta->sta->drv_priv;
 		mt7925_mcu_sta_remove_tlv(skb);
-
-		/* One MLD record serves all links of the station, and the
-		 * caller drops the removed link from valid_links first.
-		 */
-		if (!msta->valid_links)
-			mt76_connac_mcu_add_tlv(skb, STA_REC_MLD_OFF,
-						sizeof(struct tlv));
+		mt76_connac_mcu_add_tlv(skb, STA_REC_MLD_OFF,
+					sizeof(struct tlv));
 	} else {
 		if (!info->link_sta)
 			mlink = &mvif->sta.deflink;
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 0fbcd407645e..08735671cb09 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -185,7 +185,6 @@ struct mt792x_sta {
 
 	u16 valid_links;
 	u8 deflink_id;
-	u8 seclink_id;
 	bool deflink_idx_kept;
 	bool decap_offload; /* remembered, applied to links added later */
 
@@ -295,6 +294,7 @@ struct mt792x_vif {
 	bool roc_join_held; /* join ROC kept until the STA is authorized */
 	u8 roc_token; /* token of the last ROC this vif requested */
 	bool gtk_rekey_offload;
+	/* Links set up in the driver and firmware, active or not */
 	u16 valid_links;
 	/* Links the firmware reports active, U16_MAX before the first report */
 	u16 fw_active_links;
-- 
2.45.2


