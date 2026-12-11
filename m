Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB119606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OF7QZoil;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJk0lJDw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wIXzN+DSBGzB36H3ITLgTcQGaK+fYtnnVGIQjW8Sqm8=; b=OF7QZoilvMj3t7
	XL+Tsa6zlCqzqgtWPJlbylVji0jpfy/Fcsxs0QfKq02iWyw5j908j44xm6BZhxTs+Th8Cw9cpg5+d
	aD1han1M+DRWER/PuxfGOZjrsqFXt9/f5g7azocWSP6E3hEp+eGfS7VOVjwQwWl4rcC7dYcoMjlmL
	MExuVL84nNPP4kkhL0HCS9aecFz9VwELxDJyjZVjNApsP1BnTuxh0NMRmSll67wHo1bWYYSzMcszH
	YVHP6h5TozyTfqz2vuSfmXlNYOkEm5pt0JXM026vQcJzqukdf8aRbR3VP+pGi3xdcjmdOaB3msQle
	tTOsw9mVDW+QqNgZF2OQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpn4-0000000H3R0-2QH2;
	Fri, 11 Dec 2026 01:51:18 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpn1-0000000H3PL-3j9X
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:16 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-18818daa3e7so75720c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953875; x=1797558675; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wIXzN+DSBGzB36H3ITLgTcQGaK+fYtnnVGIQjW8Sqm8=;
        b=MJk0lJDwnNPk2Rh6yzn18xMjNWq9wfHZM/s6CvLq+b4DqgplvrzIHkzydHnIeWG5dz
         GlMw38qr/61ZNGYCA+dwa9GWiliS8aET6ar2I+BjaXEm1tDykkSF6Kgcc+dyEPdcbNhx
         PhsH4h5IYJDc8W1H30sNpbJe0xW8suUvj5CuJwE4ST3aSY1tP7NWwOzwbkWytg02cKkx
         ctCkn0XuKX+Q/5UBqt1Xev0mZN206CXefKeNWVTdyg6pW/D0ia+8DKmGzvqBH0kXXzkO
         NVdIjyJUM3dN0/ZkT+TgHkPKIWzsO5xxfauhUZSN/zU2QpYKip8owADWxdEOAHMTmLhY
         i+7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953875; x=1797558675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wIXzN+DSBGzB36H3ITLgTcQGaK+fYtnnVGIQjW8Sqm8=;
        b=FhAnASaMSgtjMeQp08vkZ1PCN4zZQLRj/DMIInc///r5t5M//SkR/aVTE4a0MB7Mi7
         RxgkJz5h5KqJcAoFwk/lvYxfipSJV7aMr2I3hn26S1aYgNCuQfT9YiUiFMtYDbDT+r1x
         lBIBa+us/STevXwMGl6eZk6umXKs3fMMgHVV/8QXIcNu2feaB3H/jAk3y3hyyRKlpmlf
         I6CcLy0QSbmCxVT/ZKt+XmBxE7CGJeTvOsQIiQn4vP//iQc5XjmqfEZBKl6mRNI18YGv
         Trvw0ix+TkZVBJJVvOmqUPDRDt/Z6Gpqirj3nAG9VWh15PXWHcO9mhbLMtVpNmxjsM0l
         srzA==
X-Forwarded-Encrypted: i=1; AL+hErGtTzY0vtXZ5xV/tdjJvopK5ovV31UlAmJfaaAmJVXtX8picezQHY83mkFv4ZHY2jkSkgiTmlFkuP8LFVa/Aw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9Q9WzlAMdOFk80OGDEBCFlYtyuK9Lgv8yI3DQxOEVOeO6FG7G2
	cKW/eTD5V75P7gkE6n2WX3QLJzjTzN9oZKDRQgdE8N7WdRMrxsw7SYZF
X-Gm-Gg: AZFdTZcKFE02kSjGldRMsRsmLG3+v3VMFWQIhW0M1C2mpKds1tz6xmAeqhd8CyhFxKm
	FumUl2ouMHsauBzAp4dH5BYQu6KHSUqNPkvT9QYJyAUJdjlBS7uKqquNkXXYX2CwPNEGD1PyiZF
	mgcAHzdlalq8oqw8WtFzzTFy2+Ph/CnmqbQA39B+Usqh6aJfcvkeM/Sh7UR+k+9sZjdG2jIwFp4
	c9MpYUTA2n/Ek2m3wEIoR3zL6ZE5rKQpBwOWYdcuI5A1r6RdYMpEzSlr+peyGlS5jwEQaRrck7V
	WOIUjTu7RB7t2f9131ImWK/oTmlOIJ6k3SAYcalJQ2bWvKpKWuZfpATQhMhkO7ijBuTfG4XiyfB
	W1nhLxLXt90p8c7gcYMbpDIvsJ6NHkIUq1o7PYlCo17H6folZuu+ZTYumLW1DPFryVIS1ZL3tyU
	kquD1n0lPzdJkb39sFQDxVz2y257U10TqWLihzyLmoudltEF/KKnGid7HByM51yEoqzMdXLTe/f
	yr5PcSboWswXmiE1XgzYKhY1XIlgjPgfHRwxlmX/ELMtlAebENzWu2N+Rp3mOPdtSc/uusVoXjY
	JvnGbcB9qA2VWt/IhnMTw15L/AZCIosBsLjn
X-Received: by 2002:a05:7023:c9c7:20b0:1b2:6d4d:9d8a with SMTP id a92af1059eb24-1b618be48c4mr150980c88.2.1796953874976;
        Thu, 10 Dec 2026 17:51:14 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm421005c88.13.2026.12.10.17.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:14 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 3/3] wifi: mt76: mt7996: preserve configured RTS threshold on radio start
Date: Thu, 10 Dec 2026 17:51:01 -0800
Message-ID: <20261211015101.2961031-4-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015101.2961031-1-yyh94306@gmail.com>
References: <20261211015101.2961031-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175115_934975_3BB3B1B0 
X-CRM114-Status: GOOD (  11.30  )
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

mt7996_run() unconditionally writes a hardcoded RTS threshold of 0x92b
when starting a radio, overwriting any per-radio or wiphy RTS threshold
previously configured via cfg80211 (including the default U32_MAX
disabled state) on interface bring-up and after a full chip reset.

Program the radio's configured wiphy->radio_cfg[i].rts_threshold (or
wiphy->rts_threshold if not matched) in mt7996_run().

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 ...s/net/wireless/mediatek/mt76/mt7996/main.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index f45d8bb9..e8f7830a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -7,6 +7,19 @@
 #include "mcu.h"
 #include "mac.h"
 
+static u32 mt7996_phy_rts_threshold(struct mt7996_phy *phy)
+{
+	struct wiphy *wiphy = phy->mt76->hw->wiphy;
+	struct mt7996_dev *dev = phy->dev;
+	int i;
+
+	for (i = 0; i < wiphy->n_radio; i++)
+		if (dev->radio_phy[i] == phy)
+			return wiphy->radio_cfg[i].rts_threshold;
+
+	return wiphy->rts_threshold;
+}
+
 int mt7996_run(struct mt7996_phy *phy)
 {
 	struct mt7996_dev *dev = phy->dev;
@@ -14,7 +27,7 @@ int mt7996_run(struct mt7996_phy *phy)
 
 	mt7996_mac_enable_nf(dev, phy->mt76->band_idx);
 
-	ret = mt7996_mcu_set_rts_thresh(phy, 0x92b);
+	ret = mt7996_mcu_set_rts_thresh(phy, mt7996_phy_rts_threshold(phy));
 	if (ret)
 		return ret;
 
-- 
2.43.0


