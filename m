Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2448C606A321
	for <linux-mediatek@archiver.kernel.org>; Sat, 28 Nov 2026 19:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k2Ixn87b;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=e7qCj0hJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bkxCIZVOlGlH1oNVzUX629cNySCgjVZ4/vU/+YCnoqM=; b=k2Ixn87bjI++I4
	oO2UwTIJLMbiKX1Vesxka7sqxU33U+Fw4BMHxq41TbQTWXrvHrbMHitkZ3Lc7dYqd8Lqsy2lTJH14
	MosnwvhNg+67ucB5PGBcLT3rgfiGK37hbxKaADnzQK4GnXJIPmfW8c+B+ivULTdPU88nVtUe8XuIf
	GbfwBrYNcm8olCjE7ggRG+F5MNVjgtTZ4raCupxUP4YxC1UFnKqkJNA/Likhi1uPQAt+5yvun0C3Q
	DWhtDfQu15b4wOIIAri5388ELXMA+JZ3xejG6BcqsxaHPSAwl525WUDULh6V+ErCwSSBhw/Vic4ds
	GQLxN7DlR19GFg0PNfhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJQ-000000019Gw-3cbC;
	Sat, 28 Nov 2026 19:42:20 +0000
Received: from out-99.mta1.migadu.com ([2001:41d0:203:375::63] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXOJI-000000019Ep-367B
	for linux-mediatek@lists.infradead.org;
	Sat, 28 Nov 2026 19:42:14 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=o04tTOLnbPq4meHSZphWu667HlB3Vb4QOKsWShHrYkM=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795894930; v=1; x=1796499730;
 b=e7qCj0hJMIC8/AM90kZuT1VSXnyXstVcgLA7IZr3OXCmFcO9/0roBuh96C2dkIQucJlW0T1Z
 0yQitgVZC9LKGtWS6Q/T5Y1aFLxmGga94yfKKz9OrRbxAI4BtW5LeKpw0Yv7bjgnY2GPSUzFu6S
 5Xnc071o8xwzAirYGbhkgZ/67F6PlujygDAVWOPKQjprAguCKEtPZZwRGCT62zjIVrpTL8uxio2
 fI/PtB6TOELMLqtKzoDHFf7KCradRflI6d381PXaNMzAisNPIjFZ2/RDmSz8hW2G6ZZtnIta4U5
 j6GTI5FOb3KlCrDKoXbKWFz2S8KEaY6BaIrrUUjQaBmkw==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id d45ae4c9c43b4525;
	Sat, 28 Nov 2026 19:42:10 +0000
X-Mizu-Trace-ID: d45ae4c9c43b4525
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Aaron Beckendorf <albecken@mtu.edu>,
	martin@rfdeck.de,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-next 1/4] wifi: mt76: connac: honour an injected legacy rate
Date: Sat, 28 Nov 2026 12:41:53 -0700
Message-ID: <20261128194156.112602-2-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128194156.112602-1-lucid_duck@justthetip.ca>
References: <20261104142737.186484-1-albecken@mtu.edu>
 <20261128194156.112602-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_114212_921908_784FD7D2 
X-CRM114-Status: GOOD (  11.25  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An injected frame that asks for a legacy rate still goes out at the
basic rate, because only HT and VHT rates from radiotap are used.

Look the rate up in the bitrate table of the frame's own band, the
table mac80211 indexed when it parsed radiotap, so a legacy request is
honoured on 2.4 GHz as well as 5 GHz.

Key on the injected frame and its rate entry. mac80211's injected rate
flag shares space with the tx status area, which is cleared before the
descriptor is written.

Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
 .../wireless/mediatek/mt76/mt76_connac_mac.c  | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
index 33c5fca45296..3d0596868f0d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
@@ -636,6 +636,25 @@ void mt76_connac2_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 			       FIELD_PREP(MT_TX_RATE_IDX, mcs) |
 			       FIELD_PREP(MT_TX_RATE_NSS, nss);
 			val = MT_TXD6_FIXED_BW | FIELD_PREP(MT_TXD6_BW, bw);
+		} else if ((info->flags & IEEE80211_TX_CTL_INJECTED) &&
+			   info->control.rates[0].idx >= 0) {
+			/* An injected legacy rate indexes the bitrate table
+			 * of the band the frame goes out on; without one,
+			 * mac80211 has put its lowest rate here. The injected
+			 * rate flag cannot be used: it shares space with the
+			 * tx status area, which is cleared before this point.
+			 */
+			struct ieee80211_supported_band *sband;
+			int idx = info->control.rates[0].idx;
+
+			sband = mphy->hw->wiphy->bands[info->band];
+			if (sband && idx < sband->n_bitrates) {
+				u16 hw_value = sband->bitrates[idx].hw_value;
+
+				rate = FIELD_PREP(MT_TX_RATE_MODE, hw_value >> 8) |
+				       FIELD_PREP(MT_TX_RATE_IDX,
+						  hw_value & GENMASK(7, 0));
+			}
 		}
 
 		/* hardware won't add HTC for mgmt/ctrl frame */
-- 
2.56.1


