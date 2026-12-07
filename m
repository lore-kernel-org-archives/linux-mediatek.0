Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27555606A6A7
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 01:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4j1lULvh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmN6yE5A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=; b=4j1lULvhd2xgt9
	QkT5rS+13azM38B2FzO0rf1BJIF9CbDY8qzc46WRK6SqmXu+lbTcu0mdTQEJdt9vTbDwsduazBWn9
	8+H9X4fhN82CXhYhJhjEwsvirhCjX5rZ4ADnoWP4IFz/J6nk61QIUaDCtV8iGPgWQu2hhETCKt+ld
	bXQC5c3RnUqQKbZ3L3GU4hpgizIg15SvTg4IGBAUNmDzakstPh99a8PyUqs1SJrO5CLSsnWk9neeq
	P2+G+MSPGe8hpSP474EhWkVoxy/CkBPVoDjjZ2nZ3nm41iqMNPfyRiRPBP/6YOromb9A70FcffdRp
	BT5qBx6+zTPePP+pJLuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeG-00000004Kra-2RjM;
	Mon, 07 Dec 2026 01:36:12 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeD-00000004KnK-1cu7
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 01:36:11 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso27014145e9.3
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 17:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607366; x=1797212166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=JmN6yE5AKZaEej55ubtCcVYobc2OqctL6tPmnEnHUSTikngFcgSr/uKTDB173KuOtp
         Vk63wgmou6U1U7xoX7Y20jDFT6ysAoJO6WDLhLAvHiZ43mOhso1zjPmRPeN8MaCqsKWl
         tLFr8wSIrhQJc9PLHJxjpA3P9MI9zfq3fIa+XP/wuVHZOh0vEYSNrIuQ7rhRZ4CKCAxn
         RlZhZlZCuvSKYGPQ79f02h83QtFAGhHZt67fQ+uhRnai5m89EL+KKSGtJyvLpgzipfLp
         W+4l+tfr4YPRH3qPromV62+SGhiLg7AditRh7/uEil0AV7c7iJwIx60k7pQa46vQJggr
         ui5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607366; x=1797212166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kHN/2mSyJLVzMG4IiCrQSn1f2cnCCP3IrwJXrvsgJlc=;
        b=HmebubKeWlJfacKThJaw49ow0EhRdbwZX4v1U/0ikhpp+kTqyijfi+uW83gFUfnX9x
         AKbwR/ihVQfbUHnw0ZSWP/xl0r15S6h9v3I8gA4vqnGQpz3mAdzfBgM+5hw2PN4u69Lf
         43ixvl7Hd0E0gJ2gWZnIqq9X7f9Fq0qm6h3m2S7FB/2TLqlG+he+yfpgJQpOWB5K0lIp
         m39un0B9cM8e5T3KNA6mY6DlHf5NNaKidSxWWYwGTKRJS1e99mfosfPfTb7yjC8qRr2A
         bb+BVQ1to4CGGhEirmZ59/Axb0g2i3fggtBWUxrW3DwfxN26lum/T/04OB+qm3+z8z9+
         Xa5A==
X-Forwarded-Encrypted: i=1; AL+hErHaHbHWuEzkCSSFRhOALK8OD8Ih/sNuQBHK01Ahr8skYuZzqiupWZvPi9Q6XG4V+rXzz37BY8W8J6DPmNhnrA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9zWnedcfrQa57cwIUbcTppBrz0lDLbzYoL3sv3lliB6QqxsKoW
	Mqlu15r4Cgmjob3xFgPMNYLKx0GXPQ7UYmBHv+1vC9Uqw3UbiN6k3bg2
X-Gm-Gg: AZFdTZdTtMIpcq8ejDBY0YZRaUMrhplTAnHEnVzjsz9Ea/tbmVNN31vgrN3MAIaHpc0
	qbrgWl9nTJPG5+TDHOv3Q2T0/zZ/lyWfayFSSg41aeNq8qmkcbsO+bvj+Hh6sjBll5f2x5AhrA9
	6OMBBh0g1IICo0LjJwCliPAy9W0gXLc9i89nxRiAVjogq0XvJEamGKYL1yHPeY/8MO8f823vReQ
	gxgATV9ksLyh5mpyylNMNhGqYhSzGlovVgDYrshqZlRfxfHxHH7MLlOTob+NicUnxDwkhYVLe9D
	Qw30wOaCObG7PefytgzdcNw6PRN56lhEihYS5pkFsTzw2tZG1Xp/4W064p+pS3QoS2OTsZMe2Qw
	eNeGIN4drTLv5CkEWQZkSpt4juQCExR+vtPzwNucch3rhHkCJsMaHOaqfAOM4TDpzWp3LAUbbbc
	k0+bLbhp9XXloC0GZgjQn+zuSzeQwNsnWG+f/1DXQzUGfDxJggTg8fp7jr5TKGjDDnbijTxQ8TT
	NC2k+zWppDR8aVcsgo0kPfUt6tPSKKdMk2JU0E/+hZVjmWzULkmQOU3I//cr6ShCf/KJp9s0Kxf
	gMio/bXALs2EjuHAlK9a4SOJGrMElpQFqO5AW5Yt06W500FE9MVY1rU5ZtFeelRaT4LJR6IoZXr
	5seUcy1NHdKLaDMCjcQ==
X-Received: by 2002:a05:600c:1da5:b0:4a6:4d6b:a840 with SMTP id 5b1f17b1804b1-4bbeb8c8ccdmr204398435e9.31.1796607366016;
        Sun, 06 Dec 2026 17:36:06 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:05 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 1/7] net: phy: mediatek: export __mtk_tr_write
Date: Mon,  7 Dec 2026 02:35:29 +0100
Message-ID: <20261207013537.329845-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173609_907219_132A0EC4 
X-CRM114-Status: GOOD (  10.09  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export __mtk_tr_write to directly write to debug register.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/mediatek/mtk-phy-lib.c | 5 +++--
 drivers/net/phy/mediatek/mtk.h         | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/mediatek/mtk-phy-lib.c b/drivers/net/phy/mediatek/mtk-phy-lib.c
index 4c4eca870bde..3e4fb899a85b 100644
--- a/drivers/net/phy/mediatek/mtk-phy-lib.c
+++ b/drivers/net/phy/mediatek/mtk-phy-lib.c
@@ -36,8 +36,8 @@ static void __mtk_tr_read(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		*tr_high, *tr_low);
 }
 
-static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-			   u8 data_addr, u32 tr_data)
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data)
 {
 	__phy_write(phydev, 0x11, tr_data & 0xffff);
 	__phy_write(phydev, 0x12, tr_data >> 16);
@@ -45,6 +45,7 @@ static void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		tr_data >> 16, tr_data & 0xffff);
 	__mtk_tr_access(phydev, false, ch_addr, node_addr, data_addr);
 }
+EXPORT_SYMBOL_GPL(__mtk_tr_write);
 
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set)
diff --git a/drivers/net/phy/mediatek/mtk.h b/drivers/net/phy/mediatek/mtk.h
index 79e09727b81b..3565e39b96a8 100644
--- a/drivers/net/phy/mediatek/mtk.h
+++ b/drivers/net/phy/mediatek/mtk.h
@@ -72,6 +72,8 @@ struct mtk_socphy_priv {
 	unsigned long		led_state;
 };
 
+void __mtk_tr_write(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
+		    u8 data_addr, u32 tr_data);
 void __mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
 		     u8 data_addr, u32 mask, u32 set);
 void mtk_tr_modify(struct phy_device *phydev, u8 ch_addr, u8 node_addr,
-- 
2.55.0


