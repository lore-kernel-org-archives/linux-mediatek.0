Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A71D606A684
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 20:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q4JnNpcb;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=TOzIPnjq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mvOqNqCdoFjDSFaloYldr19X67obemiC/QwGEAJ/vbw=; b=Q4JnNpcbj1nQSQocBRIW6aC4o2
	gjcE2R/Vblv1flEsM2DCFL9BfKhtCvomWIL97vBoFoXRvvcZ7XHkTDEJjXPwlm2neyRCpDZojMcBo
	VPGsp+wIJ0DvK1IfmbxFtcSAC6jlEsMhTDb+A1CD36IDuP1m8lmg/Z6wuXkcwCilCQ22jjFfjwEhn
	sXnIDQFS1MXybp67baZ6oDVvJyC4FGa6uHjJTtNQYr89CvfLwZMDY+rcn7rH6GI4QIFO9EuP+ylp+
	n5HA0HQ2EKrIMK2mu25MDmA0tLjHIF+maoIstQH4hOTsUBAuwuUYZ38uTq6CoSEfTUl0X8cvATKuy
	U360YuLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN2t-00000000WSY-3B7E;
	Thu, 31 Dec 2026 20:46:47 +0000
Received: from out-86.mta0.migadu.com ([2001:41d0:1004:224b::56])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjN2r-00000000WS6-394X
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 20:46:47 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=gztUuUV6A2bEU8NGqjd1BqzUrJhPx4OLawdwIRGazUM=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798750003; v=1; x=1799354803;
 b=TOzIPnjq8ZP9WO2Db1rSZUkr9iqQJ61B3Iy4pFS2iyugMVu/0KRens3lRxvBdqNxE21CVtEF
 lIttVIY+XWAy/p/cPJC6RAcTe5OEVEaXl7J0c2mAU37e/3aoqAN+gmtF8Q+NakouG6UZVIqxU6b
 ac6Q3V7Cyw9b9ttRPDiZIuZfYHSCffG3FlbBg07zureu4WsAbOpT5V+BfSQWMTAZ1/5e7pD2Aci
 JrKFhzKpSFLnu7Aj+Dp0FjGSoex3zEc7fZ52LAEDVx3SmUBUMYOKrHPPu4nF9hDqwSLLrQliSSw
 PsCcEd4Cud0Qw0X1JI7PNGEu4e4bENVwt0gC4rkIgMBIg==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5e562414e2567f0c;
	Thu, 31 Dec 2026 20:46:43 +0000
X-Mizu-Trace-ID: 5e562414e2567f0c
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com
Cc: shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	albecken@mtu.edu,
	martin@rfdeck.de,
	rob@blue-wave.net,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76] wifi: mt76: connac: set a retry limit so injected rates are used
Date: Thu, 31 Dec 2026 13:46:38 -0700
Message-ID: <20261231204638.29502-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_124646_204873_213CD0F8 
X-CRM114-Status: GOOD (  11.07  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Legacy rates on injected frames are ignored, and so is any rate on an
injected unicast data frame. Both are only used when the frame has a retry
count, which mac80211 caps at the driver's retry limit. mt7915 and mt7921
never set that limit, so the count is always zero.

Set it to one, as mt76x02 does.

Fixes: 3ac989084414 ("wifi: mt76: connac: honour an injected legacy rate")
Fixes: 77ecf4cdb32e ("wifi: mt76: connac: send an injected unicast frame at its injected rate")
Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
Tested on an MT7921AU at USB 2.0 and 3.0, and on an MT7922 PCIe card.
Before, legacy rates all went out at 1 or 6 Mbit/s and nothing heard the
unicast data frames on 5 GHz. Now both go out as asked, and normal traffic
is just as fast.

I don't have an mt7915, so that half is only build tested.

The count check is worth keeping. It also keeps out test mode frames that
carry no rate, which I had missed.

This works with or without Rob's patch from today.

Thanks for taking the series!

 drivers/net/wireless/mediatek/mt76/mt7915/init.c | 1 +
 drivers/net/wireless/mediatek/mt76/mt7921/init.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/init.c b/drivers/net/wireless/mediatek/mt76/mt7915/init.c
index 4b3bf2648d3d..8476e7dbef24 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/init.c
@@ -409,6 +409,7 @@ mt7915_init_wiphy(struct mt7915_phy *phy)
 	struct mt7915_dev *dev = phy->dev;
 
 	hw->queues = 4;
+	hw->max_rate_tries = 1;
 	hw->max_rx_aggregation_subframes = IEEE80211_MAX_AMPDU_BUF_HE;
 	hw->max_tx_aggregation_subframes = IEEE80211_MAX_AMPDU_BUF_HE;
 	hw->netdev_features = NETIF_F_RXCSUM;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
index 0c3d2f13df7f..df9186417ab2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -258,6 +258,7 @@ int mt7921_register_device(struct mt792x_dev *dev)
 	if (ret)
 		return ret;
 
+	hw->max_rate_tries = 1;
 	ret = mt792x_init_wiphy(hw);
 	if (ret)
 		return ret;

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.56.1


