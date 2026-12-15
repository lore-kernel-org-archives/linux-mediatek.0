Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FD4606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oPee+Bfq;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=b4UDzksV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Zleb37q6Sys/7ZiQvSBPfpUglnNKfuKjZREYgnyeyU=; b=oPee+BfqpRjKJTlQ6nWRoFQ/C4
	JvM3GJ0lA4Xr0uJhC6vZOeD9PB5XPVhlXuVovAVMSKI9EC03xFYLA4Mznex5dQ1ln4/PTml1L2Yfi
	qPJu54YJnXqp9UUHJG8dLvMC6YkJ7zaBArlpWqQHvR2JGOVqiYggsCkUfJwoixbACf1QWuTyCJ0KL
	Kp7OmPmXugcOzi/4Easr8+N7H5cxX0OfFVyQROdAUd5VMupnnMCTQjJW8MppBuhGTVqE80yg9d215
	qHJjyy7MgHyqA+9N+GCnRw5nW9sHoKtG4UXxfOyqi4SDivwvzPGIkPjbeVA32Uqt7+0b0N1intEiP
	2FqwieVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTzY-0000000Avxk-0OoO;
	Tue, 15 Dec 2026 14:59:00 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyH-0000000AugH-2Sn6;
	Tue, 15 Dec 2026 14:57:46 +0000
X-UUID: d608b218f89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=9Zleb37q6Sys/7ZiQvSBPfpUglnNKfuKjZREYgnyeyU=;
	b=b4UDzksVx5ZRQIyQccLl17xE5ohPTKA61I5nOsKkSjYBSoE6WBP77zSNAbUsqkkkXPciVTkJOqNA7kuK+n+qFcK+q3h8d3yK/FgLamIbli9IO0w/aBHckNZK9jV6SpkoGZ9jSZKiIV0FUNvrgrnvbM4/Mvu/Vm8MFq+mIZVDNLQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:bf724499-41be-4872-97dc-116013d6afcb,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9b9dd665-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d608b218f89711f1a170bf5142e12a73-20261215
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 76962676; Tue, 15 Dec 2026 07:57:23 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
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
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 10/22] wifi: mt76: mt7925: gate EMLSR by AP vendor OUI allowlist
Date: Tue, 15 Dec 2026 22:56:59 +0800
Message-ID: <20261215145712.635341-11-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065741_647979_DAAF4E02 
X-CRM114-Status: GOOD (  13.71  )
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

To avoid unexpected IOT issues, only enable EMLSR for APs that advertise
a vendor IE whose OUI is on an allowlist. The emlsr_ap_gating and
emlsr_oui module parameters disable or extend it.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 81 +++++++++++++++++--
 1 file changed, 76 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 511bd769d5fb..2d8768f48e37 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -21,6 +21,78 @@ static bool mt7925_vif_is_nan(struct ieee80211_vif *vif)
 	       vif->type == NL80211_IFTYPE_NAN_DATA;
 }
 
+/* Only APs advertising a vendor IE with one of these OUIs may use EMLSR. */
+static bool mt7925_emlsr_ap_gating = true;
+module_param_named(emlsr_ap_gating, mt7925_emlsr_ap_gating, bool, 0644);
+MODULE_PARM_DESC(emlsr_ap_gating,
+		 "gate EMLSR by the AP OUI allowlist (default on; set 0 to allow all)");
+
+#define MT7925_EMLSR_OUI_EXTRA_MAX	8
+
+static u32 mt7925_emlsr_oui_allowlist_extra[MT7925_EMLSR_OUI_EXTRA_MAX];
+static unsigned int mt7925_emlsr_oui_num;
+module_param_array_named(emlsr_oui, mt7925_emlsr_oui_allowlist_extra, uint,
+			 &mt7925_emlsr_oui_num, 0644);
+MODULE_PARM_DESC(emlsr_oui,
+		 "extra EMLSR-permitted AP OUIs, e.g. 0x000ce7,0x00037f");
+
+static const u32 mt7925_emlsr_oui_allowlist_default[] = {
+	0x000ce7, 0x000a00, 0x0017a5, 0x000c43, 0x00620b, 0x5c6f69,
+	0xbc97e1, 0x001be9, 0x0005b5, 0x8c8474, 0x1423f3, 0x405b7f,
+	0xd404e6, 0xe03e44, 0x6c92cf, 0x043201, 0x70b7e4, 0x1423f2,
+	0x4857d2, 0x9c2183, 0x84160c, 0xe43d1a, 0x000db6, 0x000af7,
+	0xd40129, 0x6c8375, 0xb02628, 0x001018, 0x18c086, 0x38bab0,
+};
+
+static bool mt7925_emlsr_oui_match(const struct cfg80211_bss_ies *ies,
+				   const u32 *oui, unsigned int num)
+{
+	unsigned int i;
+
+	/* oui_type -1 matches any vendor-specific type */
+	for (i = 0; i < num; i++) {
+		if (cfg80211_find_vendor_ie(oui[i], -1, ies->data, ies->len))
+			return true;
+	}
+
+	return false;
+}
+
+/* Return true if EMLSR is permitted for the associated AP. */
+static bool mt7925_emlsr_oui_allowed(struct mt792x_phy *phy,
+				     struct ieee80211_bss_conf *link_conf)
+{
+	struct wiphy *wiphy = phy->mt76->hw->wiphy;
+	const struct cfg80211_bss_ies *ies;
+	struct cfg80211_bss *bss;
+	bool allowed = false;
+
+	if (!mt7925_emlsr_ap_gating)
+		return true;
+
+	/* a NULL chan matches the BSS on any channel */
+	bss = cfg80211_get_bss(wiphy, link_conf->chanreq.oper.chan,
+			       link_conf->bssid, NULL, 0,
+			       IEEE80211_BSS_TYPE_ESS, IEEE80211_PRIVACY_ANY);
+	if (!bss)
+		return false;
+
+	rcu_read_lock();
+	ies = rcu_dereference(bss->beacon_ies);
+	if (!ies)
+		ies = rcu_dereference(bss->ies);
+	if (ies)
+		allowed = mt7925_emlsr_oui_match(ies, mt7925_emlsr_oui_allowlist_default,
+						 ARRAY_SIZE(mt7925_emlsr_oui_allowlist_default)) ||
+			  mt7925_emlsr_oui_match(ies, mt7925_emlsr_oui_allowlist_extra,
+						 mt7925_emlsr_oui_num);
+	rcu_read_unlock();
+
+	cfg80211_put_bss(wiphy, bss);
+
+	return allowed;
+}
+
 int mt7925_mcu_parse_response(struct mt76_dev *mdev, int cmd,
 			      struct sk_buff *skb, int seq)
 {
@@ -3355,12 +3427,11 @@ mt7925_mcu_bss_mld_tlv(struct sk_buff *skb,
 	mld->own_mld_id = mconf->mt76.idx + 32;
 	mld->remap_idx = 0xff;
 
-	if (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_EML_EN)) {
-		mld->eml_enable = !!(link_conf->vif->cfg.eml_cap &
-				     IEEE80211_EML_CAP_EMLSR_SUPP);
-	} else {
+	if ((phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_EML_EN)) &&
+	    (vif->cfg.eml_cap & IEEE80211_EML_CAP_EMLSR_SUPP))
+		mld->eml_enable = mt7925_emlsr_oui_allowed(phy, link_conf);
+	else
 		mld->eml_enable = 0;
-	}
 
 	memcpy(mld->mac_addr, vif->addr, ETH_ALEN);
 }
-- 
2.45.2


