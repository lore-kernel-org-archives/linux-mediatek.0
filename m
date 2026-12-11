Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4970606A327
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VgyZh8O/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Za2Xx4yM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EKSVkRxjFzV+QdADalSPdnrbxxC7IbRevR+UCFk3D88=; b=VgyZh8O/zOf7w7
	8UB1eaEal3BHM7DyuDTSg5RV1+4ZwYIXhJNElsjzBRD+VnwhLtEM5YDq3uELxz8JgCqjENlUvPWSa
	p6lzQYNnMs+busnZQInkeoJeRp9Gdg2f8Qud0tmyNynG1hSdtAELlU/s+vA4K3rwECIYMdQ3wdUVk
	roIScsj8Eq+HnYuFSnoK6e8lKHK2OClVU2zH1f+1AhOts9X4Sf4BXpV/JFqqHkWrCOTOP9I/rjZ3V
	d1nCO1pnIbZfDdLRVNs4TJ9m7p3jESeXWLcPp8F71GHq59ZQdDsiVuvViHMUlMNN3sl8433fiLx+B
	TrgOwa4CPAExrfiv7ITQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmy-0000000H3Na-1vov;
	Fri, 11 Dec 2026 01:51:12 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpmv-0000000H3MA-3AD3
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:10 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38190551625so551053eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953869; x=1797558669; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EKSVkRxjFzV+QdADalSPdnrbxxC7IbRevR+UCFk3D88=;
        b=Za2Xx4yMz3whymzHYqoxnsAUqyoZ8Q2FkqK0FN9EUfeIWucdrxaVB0WZeZrNTAYBBd
         ekAR8NeWYrOq8fxmJHQ7whORDDT49bPhKOVpVAxKLiVtHSiY3DYxk2XONy0sSKuI1ErL
         Vycagd8Wu/jITSmyccpB6mqg5sYbi3xWy9Gp5ZYjel3LvtRz+UdIEiyWZimQUiP2wjEl
         9K7wjEWvNiM6581wwwiuXe+BWiDpxszp/UwTQod7A1hD+eVRGAcU2YA26w5urn8Fm41d
         cyxdUmwO8oxhobMBF87VvIFm6T4e+3ZNuyXBMjGPvl2OSkk5fWL+Uk26j1tBBRkvD55I
         9xcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953869; x=1797558669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EKSVkRxjFzV+QdADalSPdnrbxxC7IbRevR+UCFk3D88=;
        b=R+5HLS6qvF/etZmz9X56kf1s5tAHOIs4NlmslQBExfblYCbx1PCV9ylDw3nAeT1uL7
         NFMtTljkgsNDqvkHbiBn2KKKBe+jpDWwjn+/mzMuWWJ6E89eJKjr3Ynt6LuDRSQmdpEq
         KAYBVwe5gVem8G0pubxX1EpQcn2iGBN6ONAXLwpe1moyYQSGi99zG7jw4GEBDZ6REmav
         JKwgFA/WiBtZgynEpiapW/gjx7eBBCvCzH15lhfwXxFj3GMykxYpvemC7S7YzckSkcI5
         irMb11483y2fP8xeaRy84eCTVZEcbG1fFfypaZBzni+ErWLBoz9L94BrcGyeqB8+PtP3
         kWlw==
X-Forwarded-Encrypted: i=1; AL+hErEAneps5ZEkhCLr9W8Lo8YwfBLykwEvMI998vW0pLf5ZpQ22L8N/l0JNztQKiIVk7ZGNQB7ZWcqFG/KfLqWfg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHLVxFZCUYU2qvqVyZE98g2Jn3pRXptwQASd4NUMLRA47MgVkRI
	PIsF+kwdoOhsJhWXmM19bFt84/7DSMDuhOlko4ub6n39D1OQdcsH7vPBmRj3/g==
X-Gm-Gg: AZFdTZd1raoVgadR1gQwHG+tEDbAokh5rWAOl65UZ8uwu5V99AU9vXzGRIYY2jRI8cM
	hJJL3R+HgWczBIu/tqAX6GExSPtSe53vMKmy3s8UDVJZlW0a8u4YciOeZtIQRT5J7Ln9z+Z/fom
	XTAxFqClpGgaF16wBA65vd5/awOan4A6vyF4CHHta9psz69DDqeMVvueeki3jAJFXfN3w65DO5V
	NVDScF7NS/taAX6UUeyc1Pf/cKwDyCF1myPWxpQKuIBt9qa4UVLrImM1ebumyEr0fjSPA4DzaQZ
	PTo7B8Lu6TxTWJCsE9urcKICEYlhRy6E0JUvmVexN1cPZ5ZaLlE1mue+M7L0RAHeux/gptFM9sf
	0iiWcsEeRnMzhnt+t7S3eNmdpxD7S+nldc5EIO6FhZirCr4GZ2Xec2Z7rBwxGIEa/cIrUXKnW7e
	KgLnujjcHIEQB564d+2S7f29OHOwSuU4bsqXPJCj/LNBTV/fC6c1ZrMhWnMEgO+WxvYRxmDR5sE
	Q51/L0ZjRP7iJB2SjtB4hPSpvFWBee10WRLKtmseV5jaYoWHJC6Qcgb0nwosy/NUs1jLRoAL1Fh
	Rb/ZsBl2IPia6iIBTlmBjuk3+RFdSSB1XtIZ
X-Received: by 2002:a05:7300:7254:b0:387:235e:da0a with SMTP id 5a478bee46e88-389e3683f3cmr1165406eec.22.1796953868644;
        Thu, 10 Dec 2026 17:51:08 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm421005c88.13.2026.12.10.17.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:08 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 1/3] wifi: mt76: mt7996: scope RTS threshold updates by radio_idx
Date: Thu, 10 Dec 2026 17:50:59 -0800
Message-ID: <20261211015101.2961031-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015101.2961031-1-yyh94306@gmail.com>
References: <20261211015101.2961031-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175109_790376_CDBE5ACF 
X-CRM114-Status: UNSURE (   9.22  )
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

mt7996_set_rts_threshold() ignored its radio_idx parameter and updated
every radio on the wiphy even when userspace requested a single radio.

Apply the RTS threshold only to the selected radio when radio_idx >= 0,
leaving the radio_idx == -1 broadcast path unchanged.

Fixes: b74947b4f6ff ("wifi: cfg80211/mac80211: Add support to get radio index")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...s/net/wireless/mediatek/mt76/mt7996/main.c | 3 +++
 1 file changed, 3 insertions(+)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 3ab9b537..f45d8bb9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -2280,6 +2280,9 @@ static int mt7996_set_rts_threshold(struct ieee80211_hw *hw, int radio_idx,
 	for (i = 0; i < hw->wiphy->n_radio; i++) {
 		struct mt7996_phy *phy = dev->radio_phy[i];
 
+		if (radio_idx >= 0 && i != radio_idx)
+			continue;
+
 		ret = mt7996_mcu_set_rts_thresh(phy, val);
 		if (ret)
 			break;
-- 
2.43.0


