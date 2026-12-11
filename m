Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9D6606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jhpzm6NU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgmkJ6x3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=POgu7YLwIBV+yc94xotMy5eEYvzso/h0prABDkPrElM=; b=Jhpzm6NUVXiIRL
	pMUOqF7y3ou4hl8TjK8hkKXLXywXnhTpwwLYKMtAZfm6wBPw13CUZP0TGDJB8aXe5rqWCBCJo/Ytf
	xJGDdDBSM/y7yjS9B+Yu04J7VYNJubxZRqnwberepj6qezbc67tCx5CV7mFfDQ3SBbc0Yhga4EhB5
	KgiycKEGXSoJZmWgfgxp8M4bQI2ikD/afNwAJrLM4/H8fg4mSrI6CLX8QmxP5LEOb0h5igI0f49+T
	WwVFJK71QX6rSJvaqwQKyRrIxbOwGb1k+qDSfEBkjUC3u61Z3BZwD/iXih8kIJa/4sj45xPXaWeLl
	D9QKwo7o2ehSK0tZ6iUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmi-0000000H3Fv-04Oy;
	Fri, 11 Dec 2026 01:50:56 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmf-0000000H3EJ-35rN
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:55 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38699cf08dfso477512eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953853; x=1797558653; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POgu7YLwIBV+yc94xotMy5eEYvzso/h0prABDkPrElM=;
        b=TgmkJ6x3W/gaTqo7n2Q9bbbqbDw0am7EksjeutDPE209zNsTqjnWk0fvsHpUcG8jpP
         KXucGrSVcjGSnFCNAQghZ7A5hNFU6gk8aXirBk9RWavTng1+pTmG8/xMmPQDHmPI4J4u
         Qq12F6V9H9pWsPaZTU+SG/cm2HCIY5m2fig6dw8FaOKbT1UjJaJSYIFmYpPNS/k+p+4k
         slMeD3Z9UVwfc9M8AD4XzBj83k5/HwnbnDyoJ3yLHJVY1RPUU5fIJAHhRlCdhGOtX0Nv
         V6aDOMVvzACdy1lFyEahJSjE1iea90/+NoD7kD+Cg7K4X768mS/TRO4YZ5FZQQxfvT2l
         haQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953853; x=1797558653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POgu7YLwIBV+yc94xotMy5eEYvzso/h0prABDkPrElM=;
        b=f6IRBeawpRi/evkcQBDQKhe07cWG78pClNr0vEOomA15t5sgYtb+BX+xJCOUBw5ZQ3
         FGQijXWzhZa3dDs0n5m/DVHd8svFfHztwBu61JuUyeAk/OECQ5lW/pIRWwkEmBiLmecw
         mpjSy5ds3q6XBPdTMPJKC+XGkRSGVdiWRMNmcSEoHGuGbmV+JB3rcW0sta/w5Gam2NXR
         B/PmO1u66y3Y1VOtHBHM3PvkFF6WLKHl/riAxjA0UYunf4+lwpmqG0vExaHhPACWIi4D
         ibHXqK2rZDGUV1JqgArnK+peijoFY6hC5PHhoK8MnsVdGXkuecPhsXze0CzTxO+ZisB9
         MDWw==
X-Forwarded-Encrypted: i=1; AL+hErFL/5cVWTTG1xiYodDCuxbs4z+A32bgzv5ZUVUR82Cn1hq9HA8q00I5LHh2ZeyhHbssuJPSX+qlkl4dcnW6ZA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHhHOzapqNsaCYE1ZnOunc/txiqx1UMHTFZo/hMRlFh0jSJdCW4
	Brd+vqSLHF3ypeygS9rDSUAO0ybvLBtshi6T3dt4626fXa4WsnX5RAMj
X-Gm-Gg: AZFdTZfPpUaJJ0UvEvgnyaTUZDpzmUlLHOoAOq5mzXd05wktbuwUj3vLZf5BCFkkRVH
	IB5JFIDdzGY1JjMAt5CcwwirywD2PaT4eNR2Y37O5BAiVVxHrz/3T/96r3n1+/5PGurEGQodRK7
	c9X4MM1fRaWGCNa3icEruhuu7UJ0eueTkeMD81K0i2FOk1kDQZ5eLIwat3qUy6CzgcKFw8UHoV0
	DXLVLWXXK3rZEJcw2TNOqWdbEoJPN24kjwfuW/q4NBAQDTc1q47W6p6odOZw7l2sPseMRWtHx0Y
	9Hmq13mH3qjdPvvxS4IqLi5KaGZh3YIUYK9kGA7pPWIfwjIq6NH/v6/4sm/z/9H1gm80lHOf9yk
	9SpxNgLlcgUbh+7ULTtFONM1crlzZqjEKfOWZKEbwVZowVRovkmyThrnmdDF1aFaPXe6Kcp7kN1
	YPIn8lILmxwIO7zGsJtsXo1u75ILlr63hrUJGx78FRZMRqCubeJAqlgC4cBEdp9swu3SGFGOtBS
	HURQSof9UcgJnW4KBCOlQmsZo3++oZcJrRP7t5n2Ri/Y4Zx1+ZNvedIGKrrtMARNOxdomW48UZK
	5W6dI4LdC3Zjgr0MXHhBytA8sBj7dFLNPU+QfRk0frBom7J/bMU4ADPNlw==
X-Received: by 2002:a05:7300:b905:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-389e35f239cmr1101652eec.7.1796953852699;
        Thu, 10 Dec 2026 17:50:52 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm429484eec.24.2026.12.10.17.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:52 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Jihong Min <hurryman2212@gmail.com>
Subject: [PATCH wireless-next 2/3] wifi: mt76: mt7996: fix EHT 320 MHz sounding dimension bit packing
Date: Thu, 10 Dec 2026 17:50:41 -0800
Message-ID: <20261211015042.2960411-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015042.2960411-1-yyh94306@gmail.com>
References: <20261211015042.2960411-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175053_995408_22D4D287 
X-CRM114-Status: UNSURE (   9.76  )
X-CRM114-Notice: Please train this message.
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

In IEEE 802.11be EHT PHY capabilities, the 3-bit Number of Sounding
Dimensions (320 MHz) field is split across CAP2 bits 7:6 (low two bits,
IEEE80211_EHT_PHY_CAP2_SOUNDING_DIM_320MHZ_MASK) and CAP3 bit 0 (bit 2,
IEEE80211_EHT_PHY_CAP3_SOUNDING_DIM_320MHZ_MASK).

Four sounding dimensions encode as 3 and fit in the two CAP2 bits, but
five sounding dimensions (reachable when EEPROM parsing reports five
chains) encode as 4 and require CAP3 bit 0. mt7996_init_eht_caps() never
populated CAP3 bit 0 (and overwrote phy_cap_info[3] unconditionally),
while mt7996_mcu_sta_bfer_eht() shifted the CAP3 bit left by 1 instead
of 2 when reconstructing snd_dim.

OR the high bit into phy_cap_info[3] after initializing phy_cap_info[3]
on 6 GHz and reconstruct snd_dim with `(CAP3 << 2)`.

Fixes: ba01944adee9 ("wifi: mt76: mt7996: add EHT beamforming support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...s/net/wireless/mediatek/mt76/mt7996/init.c | 4 ++++
 ...rs/net/wireless/mediatek/mt76/mt7996/mcu.c | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 9632cebd..1f6d6316 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -1678,6 +1678,10 @@ mt7996_init_eht_caps(struct mt7996_phy *phy, enum nl80211_band band,
 		IEEE80211_EHT_PHY_CAP3_NG_16_MU_FEEDBACK |
 		IEEE80211_EHT_PHY_CAP3_CODEBOOK_4_2_SU_FDBK |
 		IEEE80211_EHT_PHY_CAP3_CODEBOOK_7_5_MU_FDBK;
+	if (band == NL80211_BAND_6GHZ)
+		eht_cap_elem->phy_cap_info[3] |=
+			u8_encode_bits((sts - 1) >> 2,
+				       IEEE80211_EHT_PHY_CAP3_SOUNDING_DIM_320MHZ_MASK);
 
 	eht_cap_elem->phy_cap_info[4] =
 		IEEE80211_EHT_PHY_CAP4_EHT_MU_PPDU_4_EHT_LTF_08_GI |
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index cb556aab..387eb32c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -2245,9 +2245,9 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 		if (link_sta->bandwidth != IEEE80211_STA_RX_BW_320)
 			break;
 
-		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_320MHZ_MASK, ve->phy_cap_info[2]) +
+		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_320MHZ_MASK, ve->phy_cap_info[2]) |
 			  (EHT_PHY(CAP3_SOUNDING_DIM_320MHZ_MASK,
-				   ve->phy_cap_info[3]) << 1);
+				   ve->phy_cap_info[3]) << 2);
 		sts = EHT_PHY(CAP1_BEAMFORMEE_SS_320MHZ_MASK, pe->phy_cap_info[1]);
 		nss_mcs = u8_get_bits(eht_nss->bw._320.rx_tx_mcs9_max_nss,
 				      IEEE80211_EHT_MCS_NSS_RX);
-- 
2.43.0


