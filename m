Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060CA606A321
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 02:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PqmJiGkR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td6he/T9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OKfagghKNNWUiP9ecuQL6Bga1iBS7F2txe3po6oRgSQ=; b=PqmJiGkRPXUly3mTAqIz/VrEUl
	QTztoO+1dMzbug4EZ+iH6+01tj4QMaMuiBPNy1uz5dwFlbKGnbRuOSjHvcYxxwr8X2Hwo52zLMOYg
	ZAY0eQ+Hqa49JOpYapVWwSlCy1EbGzXMAqjfxN8jFUCLVZH++umqCxUbGFNY0jstpmbHtW3RDTslH
	pO7E0WAU62Hr44OTO9Km+ThwUxon5tstXdq5kWIomTA8thBlRvociqyAjU/lD4sc7bix5S+CJQDz0
	HDyg99t4hFKimCH1xcZZE/9yTq6bMfOGDetkdR9N2kayPY7DPQUN/Dqk4hXKh7ZVC1ngzCfnvVCjx
	aRmYSjtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvU8-0000000FvR6-34NB;
	Fri, 25 Dec 2026 02:56:48 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvU6-0000000FvQP-27Sj
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 02:56:47 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38ab8092b33so5219534eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 18:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167405; x=1798772205; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OKfagghKNNWUiP9ecuQL6Bga1iBS7F2txe3po6oRgSQ=;
        b=Td6he/T9DfbW0GZPVGF770JNi9AHpbkohvUkdq8GGl5AS6ZN37U+VWk6ZHw9h5woMj
         gs3LMo+QVAzNf+LFQbZSRDgYGuu9tbeLrX/w9SxtSIdItVTXwcWodIwNTv78PYVSCy6K
         XApslUkjzGfLZXW2hKWvVKnaMTpqf0SYmggxICyFBOg3r5gzyOgqoEmdBXrYqbkM4dI5
         6KAPDhepoljPq9ADr7+GQvgCCQlme3UdiUJXHvjJ9SbNKhgYnFhscd6rrxth1+scEb0i
         woXNBrMJUdYTq6n79qNeQAgn+OOVvtYrBa1lDFFRWVGAgt6JJs37HIcAU9Jf+cjdBQxr
         CPAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167405; x=1798772205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKfagghKNNWUiP9ecuQL6Bga1iBS7F2txe3po6oRgSQ=;
        b=SOg539yHyXtrio19QYEWfPu6Ee2naSKc1iepJh7jI61B7AhnLOo6+dCjywl+Yt9X4/
         JrLy3ROy7APxqk/Pu61i9AGot4szwEJK1A/Oo2d/R0stnt8aS8qbI2xv16OxqwKKVo+t
         CtdVQNn/DfuO6Yd5yEULIoYmxX3nu7jxTxl51fvblZrjSlKwoVm8TkiLWR5NEfPisgoo
         dQZvDnZsZo30TMjQ/Yh9vqxxhsIFB8HWW5wDf1ZjJtMOCQ0IWL9rHKenjVnr5H7AEQpo
         0Ag1itHPSDgKM3b/NSHjRNlqUu6un1Sh8oriyWuKrhLIss/NWtrbjXMqrNIaBdtSU6bd
         RXlw==
X-Forwarded-Encrypted: i=1; AL+hErETZOHbffG6AaMbp7RFtMKLvsKrL/cIvxvz3AOD7KqEmt9XJjDIZbdbIvwtXKr5vzg5I+Y/1Nav0ghv9RnpBw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFnU4kU1gJamCK0GZaSElxJ2Y13iITU0XHA3AnJlzCPRm7bPy+j
	ecJp7UntPYf+HpJB/RpD49ZeA/FvMuG5dRzOnMBrmJk6fv5R5wxiNw9H
X-Gm-Gg: AZFdTZeSBDHQnTkwt7+DblDXqaoc1SI8NxplnNbrq09F/pZcJQx3k2681hI5zdQTD30
	UIk2DrG4RfPR28IEJ4Hn6FVLmRDhwTNAuPyn3IiVDfqDf8uX5D/dEHUDayT/qLSAkKB5EHH2vQp
	sPk3hYgy/vgNuyaalK7ATOLgKe0VGHdKEgMSkNqXvouOFGp7p/ddRZ9k7riBX730DAYPSmNqJGl
	AMubb0pKdxvU0FY4avYVr+hWkB92hsmg1qZ1qwKXsfe9UpLW+TgMGaAe//w4DjLifhWLyJQoM8w
	uW3sygB/P5tAlIwo5C8Vt3+gKsJnp3ZWp6N42VnnJMvYOXPTLClZKQX1i9lsDcEWtMi22Kw9S97
	WioZd9LdyXOXhiZJpwyiSnBhz2toR/esgKUx9zL3orph8At/HSELbk8wPjRWFrsYHcEG31cEIXc
	1rauImXeAs6qz1+ojShRDjZF30kcNK2NVDcwsZ7r7JTqfkSvMutKQ/PNMsrNYq2yAZp2QRUsi2I
	9YcXua/KEdPC1hPD4XSsCvxC9w3mdkbaAfhiJkHDiMqmQlIZ0elszpPRhPYcB0CcrxdQvQZT5iF
	cVkyp/Nu85yETxA0x0zoAtBtJ9K2RI0OEsA+1223pnehjTT0j22xBtk=
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr14202870eec.31.1798167405300;
        Thu, 24 Dec 2026 18:56:45 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm17928674eec.8.2026.12.24.18.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:56:45 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: fix MLD VIF and station match in ethtool stats
Date: Thu, 24 Dec 2026 18:56:39 -0800
Message-ID: <20261225025639.102625-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_185646_554350_C7973452 
X-CRM114-Status: GOOD (  17.55  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mt7996_get_et_stats(), band selection reads mvif->deflink.phy even
when an MLD VIF has moved its active link off link 0 or has no deflink
selected yet, and mt7996_ethtool_worker() compares
msta->vif->deflink.mt76.idx against mvif->deflink.mt76.idx. When an MLD
VIF has not allocated link 0, deflink.mt76.idx stays 0 across multiple
MLD VIFs, causing station stats from other MLD interfaces to be summed
into the wrong netdev. Furthermore, mac80211 skips drv_add_interface()
for AP_VLAN interfaces even though they inherit their parent AP MLD
valid_links, so dereferencing mt76_vif_link() for nonzero link IDs on
an uninitialized vif->drv_priv would NULL-deref mvif->deflink.mt76.mvif.

Match stations by owning VIF pointer (msta->vif == mvif) in
mt7996_ethtool_worker(), guard uninitialized VIFs with
!mvif->deflink.mt76.mvif before link lookup, select the PHY from
deflink_id, active_links, or valid_links for MLD interfaces under
dev->mt76.mutex, and split the ethtool gstrings layout so device-wide
PLE A-MSDU and per-VIF station totals are still populated when no
per-band PHY is bound.

Fixes: d75285a0b3a4 ("wifi: mt76: mt7996: add MLO support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt7996/main.c  | 232 ++++++++++++------
 1 file changed, 158 insertions(+), 74 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3c..b7e069e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -2830,7 +2830,7 @@ static void mt7996_sta_set_decap_offload(struct ieee80211_hw *hw,
 	mutex_unlock(&dev->mt76.mutex);
 }
 
-static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
+static const char mt7996_gstrings_band_tx_stats[][ETH_GSTRING_LEN] = {
 	"tx_ampdu_cnt",
 	"tx_stop_q_empty_cnt",
 	"tx_mpdu_attempts",
@@ -2870,6 +2870,9 @@ static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
 	"tx_mu_mpdu",
 	"tx_mu_successful_mpdu",
 	"tx_su_successful_mpdu",
+};
+
+static const char mt7996_gstrings_ple_stats[][ETH_GSTRING_LEN] = {
 	"tx_msdu_pack_1",
 	"tx_msdu_pack_2",
 	"tx_msdu_pack_3",
@@ -2878,7 +2881,9 @@ static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
 	"tx_msdu_pack_6",
 	"tx_msdu_pack_7",
 	"tx_msdu_pack_8",
+};
 
+static const char mt7996_gstrings_band_rx_stats[][ETH_GSTRING_LEN] = {
 	/* rx counters */
 	"rx_fifo_full_cnt",
 	"rx_mpdu_cnt",
@@ -2893,7 +2898,9 @@ static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
 	"rx_pfdrop_cnt",
 	"rx_vec_queue_overflow_drop_cnt",
 	"rx_ba_cnt",
+};
 
+static const char mt7996_gstrings_vif_stats[][ETH_GSTRING_LEN] = {
 	/* per vif counters */
 	"v_tx_mode_cck",
 	"v_tx_mode_ofdm",
@@ -2932,7 +2939,10 @@ static const char mt7996_gstrings_stats[][ETH_GSTRING_LEN] = {
 	"v_tx_nss_4",
 };
 
-#define MT7996_SSTATS_LEN ARRAY_SIZE(mt7996_gstrings_stats)
+#define MT7996_SSTATS_LEN (ARRAY_SIZE(mt7996_gstrings_band_tx_stats) + \
+			   ARRAY_SIZE(mt7996_gstrings_ple_stats) + \
+			   ARRAY_SIZE(mt7996_gstrings_band_rx_stats) + \
+			   ARRAY_SIZE(mt7996_gstrings_vif_stats))
 
 /* Ethtool related API */
 static
@@ -2940,9 +2950,20 @@ void mt7996_get_et_strings(struct ieee80211_hw *hw,
 			   struct ieee80211_vif *vif,
 			   u32 sset, u8 *data)
 {
-	if (sset == ETH_SS_STATS)
-		memcpy(data, mt7996_gstrings_stats,
-		       sizeof(mt7996_gstrings_stats));
+	if (sset != ETH_SS_STATS)
+		return;
+
+	memcpy(data, mt7996_gstrings_band_tx_stats,
+	       sizeof(mt7996_gstrings_band_tx_stats));
+	data += sizeof(mt7996_gstrings_band_tx_stats);
+	memcpy(data, mt7996_gstrings_ple_stats,
+	       sizeof(mt7996_gstrings_ple_stats));
+	data += sizeof(mt7996_gstrings_ple_stats);
+	memcpy(data, mt7996_gstrings_band_rx_stats,
+	       sizeof(mt7996_gstrings_band_rx_stats));
+	data += sizeof(mt7996_gstrings_band_rx_stats);
+	memcpy(data, mt7996_gstrings_vif_stats,
+	       sizeof(mt7996_gstrings_vif_stats));
 }
 
 static
@@ -2955,21 +2976,75 @@ int mt7996_get_et_sset_count(struct ieee80211_hw *hw,
 	return 0;
 }
 
+struct mt7996_ethtool_worker_info {
+	struct mt76_ethtool_worker_info wi;
+	struct mt7996_vif *mvif;
+};
+
 static void mt7996_ethtool_worker(void *wi_data, struct ieee80211_sta *sta)
 {
-	struct mt76_ethtool_worker_info *wi = wi_data;
+	struct mt7996_ethtool_worker_info *info = wi_data;
 	struct mt7996_sta *msta = (struct mt7996_sta *)sta->drv_priv;
 	struct mt7996_sta_link *msta_link;
 	unsigned int link_id;
 
-	if (msta->vif->deflink.mt76.idx != wi->idx)
+	if (msta->vif != info->mvif)
 		return;
 
 	for (link_id = 0; link_id < ARRAY_SIZE(msta->link); link_id++) {
 		msta_link = mt7996_sta_link(msta, link_id);
 		if (msta_link)
-			mt76_ethtool_worker(wi, &msta_link->wcid.stats, true);
+			mt76_ethtool_worker(&info->wi, &msta_link->wcid.stats,
+					    true);
+	}
+}
+
+static struct mt7996_phy *
+mt7996_ethtool_link_mask_phy(struct mt7996_dev *dev, struct ieee80211_vif *vif,
+			     unsigned long links)
+{
+	unsigned int link_id;
+
+	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct mt7996_vif_link *link =
+			mt7996_vif_link(dev, vif, link_id);
+		struct mt7996_phy *phy =
+			link ? mt7996_vif_link_phy(link) : NULL;
+
+		if (phy)
+			return phy;
+	}
+
+	return NULL;
+}
+
+static struct mt7996_phy *
+mt7996_ethtool_vif_phy(struct mt7996_dev *dev, struct ieee80211_vif *vif)
+{
+	struct mt7996_vif *mvif = (struct mt7996_vif *)vif->drv_priv;
+	struct mt7996_phy *phy;
+
+	if (!mvif->deflink.mt76.mvif)
+		return NULL;
+
+	if (!ieee80211_vif_is_mld(vif))
+		return mt7996_vif_link_phy(&mvif->deflink);
+
+	if (mvif->mt76.deflink_id < IEEE80211_MLD_MAX_NUM_LINKS) {
+		struct mt7996_vif_link *link =
+			mt7996_vif_link(dev, vif, mvif->mt76.deflink_id);
+
+		phy = link ? mt7996_vif_link_phy(link) : NULL;
+		if (phy)
+			return phy;
 	}
+
+	phy = mt7996_ethtool_link_mask_phy(dev, vif, vif->active_links);
+	if (phy)
+		return phy;
+
+	return mt7996_ethtool_link_mask_phy(dev, vif,
+					    vif->valid_links & ~vif->active_links);
 }
 
 static
@@ -2979,90 +3054,99 @@ void mt7996_get_et_stats(struct ieee80211_hw *hw,
 {
 	struct mt7996_dev *dev = mt7996_hw_dev(hw);
 	struct mt7996_vif *mvif = (struct mt7996_vif *)vif->drv_priv;
-	struct mt7996_phy *phy = mt7996_vif_link_phy(&mvif->deflink);
-	struct mt76_mib_stats *mib = &phy->mib;
-	struct mt76_ethtool_worker_info wi = {
-		.data = data,
-		.idx = mvif->deflink.mt76.idx,
+	struct mt7996_ethtool_worker_info info = {
+		.wi = {
+			.data = data,
+		},
+		.mvif = mvif,
 	};
+	struct mt76_mib_stats *mib;
+	struct mt7996_phy *phy;
 	/* See mt7996_ampdu_stat_read_phy, etc */
 	int i, ei = 0;
 
-	if (!phy)
-		return;
-
 	mutex_lock(&dev->mt76.mutex);
 
-	mt7996_mac_update_stats(phy);
-	mt7996_mac_update_ple_stats(dev);
-
-	data[ei++] = mib->tx_ampdu_cnt;
-	data[ei++] = mib->tx_stop_q_empty_cnt;
-	data[ei++] = mib->tx_mpdu_attempts_cnt;
-	data[ei++] = mib->tx_mpdu_success_cnt;
-	data[ei++] = mib->tx_rwp_fail_cnt;
-	data[ei++] = mib->tx_rwp_need_cnt;
-	data[ei++] = mib->tx_bf_ebf_ppdu_cnt;
-	data[ei++] = mib->tx_bf_ibf_ppdu_cnt;
-
-	/* Tx ampdu stat */
-	for (i = 0; i < 15 /*ARRAY_SIZE(bound)*/; i++)
-		data[ei++] = phy->mt76->aggr_stats[i];
-	data[ei++] = phy->mib.ba_miss_cnt;
-
-	/* Tx Beamformer monitor */
-	data[ei++] = mib->tx_bf_ibf_ppdu_cnt;
-	data[ei++] = mib->tx_bf_ebf_ppdu_cnt;
-
-	/* Tx Beamformer Rx feedback monitor */
-	data[ei++] = mib->tx_bf_rx_fb_all_cnt;
-	data[ei++] = mib->tx_bf_rx_fb_he_cnt;
-	data[ei++] = mib->tx_bf_rx_fb_vht_cnt;
-	data[ei++] = mib->tx_bf_rx_fb_ht_cnt;
-
-	data[ei++] = mib->tx_bf_rx_fb_bw;
-	data[ei++] = mib->tx_bf_rx_fb_nc_cnt;
-	data[ei++] = mib->tx_bf_rx_fb_nr_cnt;
-
-	/* Tx Beamformee Rx NDPA & Tx feedback report */
-	data[ei++] = mib->tx_bf_fb_cpl_cnt;
-	data[ei++] = mib->tx_bf_fb_trig_cnt;
-
-	/* Tx SU & MU counters */
-	data[ei++] = mib->tx_mu_bf_cnt;
-	data[ei++] = mib->tx_mu_mpdu_cnt;
-	data[ei++] = mib->tx_mu_acked_mpdu_cnt;
-	data[ei++] = mib->tx_su_acked_mpdu_cnt;
+	phy = mt7996_ethtool_vif_phy(dev, vif);
+	if (phy) {
+		mib = &phy->mib;
+		mt7996_mac_update_stats(phy);
+
+		data[ei++] = mib->tx_ampdu_cnt;
+		data[ei++] = mib->tx_stop_q_empty_cnt;
+		data[ei++] = mib->tx_mpdu_attempts_cnt;
+		data[ei++] = mib->tx_mpdu_success_cnt;
+		data[ei++] = mib->tx_rwp_fail_cnt;
+		data[ei++] = mib->tx_rwp_need_cnt;
+		data[ei++] = mib->tx_bf_ebf_ppdu_cnt;
+		data[ei++] = mib->tx_bf_ibf_ppdu_cnt;
+
+		/* Tx ampdu stat */
+		for (i = 0; i < 15 /*ARRAY_SIZE(bound)*/; i++)
+			data[ei++] = phy->mt76->aggr_stats[i];
+		data[ei++] = phy->mib.ba_miss_cnt;
+
+		/* Tx Beamformer monitor */
+		data[ei++] = mib->tx_bf_ibf_ppdu_cnt;
+		data[ei++] = mib->tx_bf_ebf_ppdu_cnt;
+
+		/* Tx Beamformer Rx feedback monitor */
+		data[ei++] = mib->tx_bf_rx_fb_all_cnt;
+		data[ei++] = mib->tx_bf_rx_fb_he_cnt;
+		data[ei++] = mib->tx_bf_rx_fb_vht_cnt;
+		data[ei++] = mib->tx_bf_rx_fb_ht_cnt;
+
+		data[ei++] = mib->tx_bf_rx_fb_bw;
+		data[ei++] = mib->tx_bf_rx_fb_nc_cnt;
+		data[ei++] = mib->tx_bf_rx_fb_nr_cnt;
+
+		/* Tx Beamformee Rx NDPA & Tx feedback report */
+		data[ei++] = mib->tx_bf_fb_cpl_cnt;
+		data[ei++] = mib->tx_bf_fb_trig_cnt;
+
+		/* Tx SU & MU counters */
+		data[ei++] = mib->tx_mu_bf_cnt;
+		data[ei++] = mib->tx_mu_mpdu_cnt;
+		data[ei++] = mib->tx_mu_acked_mpdu_cnt;
+		data[ei++] = mib->tx_su_acked_mpdu_cnt;
+	} else {
+		ei = ARRAY_SIZE(mt7996_gstrings_band_tx_stats);
+	}
 
+	mt7996_mac_update_ple_stats(dev);
 	/* Tx amsdu info (pack-count histogram) */
 	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++)
 		data[ei++] = dev->tx_amsdu[i];
 
-	/* rx counters */
-	data[ei++] = mib->rx_fifo_full_cnt;
-	data[ei++] = mib->rx_mpdu_cnt;
-	data[ei++] = mib->channel_idle_cnt;
-	data[ei++] = mib->rx_vector_mismatch_cnt;
-	data[ei++] = mib->rx_delimiter_fail_cnt;
-	data[ei++] = mib->rx_len_mismatch_cnt;
-	data[ei++] = mib->rx_ampdu_cnt;
-	data[ei++] = mib->rx_ampdu_bytes_cnt;
-	data[ei++] = mib->rx_ampdu_valid_subframe_cnt;
-	data[ei++] = mib->rx_ampdu_valid_subframe_bytes_cnt;
-	data[ei++] = mib->rx_pfdrop_cnt;
-	data[ei++] = mib->rx_vec_queue_overflow_drop_cnt;
-	data[ei++] = mib->rx_ba_cnt;
+	if (phy) {
+		/* rx counters */
+		data[ei++] = mib->rx_fifo_full_cnt;
+		data[ei++] = mib->rx_mpdu_cnt;
+		data[ei++] = mib->channel_idle_cnt;
+		data[ei++] = mib->rx_vector_mismatch_cnt;
+		data[ei++] = mib->rx_delimiter_fail_cnt;
+		data[ei++] = mib->rx_len_mismatch_cnt;
+		data[ei++] = mib->rx_ampdu_cnt;
+		data[ei++] = mib->rx_ampdu_bytes_cnt;
+		data[ei++] = mib->rx_ampdu_valid_subframe_cnt;
+		data[ei++] = mib->rx_ampdu_valid_subframe_bytes_cnt;
+		data[ei++] = mib->rx_pfdrop_cnt;
+		data[ei++] = mib->rx_vec_queue_overflow_drop_cnt;
+		data[ei++] = mib->rx_ba_cnt;
+	} else {
+		ei += ARRAY_SIZE(mt7996_gstrings_band_rx_stats);
+	}
 
 	/* Add values for all stations owned by this vif */
-	wi.initial_stat_idx = ei;
-	ieee80211_iterate_stations_atomic(hw, mt7996_ethtool_worker, &wi);
+	info.wi.initial_stat_idx = ei;
+	ieee80211_iterate_stations_atomic(hw, mt7996_ethtool_worker, &info);
 
 	mutex_unlock(&dev->mt76.mutex);
 
-	if (wi.sta_count == 0)
+	if (info.wi.sta_count == 0)
 		return;
 
-	ei += wi.worker_stat_count;
+	ei += info.wi.worker_stat_count;
 	if (ei != MT7996_SSTATS_LEN)
 		dev_err(dev->mt76.dev, "ei: %d  MT7996_SSTATS_LEN: %d",
 			ei, (int)MT7996_SSTATS_LEN);
-- 
2.43.0


