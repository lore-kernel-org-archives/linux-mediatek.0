Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267F7606A684
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 04:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U65NjQGz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUfKFqA/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yfu50ghs2XzxEGDNTGVB2E3Du7ijIpsKQu7UrFHk9dU=; b=U65NjQGzFpoYKF6swEeowHVRwn
	gqvTmVebvL6RNyebx0c8eMFW060v8ErQeqIo3uDzRdeBoW62VUlgwu/UwJcSHHvL1WEuQHwejF/Tg
	aMk5Uj0Ritkw2mbCX0agtenjlCLyge3i72rRi3j1IAFlw0CMJnjFD8TKqCKSDcLXFxVZaxFA18PH8
	0/JYSbx/GnAU3Sv47ZU1blA/4BbLACqqjG6Kg/4eIahHij2VWy+Q7ze0q3AHsT2HQxhRbbA2kCfdR
	Nd+Ljh62dDEicLnpG+8FGVDOqI4EceojnXUuWv+kJjuYg2emoudxY54erebrMRhPCY5PXqZO7LZKB
	F8NXPihA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi29F-00000001YSj-2yZK;
	Mon, 28 Dec 2026 04:15:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi29E-00000001YSD-0JbO
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 04:15:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 032DE441B9;
	Mon, 28 Dec 2026 04:15:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798431346;
	b=izNbfSu/TXJU3ya0fdoyo5woil3zRGGS/svkG2RGVx7s/oji3MMV15DoS9jwOUMNdld3
	 34F8oGSnYfbGqgPqrNaBurd29TFIrAGgfPx/Wdcgj/rTq9FjFwIyZ0I1K69SJGYhrD/LX
	 SihQWMstphiV4iuQbwt2qEsZcsa0fVsP3sYBpeME/NFtQ5o8eo9ZllLI2hSy3+zFBEyU9
	 1nAicBhUsRFnCOTcIA7EwveV77jy1UDlN3OXwH0dTb3z6EPei0okLpCLvWTp1WABABvq1
	 HSMLpRlf3obdflJKZhRP1Tcu17jjTWBGeAJvFqQjES0Pihjf6aBTS1KRXIWpXCUmq5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798431346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yfu50ghs2XzxEGDNTGVB2E3Du7ijIpsKQu7UrFHk9dU=;
	b=Elz1YIDlEoaXqA3fXHRFc/nsm5BT9uUH8z/Ujigr8QITtyr/d1TIenp3EZ7fBSun/IxR
	 PJ49IdLxF2f5ywetpknscdAVwEpZWWV7RZuhmI6/Mg6EiIdgYLoERD+BlCZ8S5a4PZdM+
	 QnBNg3suqliUDgJd7jsjo3Zs6TYz7cmiHdCfyFVlJvlqVkfwUpL08Rnak7DY2bLQCIGJb
	 TPBUNkmn6GKjx9NAGDy4I0Wguv9tEXP1eRuZ1PCWOsTq9N00H5H7BsaVQ9kS8XlmJuWRO
	 91YsTh05oXu8ecx1tC8gt4TgKQ5H5H4LyFBuDgbq6+aoE6e7B30huLnSBvHbpZIqPZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 164BE1F000DA;
	Mon, 28 Dec 2026 04:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798431346;
	bh=yfu50ghs2XzxEGDNTGVB2E3Du7ijIpsKQu7UrFHk9dU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cUfKFqA/sxJcGAO569gFoglSlqhQPYYxd1aALRV94njGuhLqk4M6vP/bDbVdfVm5Y
	 yQw8Bv7KnrxbY1h5GkqkAhV0Q5Bgub7wdOsJXqFrw8xbbaooICo+ekWxQL1w3DzD11
	 P8PwYzb5uP06y7XEuDUMxtJFhzo0qtG9JoheV0MUJyqxW7LPZf7Lpu+oUzuuGqOqkC
	 IZDs4e4/uEY9Rc6ABRNgBUo2acMbggygn3O703GM3Dex4SibHIforPat8Zd9vxta3h
	 5PiY9lD+YXcSXzppiJ7neBt9fEZJ3k+x/tgGLi+LkQSvD790i13IHKB6FbjBbuvxFa
	 NStTBuzbSGFwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97BBF5827B;
	Mon, 28 Dec 2026 04:15:45 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 05:15:36 +0100
Subject: [PATCH mt76 2/3] wifi: mt76: register the LEDs of all bands
 sharing a wiphy together
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-b4-mt7996-leds-v1-2-7d7a60b68ab3@gmail.com>
References: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
In-Reply-To: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Petr Wozniak <petr.wozniak@gmail.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798431344; l=5232;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=m06uN8xRaF4p1j+9uJVG8GxugkA+9EXFyREgFP4453E=;
 b=xXc3+nwbKn1DZ4gZrdKz0S/DHOqMDZKFh7SO9497ozPwJa3ijGfbKjCmzWKQrsvCLRlQYI/zF
 o3oKJFC5erlCjDKrZvRVf7s/pbiP+dFg9ORd6Vq1Fr38Gx1WE/dIzXl
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Content-Transfer-Encoding: 7bit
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

From: Christoph Krapp <achterin@gmail.com>

mt76_register_phy() registers an LED for every phy with LED callbacks. This
does not work for the additional phys of a device whose bands share one
ieee80211_hw, such as mt7996:

- mac80211 supports only one throughput trigger per hw and warns when it
  is created again.
- All LEDs get the same name. As these phys are registered before the
  primary one, the LED of the first band is the one that gets renamed.
- led-active-low is only applied to the primary phy.
- Nothing unregisters these LEDs before their memory is freed, neither when
  the driver is unloaded nor when the probe fails.

This currently has no effect, because mt7996 sets the LED callbacks of the
primary phy only.

Register the LEDs of all phys sharing the hw in mt76_register_device(),
starting with the primary one, and unregister them together. Let them share
the trigger and led-active-low, and add the band index to the names of the
additional LEDs, e.g. mt76-phy0.1. Phys with their own hw are handled as
before.

Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mac80211.c | 73 +++++++++++++++++++++------
 1 file changed, 57 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 3fe055cae..c34b24cae 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -201,6 +201,14 @@ static bool mt76_led_has_ops(struct mt76_phy *phy)
 	       cdev->blink_set;
 }
 
+static const char *mt76_led_create_trigger(struct ieee80211_hw *hw)
+{
+	return ieee80211_create_tpt_led_trigger(hw,
+						IEEE80211_TPT_LEDTRIG_FL_RADIO,
+						mt76_tpt_blink,
+						ARRAY_SIZE(mt76_tpt_blink));
+}
+
 static int mt76_led_init(struct mt76_phy *phy)
 {
 	struct mt76_dev *dev = phy->dev;
@@ -232,15 +240,20 @@ static int mt76_led_init(struct mt76_phy *phy)
 		of_node_put(np);
 	}
 
-	snprintf(phy->leds.name, sizeof(phy->leds.name), "mt76-%s",
-		 wiphy_name(hw->wiphy));
+	if ((void *)phy != hw->priv) {
+		/* mac80211 supports only one throughput trigger per hw */
+		snprintf(phy->leds.name, sizeof(phy->leds.name), "mt76-%s.%u",
+			 wiphy_name(hw->wiphy), phy->band_idx);
+		phy->leds.cdev.default_trigger =
+			dev->phy.leds.cdev.default_trigger;
+		phy->leds.al = dev->phy.leds.al;
+	} else {
+		snprintf(phy->leds.name, sizeof(phy->leds.name), "mt76-%s",
+			 wiphy_name(hw->wiphy));
+		phy->leds.cdev.default_trigger = mt76_led_create_trigger(hw);
+	}
 
 	phy->leds.cdev.name = phy->leds.name;
-	phy->leds.cdev.default_trigger =
-		ieee80211_create_tpt_led_trigger(hw,
-					IEEE80211_TPT_LEDTRIG_FL_RADIO,
-					mt76_tpt_blink,
-					ARRAY_SIZE(mt76_tpt_blink));
 
 	dev_info(dev->dev,
 		"registering led '%s'\n", phy->leds.name);
@@ -256,6 +269,34 @@ static void mt76_led_cleanup(struct mt76_phy *phy)
 	led_classdev_unregister(&phy->leds.cdev);
 }
 
+static void mt76_led_cleanup_device(struct mt76_dev *dev)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dev->phys); i++)
+		if (dev->phys[i] && dev->phys[i]->hw == dev->hw)
+			mt76_led_cleanup(dev->phys[i]);
+}
+
+/* Register the LEDs of all phys that share the hw of the primary phy */
+static int mt76_led_init_device(struct mt76_dev *dev)
+{
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(dev->phys); i++) {
+		if (!dev->phys[i] || dev->phys[i]->hw != dev->hw)
+			continue;
+
+		ret = mt76_led_init(dev->phys[i]);
+		if (ret) {
+			mt76_led_cleanup_device(dev);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
 static void mt76_init_stream_cap(struct mt76_phy *phy,
 				 struct ieee80211_supported_band *sband,
 				 bool vht)
@@ -583,18 +624,18 @@ int mt76_register_phy(struct mt76_phy *phy, bool vht,
 			return ret;
 	}
 
-	if (IS_ENABLED(CONFIG_MT76_LEDS)) {
-		ret = mt76_led_init(phy);
-		if (ret)
-			return ret;
-	}
-
 	wiphy_read_of_freq_limits(phy->hw->wiphy);
 	mt76_check_sband(phy, &phy->sband_2g, NL80211_BAND_2GHZ);
 	mt76_check_sband(phy, &phy->sband_5g, NL80211_BAND_5GHZ);
 	mt76_check_sband(phy, &phy->sband_6g, NL80211_BAND_6GHZ);
 
 	if ((void *)phy == phy->hw->priv) {
+		if (IS_ENABLED(CONFIG_MT76_LEDS)) {
+			ret = mt76_led_init(phy);
+			if (ret)
+				return ret;
+		}
+
 		ret = ieee80211_register_hw(phy->hw);
 		if (ret) {
 			if (IS_ENABLED(CONFIG_MT76_LEDS))
@@ -851,7 +892,7 @@ int mt76_register_device(struct mt76_dev *dev, bool vht,
 	}
 
 	if (IS_ENABLED(CONFIG_MT76_LEDS)) {
-		ret = mt76_led_init(phy);
+		ret = mt76_led_init_device(dev);
 		if (ret)
 			return ret;
 	}
@@ -859,7 +900,7 @@ int mt76_register_device(struct mt76_dev *dev, bool vht,
 	ret = ieee80211_register_hw(hw);
 	if (ret) {
 		if (IS_ENABLED(CONFIG_MT76_LEDS))
-			mt76_led_cleanup(phy);
+			mt76_led_cleanup_device(dev);
 		return ret;
 	}
 
@@ -879,7 +920,7 @@ void mt76_unregister_device(struct mt76_dev *dev)
 		return;
 
 	if (IS_ENABLED(CONFIG_MT76_LEDS))
-		mt76_led_cleanup(&dev->phy);
+		mt76_led_cleanup_device(dev);
 	mt76_tx_status_check(dev, true);
 	mt76_wcid_cleanup(dev, &dev->global_wcid);
 	ieee80211_unregister_hw(hw);

-- 
2.56.1



