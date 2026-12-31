Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDBB606A683
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 12:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZPn6uaBw;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=HeWX9pvZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sWVfuao9j7x4IRUO5CDKYT+Hu8/BHG/BAMWGJeJJq8s=; b=ZPn6uaBwm7wbpdkm8BqY00x4v2
	P3ojIvlYRexmc7i7lIrMLJMEXcndYQZONgllIO2Z3SLEsMG3RXgl9l0dUpIMdJdJnvlm6/v4RKC3T
	msBw1gXLBAWl6kRRQk/pxTDpcEhfS0MnqdgWBLtF7uVq3hzCf1K8PVJggvLwqLzqWLoK2UwWXkh0D
	5Dz+kH9f6jySdznT0c6qEdnjQ2kuEo/P6YWFYjiiX/LVtR9nHiPLnG6+4dzdkqhIn8xQLPGfzsOLr
	RlvoBGcq8UgO+Smea2+1i7yxwuONss3qwcU6Ljen2tyjt761F3khL6A+FnUyil0phv7cNX9A32OUF
	Rkjn7YHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFXM-000000006OQ-3VGz;
	Thu, 31 Dec 2026 12:45:44 +0000
Received: from layka.disroot.org ([178.21.23.139])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFXJ-000000006Nw-440p;
	Thu, 31 Dec 2026 12:45:43 +0000
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 593F183305;
	Thu, 31 Dec 2026 13:45:39 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8tpCq8kaheUN; Thu, 31 Dec 2026 13:45:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1798721138; bh=Yg5izBl0S/vFRTP7qlJpaSQVkENPbEkraigGrBIlp1w=;
	h=From:To:Cc:Subject:Date;
	b=HeWX9pvZsnciJX4ysueqPKJXpP9PCtoPeJijIf9T/bNxV0rVzIDsYfpubpoO9CV1W
	 AUU6oTM3a+GBO82qwYs925EMnWPIHgAz3wiTr6fHbrZ7VS3CtlwmgQ356b/JL31vvb
	 2jsUBwBvdIUg5PnmHkaChT7uWyF9gKZF4VMvevtDtClzFGheRCjzOC2wzn5cgr1cp6
	 ysOSao1TEd6SOEOBxGvgpxHtw2NYmwHqYEeOm+vqq4FLps2czK7K4ZC6XlH9gqACVg
	 zcBN3mXrMn9WFbK7Y1WpmQu2/dCKCR5jApCNpgp7IBvt25uQM04NftcrfP/+NXlC4g
	 faSJgr1xcxNUA==
From: Florian Maurer <fmaurer@disroot.org>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Florian Maurer <fmaurer@disroot.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sven Eckelmann <sven@narfation.org>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76] wifi: mt76: mt7996: fix A3 of mesh management frames
Date: Thu, 31 Dec 2026 12:45:20 +0000
Message-ID: <20261231124521.2001069-1-fmaurer@disroot.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_044542_155382_0EFB4B5F 
X-CRM114-Status: UNSURE (   9.66  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 leaves the BSSID of a mesh interface zero. The address
translation, which is no longer disabled for all frames, copies that
BSSID into A3 of management frames sent to a station entry. Mesh peering
frames then have A3 = 00:00:00:00:00:00. ath11k drops them, so no peer
link is established.

Use the interface address as BSSID of mesh interfaces. mac80211 puts the
same address into A3 of mesh management frames.

Fixes: f0b0b239b8f3 ("wifi: mt76: mt7996: rework mt7996_mac_write_txwi() for MLO support")
Link: https://github.com/openwrt/mt76/pull/1132
Tested-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Florian Maurer <fmaurer@disroot.org>
---
A reviewer of the pull request linked above confirms that this change
fixes mesh between mt7996 and ath12k devices.

Tested with this change on openwrt/mt76 467ae2e3, on a Gemtek W1700K
(MT7996) meshing with a Xiaomi AX3600 (ath11k): the peer links on 2.4
and 5 GHz came up and stayed up during 30 minutes of iperf3.

 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 79772fc3b94b..14cbe150fad9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -1358,7 +1358,11 @@ mt7996_mcu_bss_basic_tlv(struct sk_buff *skb,
 		return 0;
 	}
 
-	memcpy(bss->bssid, link_conf->bssid, ETH_ALEN);
+	/* a mesh has no BSSID, but the TX address translation copies it to A3 */
+	if (vif->type == NL80211_IFTYPE_MESH_POINT)
+		memcpy(bss->bssid, link_conf->addr, ETH_ALEN);
+	else
+		memcpy(bss->bssid, link_conf->bssid, ETH_ALEN);
 	bss->bcn_interval = cpu_to_le16(link_conf->beacon_int);
 	bss->dtim_period = link_conf->dtim_period;
 	bss->phymode = mt76_connac_get_phy_mode(phy, vif,

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.47.3


