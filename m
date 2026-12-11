Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F829606A329
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uX2J6pBC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xe9CxEUx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WhupaOzmyeR+gpHq6laaydS3VW0d4TyYQzpc+e1SOmg=; b=uX2J6pBCToaH6L
	4R9MY+qr7crrEBowesAVsotPtPcw//sfeotFjKrBy2svFzwhJXxXBrxp98NLr+ytIvgt1t3GDeNel
	xTIeOWwwMS+8Vgkdjo2Rf4mTK5jZq9X12wK8yUweJFlrfTu2OrbWFqLbYxKSUkQUSxv5zOO6b3mY0
	2kP6m3hOiU9YpEqPnx5PTBOLT43t96XmtIqwd09J6MQuNuNWt+NwzuF50Zd3SHu7cuIES5rWfjHwh
	8jcrz11r4bFLeb2oSeMRgDFNNKOjmLaZP8SfXi/yYLw3nIbpnbPXxegUuOsP84iprIgMhyIwYXliZ
	VPOCmWPJmU8UlBpMZd/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmf-0000000H3EM-2J92;
	Fri, 11 Dec 2026 01:50:53 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmc-0000000H3D3-3JtQ
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:50:51 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-387609bc451so167124eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953850; x=1797558650; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhupaOzmyeR+gpHq6laaydS3VW0d4TyYQzpc+e1SOmg=;
        b=Xe9CxEUxUTIreUa2qiQ4PIe4a0IJ3OYT2my0neaQOWwvriUN+Sq6KpiAVXS4KVZXU1
         bmK4dAVtVsQtNFxmMwJnQxeX9XKQlrfUzfVQEwUrnYNiywSdCIOzm6dMJF4i+aTBmCL3
         B2bRsnYz2mUpZt7B56zK3QVGeOieZ8K6BuoBdkuhcIcKZokK/88AgC5AWM4McTCuiCxV
         53UqQm9ZxEpUsRTHGWufHWQt3eN7KWcaYQzpfJUhSIYUHsU4gNBCcBMuGotzLEGXGzay
         PLRqBdl22FQK7ISZdAyzBfpp2GIEz2NWJ/lgMfHo/MMlTnPtEfn6mAsSiTF9iAJcEQuX
         vujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953850; x=1797558650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhupaOzmyeR+gpHq6laaydS3VW0d4TyYQzpc+e1SOmg=;
        b=LDCSZ93cwZNWxfMZeNMeNPThcsNGonYlcMEj8w5tD+wXPwPzETiIG7YwO2at9b0U+0
         VTFtBPxmSzUXVCck12KWTl04fr6nPz3TKlQHsQE6inH26OgMXz242HVIbF5s5gnB9IIY
         dHv79O7EKp8Ea3KR80h5/qip6fX5Db7wecF/b4+COzo+tfxDCeGAQLQfAQ4DN40eopOH
         M4tKZhkTQTg6egFdfRGOn0Zc9jQjolNA79IDgk71p0tmysAg/LTEcoqbTr1Df6iJzxHU
         llpiDIHuat2W0W7oK7dtbvsTS96XNCXUZrv0yXoR1ny4aVV3Jp8nnn0LbXhVXhomEQY6
         DGRQ==
X-Forwarded-Encrypted: i=1; AL+hErHT1mHkV3d+CeAk/iqbyuODi32H8qrB7yCT5urlJIH0BIovgxKVMZBexOfGHQHJeLtafLZNr589cljmodPV8A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHIchYMld2oxf0oOBib6hiGGT7YCON0pqAXkt27QsEeYN5YgY6c
	5fUQVrMn11WJBIRk7EYQfo4B2uAl7r80kjo8L3pDzNykwV/psqMLqXtj
X-Gm-Gg: AZFdTZfOhMpS2g6WHI1DQ+Oeh54hi9vbJgiUMfhg/1WMKB2EORdoiKH0bouyYblenuW
	RiO16mUdsT1tR7L0J9SdGi5TgGGq0XC47P4zGrkPNQO9CVzvraupqG2N8Lepqxs8MMagnfefidm
	pFvYUjg6ZZm8OckKTgJyM7j1jftwM8V/ObejJvBB3aPce7NFAHS+UapMHc+FkNwKCLiMe85EQ3S
	/NAtorH01sma1CMpHDBlbA1XcaX1O+6T2xPiKMzujWrFYbqD840+DlmQLybZEjbA6nDGHYRaQ04
	zQGBuADhJ9V0gYNQo8R5I90fxZmSS68PaFFSYX+ojF0ilgbBqcuvaNk434bT1GoFVUDQdDQtpTI
	NH4d3tc0HiGB+f3vlOEMqvtQKadIuDNwabMvHwHERk+VuN9+oz0AU2g5g4z4yGoww25fVtZ86cQ
	zPYszyhUxPyej1nqoCHAmQccEr/Ec7/Zq1v3bFo4hT5jFtla/3coSZwK3cwR7qMrenyYb88S6hL
	I4Uc6aJnGZXl2RP5mEQvRzRB++lBAKCAqbWpClQVMM6GMg8O2z5Jt5Me6epY0NpCwFYCyRgpJyA
	ll57VTH/YOCHjI4mVzKEguIKF3/TRQc9+Xpn
X-Received: by 2002:a05:7300:dc08:b0:383:9f52:e54d with SMTP id 5a478bee46e88-389e7e19643mr109220eec.8.1796953850137;
        Thu, 10 Dec 2026 17:50:50 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm429484eec.24.2026.12.10.17.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:50:49 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Jihong Min <hurryman2212@gmail.com>
Subject: [PATCH wireless-next 1/3] wifi: mt76: mt7996: fill 160 MHz BF fallback for EHT 320
Date: Thu, 10 Dec 2026 17:50:40 -0800
Message-ID: <20261211015042.2960411-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015042.2960411-1-yyh94306@gmail.com>
References: <20261211015042.2960411-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175050_834704_4CF85218 
X-CRM114-Status: UNSURE (   8.86  )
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

From: Jihong Min <hurryman2212@gmail.com>

mt7996_mcu_sta_bfer_eht() packs EHT >80 MHz beamforming row/column
information into separate 160 MHz and 320 MHz nibbles. For 320 MHz
stations, share the 160 MHz nibble calculation from the 160 MHz case
before OR-ing in the existing 320 MHz values.

This gives firmware a valid beamforming matrix fallback when feedback or
sounding bandwidth contracts from 320 MHz to 160 MHz during traffic. On
W1700K2 EHT320 diagnostics, both nibbles stay populated instead of leaving
the lower fallback nibble zero for QCNCM865 clients.

Fixes: ba01944adee9 ("wifi: mt76: mt7996: add EHT beamforming support")
Signed-off-by: Jihong Min <hurryman2212@gmail.com>
[Yanghan Ye: share the 160 MHz calculation with the 160 MHz case]
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...rs/net/wireless/mediatek/mt76/mt7996/mcu.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 73d107db..cb556aab 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -2232,6 +2232,7 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 		return;
 
 	switch (link_sta->bandwidth) {
+	case IEEE80211_STA_RX_BW_320:
 	case IEEE80211_STA_RX_BW_160:
 		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_160MHZ_MASK, ve->phy_cap_info[2]);
 		sts = EHT_PHY(CAP1_BEAMFORMEE_SS_160MHZ_MASK, pe->phy_cap_info[1]);
@@ -2241,8 +2242,9 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 
 		bf->nrow_gt_bw80 = min_t(u8, snd_dim, sts);
 		bf->ncol_gt_bw80 = nss_mcs;
-		break;
-	case IEEE80211_STA_RX_BW_320:
+		if (link_sta->bandwidth != IEEE80211_STA_RX_BW_320)
+			break;
+
 		snd_dim = EHT_PHY(CAP2_SOUNDING_DIM_320MHZ_MASK, ve->phy_cap_info[2]) +
 			  (EHT_PHY(CAP3_SOUNDING_DIM_320MHZ_MASK,
 				   ve->phy_cap_info[3]) << 1);
@@ -2251,8 +2253,8 @@ mt7996_mcu_sta_bfer_eht(struct ieee80211_link_sta *link_sta,
 				      IEEE80211_EHT_MCS_NSS_RX);
 		nss_mcs = nss_mcs ? nss_mcs - 1 : 0;
 
-		bf->nrow_gt_bw80 = min_t(u8, snd_dim, sts) << 4;
-		bf->ncol_gt_bw80 = nss_mcs << 4;
+		bf->nrow_gt_bw80 |= min_t(u8, snd_dim, sts) << 4;
+		bf->ncol_gt_bw80 |= nss_mcs << 4;
 		break;
 	default:
 		break;
-- 
2.43.0


