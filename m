Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27507606A685
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 04:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zaFEdxeh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciAqvWEG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TmrOdMsNgSCg7OY19Di0euYtOLWBu9tXsQsTqJo0Bns=; b=zaFEdxehTK8ZWD
	iu4tmp1Myga2LPlEnjXNI1CX2zj7Ko3j2lyIJSvnOn36Y61gqTppj1Qo1AI/lNImVjAwUrvKGXWDc
	gSYfnbuOJctQ5qkog1SCcEeylUjo4uVFE4hzDjjSzLyxvB2cQrzgibi37Md0X0MPnseIeWgJ5AnPL
	e6hOd5eKmKrnvK32lJFZgK8ByWeskRNC9lqg8TR6UwUgV8ifCbufrqwEDN2rX3vjEWFVLbhmmay99
	T3YqcvrJ4frj5qf+NdpfeNkflM/VbSwZ/A2z0w8+QM3v9GeMijw8Pyctk7u/JHv/jG94bhn1Frkuu
	xFrDHuX2Ifm1BrI4Xajw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi29F-00000001YSr-3OiN;
	Mon, 28 Dec 2026 04:15:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi29E-00000001YSF-1JYo
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 04:15:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7DF88600E7;
	Mon, 28 Dec 2026 04:15:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798431347;
	b=RIHcwTV07EB+0e0HvbOZs2vqGEnhb6QdwgzZt5RsRymMf4yMAysbJr81khJ79LtyPdpg
	 ty97CEXdS7TipOYREd8wZkCxXyG8o091+6apz1r/6l9IN29tA0MUls5IC9dkx7SQeakFE
	 bLwc8iUNck2x7X3ja05i9jeuey8FjNCFPBu5p/uXTSLFcH4h1F+0eGAS3MJLE6ntDve3t
	 ulOK/IYcy2xWXpNQbURka4OnPKHccJUvtRMGP5xVQmkSt1/OYA/LJDyBA1vC6m2x+ORm7
	 +MCsyoLbiR6aURXjxLkVkyjIST3QHg7TFAN1LFj6SHzxXrWp/yR9qmuNd2mUsUxUCsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798431347;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TmrOdMsNgSCg7OY19Di0euYtOLWBu9tXsQsTqJo0Bns=;
	b=gVtWfC2BeLDJ4KdFK5Y+BJ5ux2yIWYfwyDGjFFcagmhfkwt8Uv3ONHfkL+JLPdFqFUb+
	 UvV7S0zWYiLeZ5d6cR7y/oNEEPAdj34UaYPjaxssSU7g4WtH+44l8o4yNiOYp+v7lZap9
	 ksP1T5g9BLxUPNJtYV/2S5QEvJrcrjqfHOAZ8rCRgSvJH8VCWeYPIuQp/dqs5jNOS9m5j
	 HJPGa4CduIZeHcdUmaKj6le8RmsDJI+Ulyx2zHchU8THyXBH6tNvKXU4kWNVzXjfT0saM
	 6PU7VHtpBd+8UBaaiawqzF9k6dF//Im0k4aspEcokr4ob59VXwl6CIwzIZAbi5asadg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 560B31F000DD;
	Mon, 28 Dec 2026 04:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798431347;
	bh=TmrOdMsNgSCg7OY19Di0euYtOLWBu9tXsQsTqJo0Bns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ciAqvWEGHfBeb8AVtcu8AsOsM0shE0j3Wn1njddNJidrAj9i6DHyqhU2tx5yH19C2
	 0Kd4pjMHvjaRP8c4IIHbs+GXRO0CO8z0z/RmSG9BkHV1b5mqJQSZokzIkV+m30ziUk
	 yQZkfn/K2fJzZR4u+Csv0HrLMwKirm+bwglJg328XvglIzQc/94J8cy1wR8qaizQf7
	 caQnXEX+/ZJaSywxR3GmzcA4irAVGX2EcXW53UDfcIDgYSRNqddwBCIYpJqn9lvmWH
	 7EgCC1duiHuWoQ4zMxMdo9KPsa8pGI1aklvSrgbTOSiu9ENQqypfPXfIddQkkQFMSE
	 8GO+HlI1ByLCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7C5D5827F;
	Mon, 28 Dec 2026 04:15:45 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 05:15:37 +0100
Subject: [PATCH mt76 3/3] wifi: mt76: mt7996: register a LED classdev for
 every band
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mt7996-leds-v1-3-7d7a60b68ab3@gmail.com>
References: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
In-Reply-To: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Petr Wozniak <petr.wozniak@gmail.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798431344; l=2474;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=ikLHZpXLIZkjjYrz0JSboDtjvgZ8W+FhT+MDezt+b8o=;
 b=ipJrGHKeuZGg/hDCxLoRQ3abOb2AZS0/bDG1S+K/BURaYKhgIys8cGFsHhbmJn3FMavd1N7yj
 Skgtrx1KYg0DcAsopOEcQpUY4j9bRjqtYq+W+mt0tkM2dhRGaRMHvIZ
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: achterin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Wozniak <petr.wozniak@gmail.com>

The per-band LED callbacks (brightness_set/blink_set) were only assigned
to the primary PHY (dev->mphy) in mt7996_init_wiphy(). The 5/6 GHz bands
are brought up later through mt7996_register_phy() ->
mt7996_init_wiphy_band(), which never set those callbacks, so
mt76_led_init() bailed out early for them and only the 2.4 GHz LED was
ever registered.

The hardware path is already per band: mt7996_led_set_config() indexes
MT_LED_EN()/MT_LED_CTRL()/MT_LED_TX_BLINK() by mphy->band_idx, so per-band
hardware TX-blink works as soon as the classdev exists.

Move the callback assignment into mt7996_init_wiphy_band(), which runs for
every band, so a LED classdev is registered for each band.

Signed-off-by: Petr Wozniak <petr.wozniak@gmail.com>
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/init.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index cb23c684f..4984efecd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -522,6 +522,18 @@ mt7996_init_wiphy_band(struct ieee80211_hw *hw, struct mt7996_phy *phy)
 	mt7996_set_stream_vht_txbf_caps(phy);
 	mt7996_set_stream_he_eht_caps(phy);
 	mt7996_init_txpower(phy);
+
+	/* Register a LED classdev for every band, not just the primary one.
+	 * Under single-wiphy MLO the 5/6 GHz bands are brought up through
+	 * mt7996_register_phy(); without these callbacks mt76_led_init() skips
+	 * them and only the 2.4 GHz LED is exposed. The hardware TX-blink path
+	 * is already indexed by band_idx, so per-band blink works once the
+	 * classdev exists.
+	 */
+	if (IS_ENABLED(CONFIG_MT76_LEDS)) {
+		phy->mt76->leds.cdev.brightness_set = mt7996_led_set_brightness;
+		phy->mt76->leds.cdev.blink_set = mt7996_led_set_blink;
+	}
 }
 
 static void
@@ -598,12 +610,6 @@ mt7996_init_wiphy(struct ieee80211_hw *hw, struct mtk_wed_device *wed)
 	hw->max_tx_fragments = 4;
 	wiphy->txq_memory_limit = 32 << 20; /* 32 MiB */
 
-	/* init led callbacks */
-	if (IS_ENABLED(CONFIG_MT76_LEDS)) {
-		dev->mphy.leds.cdev.brightness_set = mt7996_led_set_brightness;
-		dev->mphy.leds.cdev.blink_set = mt7996_led_set_blink;
-	}
-
 	wiphy->max_scan_ssids = 4;
 	wiphy->max_scan_ie_len = IEEE80211_MAX_DATA_LEN;
 

-- 
2.56.1



