Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFAD606A322
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 20:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G7uiIVMv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AEqrMgke
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CiQKo1Lyyvi7tfJdi+xkBStneymU9UBsHrr6M+qSKaY=; b=G7uiIVMvFqLv1uYixZvxuv8Ivs
	9TLKExEgQnnaRTOR8oRFc8ybY1qftcOp94OkilNH7fNuqUmWGLDgmLp00fe8TY53S7+vbSzd+Wlwd
	DoGjLNbG+74qmsKMFMYM9w8vBFWj5hwBvh2pt2lwkb8sJQxFjLHeI2pB+ndcKfdhoCGVpoXNhpKK7
	ouXiWm9iTpS3YFVgYss0NoO6DdvmFvT+qke7/imzKZkj8PEGcEq/z2wy59U3zxvokl9E0mD8K0UyN
	dSC6CSGMu7jw/bVG4QNVZC2x+hASUiZ3Ps/FlGIucFk7Ff0Vz04y9p2nY3L1STyH7T/+b4kRxFLXs
	91THpU1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZwc8-00000002sds-2xJP;
	Sat, 05 Dec 2026 20:44:12 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZwc5-00000002sdH-3GfB
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 20:44:11 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1208211f8f.0
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 12:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503447; x=1797108247; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CiQKo1Lyyvi7tfJdi+xkBStneymU9UBsHrr6M+qSKaY=;
        b=AEqrMgkeQyyjL1o5eO4n79YgzB58C13N9ujzbM2BYjGpJJ0gniBQwaAgEP1sAD+MLA
         QwGHMgTKToowL1C4jEddKB5ypE+xaGOsvn3sERBPRPaR14FGwF1fUcxqbFPsVakHTqks
         +lTTeRkwRMkC576tMlr5NUsYhjU3OMIN+YRAjLCfTYPb0QkCkMIW4NuddKpBD1kQczLZ
         D3hJiICkZ8RztUCRk1k6SSVKTqv/qeGTdM8foYGiaobxTSSJk6D7cHQzPSVpDQkQdVpB
         enZGWIuL8039j1Sdc9MJwCi47v/i0/dQYzsvI1I+dbTYNTkntgWF1HoOZctTBtdwDIeD
         SIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503447; x=1797108247;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CiQKo1Lyyvi7tfJdi+xkBStneymU9UBsHrr6M+qSKaY=;
        b=DPin8MZG8RX2po7mSk+zW+gjxaniHcY3QU/tdoIeBpZF20v3FKtdyzPVtUe00mpP7O
         r+lHdBJDQRzmkQKVIkwdK9p9ewiiJd3xOIh1y+q2N7hlID0ffSI6TrNe6fy86FV4OFo0
         GjBK4NAsV7hqo+26DoATkU5jEDyPZKaUMLFrKXPEHGO2U0TT5BFHw+NVg/Pgz0AfLPeY
         q/fEgdCo9V7YV2mQ+3QWdKqKBuDojDRmkG0QUZQUV9e9BsKD5MrR3JtdPA739bc63SqH
         weZwzfLvW5/S/HsssVM1AuXhekXGMUy3uVe+mBGOG+TpGJplJFqnSn1kl40XvSvAgzLn
         k8Og==
X-Forwarded-Encrypted: i=1; AL+hErGYKsvk0PZzTi/IPo67HsIAodpyTXlkVN+8+yAvTbH14ZLV070v/XmQG9nDxTQ0vmf1eVE3vbPWp/n3heZwNw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHNCtnTfmXJ1jTuBUauHsRDqLNpPI3i9Nv8Xa4JaID6yv9sZiyf
	0hp03lDF53kd5yAO5GE60XlqsuzPrsyOZRvTxfW1twfAKgRvD8i67HhBXO1boPtDOsE=
X-Gm-Gg: AZFdTZfGsWs6Sdlh87jZZzSxR5wgD4ol5XDNU3XJEb4UqupM8yoUHxZADawEJL2gCq/
	So4g0par6mP3JlPGzChWOtFl1ydUWUxelByWlY/j47MUCDPwxw9YJj1zrmAnsffeP/SCGbYKXE0
	5wo+IsZuBVhldRpWxmxUbnTWJ/jDxU1aKavy9ZSeCFZ7ApJCXDrhh0MAOV+e8k4eWSY3+BK36p3
	vW/esrf7zOaS47itnf6M0JzJHJr8L5Jv5Gm+FYSyziX89daESMrEFLksbY3hBqMZnEXfVQCR6rb
	UtGFnml7GDIue+e3LaMZh6hTkTOLvDkuPt/8cSO8JTnd07gDN8ppCMadqYt4ehn5DQgsI2RoCN3
	v7zSIFrzT7ZUrMp9AbkbCdIaMN1TCuO/fY6jlshs5KjVYcYv3vbx4DgZE025BPMDeOtlBPptclA
	UxvE2XHbJm9Y5Ceo3113xUNIsgei6xcSDAjcfk5IwbLTURXW/4c7Xgj6vzjLT1awQqXU7m2Tywz
	rJ6Wk1oicrETkvmYrUxt6Qeh3SdrQ827m9AsJZtoHm22LQbjqeuGpptsRPVDENyu67RrO91gU7r
	vgRZJTMAPPZ6QtpIFcR7IMHBWNc=
X-Received: by 2002:a05:6000:25c2:b0:4d1:41c0:23ad with SMTP id ffacd0b85a97d-4d1ea4b3934mr14077894f8f.24.1796503447069;
        Sat, 05 Dec 2026 12:44:07 -0800 (PST)
Received: from stargate ([2a04:6ec0:243:2560:fc9a:eebf:118a:6197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm13400736f8f.29.2026.12.05.12.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 12:44:06 -0800 (PST)
From: =?UTF-8?q?Sebastian=20M=C3=BCller?= <thxgiving@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com,
	shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	linux-mediatek@lists.infradead.org,
	=?UTF-8?q?Sebastian=20M=C3=BCller?= <thxgiving@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: register LEDs for the other bands
Date: Sat,  5 Dec 2026 21:44:04 +0100
Message-ID: <20261205204404.3717178-1-thxgiving@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_124409_874478_92481C02 
X-CRM114-Status: GOOD (  18.91  )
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

The LED controller of MT7996 has one channel per band
(MT_LED_CTRL(band), MT_LED_EN(band), MT_LED_TX_BLINK(band)), and
boards like the Banana Pi BE14 card wire one LED per band.
Since the switch to a single multi-radio wiphy only band0 gets a LED
class device (mt76-phyN). The LEDs of band1 and band2 keep the
firmware default and cannot be controlled.

Move the register programming of mt7996_led_set_config() into
__mt7996_led_set_config(dev, band, ...) and register one LED class
device for each additional band, named after its frequency band
(mt76-phyN-5g, mt76-phyN-6g). They use the throughput trigger of the
wiphy by default and can be controlled from userspace like the band0
LED.

Tested on a Banana Pi BPI-R4 with the BE14 (MT7996) card, on the
mt76 version of OpenWrt 25.12: each of the three LEDs
(2.4/5/6 GHz) can be switched individually.

Signed-off-by: Sebastian Müller <thxgiving@gmail.com>
---
 mt7996/init.c   | 124 +++++++++++++++++++++++++++++++++++++++++-------
 mt7996/mt7996.h |   9 ++++
 2 files changed, 116 insertions(+), 17 deletions(-)

diff --git a/mt7996/init.c b/mt7996/init.c
index 4638bbc..8bf38b3 100644
--- a/mt7996/init.c
+++ b/mt7996/init.c
@@ -288,26 +288,21 @@ static int mt7996_thermal_init(struct mt7996_phy *phy)
 	return 0;
 }
 
-static void mt7996_led_set_config(struct led_classdev *led_cdev,
-				  u8 delay_on, u8 delay_off)
+static void __mt7996_led_set_config(struct mt7996_dev *dev, u8 band,
+				    bool al, u8 delay_on, u8 delay_off)
 {
-	struct mt7996_dev *dev;
-	struct mt76_phy *mphy;
 	u32 val;
 
-	mphy = container_of(led_cdev, struct mt76_phy, leds.cdev);
-	dev = container_of(mphy->dev, struct mt7996_dev, mt76);
-
 	/* select TX blink mode, 2: only data frames */
-	mt76_rmw_field(dev, MT_TMAC_TCR0(mphy->band_idx), MT_TMAC_TCR0_TX_BLINK, 2);
+	mt76_rmw_field(dev, MT_TMAC_TCR0(band), MT_TMAC_TCR0_TX_BLINK, 2);
 
 	/* enable LED */
-	mt76_wr(dev, MT_LED_EN(mphy->band_idx), 1);
+	mt76_wr(dev, MT_LED_EN(band), 1);
 
 	/* set LED Tx blink on/off time */
 	val = FIELD_PREP(MT_LED_TX_BLINK_ON_MASK, delay_on) |
 	      FIELD_PREP(MT_LED_TX_BLINK_OFF_MASK, delay_off);
-	mt76_wr(dev, MT_LED_TX_BLINK(mphy->band_idx), val);
+	mt76_wr(dev, MT_LED_TX_BLINK(band), val);
 
 	/* turn LED off */
 	if (delay_off == 0xff && delay_on == 0x0) {
@@ -315,26 +310,39 @@ static void mt7996_led_set_config(struct led_classdev *led_cdev,
 	} else {
 		/* control LED */
 		val = MT_LED_CTRL_BLINK_MODE | MT_LED_CTRL_KICK;
-		if (mphy->band_idx == MT_BAND1)
+		if (band == MT_BAND1)
 			val |= MT_LED_CTRL_BLINK_BAND_SEL;
 	}
 
-	if (mphy->leds.al)
+	if (al)
 		val |= MT_LED_CTRL_POLARITY;
 
-	mt76_wr(dev, MT_LED_CTRL(mphy->band_idx), val);
-	mt76_clear(dev, MT_LED_CTRL(mphy->band_idx), MT_LED_CTRL_KICK);
+	mt76_wr(dev, MT_LED_CTRL(band), val);
+	mt76_clear(dev, MT_LED_CTRL(band), MT_LED_CTRL_KICK);
+}
+
+static void mt7996_led_set_config(struct led_classdev *led_cdev,
+				  u8 delay_on, u8 delay_off)
+{
+	struct mt7996_dev *dev;
+	struct mt76_phy *mphy;
+
+	mphy = container_of(led_cdev, struct mt76_phy, leds.cdev);
+	dev = container_of(mphy->dev, struct mt7996_dev, mt76);
+
+	__mt7996_led_set_config(dev, mphy->band_idx, mphy->leds.al,
+				delay_on, delay_off);
 }
 
+#define HW_TICK		10
+#define TO_HW_TICK(_t)	(((_t) > HW_TICK) ? ((_t) / HW_TICK) : HW_TICK)
+
 static int mt7996_led_set_blink(struct led_classdev *led_cdev,
 				unsigned long *delay_on,
 				unsigned long *delay_off)
 {
 	u16 delta_on = 0, delta_off = 0;
 
-#define HW_TICK		10
-#define TO_HW_TICK(_t)	(((_t) > HW_TICK) ? ((_t) / HW_TICK) : HW_TICK)
-
 	if (*delay_on)
 		delta_on = TO_HW_TICK(*delay_on);
 	if (*delay_off)
@@ -354,6 +362,85 @@ static void mt7996_led_set_brightness(struct led_classdev *led_cdev,
 		mt7996_led_set_config(led_cdev, 0xff, 0);
 }
 
+static int mt7996_band_led_set_blink(struct led_classdev *led_cdev,
+				     unsigned long *delay_on,
+				     unsigned long *delay_off)
+{
+	struct mt7996_band_led *led =
+		container_of(led_cdev, struct mt7996_band_led, cdev);
+	u16 delta_on = 0, delta_off = 0;
+
+	if (*delay_on)
+		delta_on = TO_HW_TICK(*delay_on);
+	if (*delay_off)
+		delta_off = TO_HW_TICK(*delay_off);
+
+	__mt7996_led_set_config(led->dev, led->band, led->dev->mphy.leds.al,
+				delta_on, delta_off);
+
+	return 0;
+}
+
+static void mt7996_band_led_set_brightness(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
+{
+	struct mt7996_band_led *led =
+		container_of(led_cdev, struct mt7996_band_led, cdev);
+	bool al = led->dev->mphy.leds.al;
+
+	if (!brightness)
+		__mt7996_led_set_config(led->dev, led->band, al, 0, 0xff);
+	else
+		__mt7996_led_set_config(led->dev, led->band, al, 0xff, 0);
+}
+
+static void mt7996_band_leds_register(struct mt7996_dev *dev)
+{
+	int i;
+
+	if (!IS_ENABLED(CONFIG_MT76_LEDS) ||
+	    !dev->mphy.leds.cdev.brightness_set)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(dev->band_leds); i++) {
+		struct mt7996_band_led *led = &dev->band_leds[i];
+		struct mt7996_phy *phy = __mt7996_phy(dev, MT_BAND1 + i);
+		const char *sfx;
+
+		if (!phy)
+			continue;
+
+		if (phy->mt76->cap.has_6ghz)
+			sfx = "6g";
+		else if (phy->mt76->cap.has_5ghz)
+			sfx = "5g";
+		else
+			sfx = "2g";
+
+		led->dev = dev;
+		led->band = MT_BAND1 + i;
+		snprintf(led->name, sizeof(led->name), "%s-%s",
+			 dev->mphy.leds.name, sfx);
+		led->cdev.name = led->name;
+		led->cdev.brightness_set = mt7996_band_led_set_brightness;
+		led->cdev.blink_set = mt7996_band_led_set_blink;
+		led->cdev.default_trigger = dev->mphy.leds.cdev.default_trigger;
+
+		dev_info(dev->mt76.dev, "registering led '%s'\n", led->name);
+		if (led_classdev_register(dev->mt76.dev, &led->cdev))
+			led->cdev.dev = NULL;
+	}
+}
+
+static void mt7996_band_leds_unregister(struct mt7996_dev *dev)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dev->band_leds); i++)
+		if (dev->band_leds[i].cdev.dev)
+			led_classdev_unregister(&dev->band_leds[i].cdev);
+}
+
 static void __mt7996_init_txpower(struct mt7996_phy *phy,
 				  struct ieee80211_supported_band *sband)
 {
@@ -1817,6 +1904,8 @@ int mt7996_register_device(struct mt7996_dev *dev)
 	mt7996_for_each_phy(dev, phy)
 		mt7996_thermal_init(phy);
 
+	mt7996_band_leds_register(dev);
+
 	ieee80211_queue_work(mt76_hw(dev), &dev->init_work);
 
 	mt7996_set_hw_init_done(dev, true);
@@ -1850,6 +1939,7 @@ void mt7996_unregister_device(struct mt7996_dev *dev)
 	mt7996_unregister_phy(mt7996_phy2(dev));
 	mt7996_unregister_thermal(&dev->phy);
 	mt7996_coredump_unregister(dev);
+	mt7996_band_leds_unregister(dev);
 	mt76_unregister_device(&dev->mt76);
 	mt7996_wed_rro_free(dev);
 	for (i = 0; i < ARRAY_SIZE(dev->mt76.napi); i++) {
diff --git a/mt7996/mt7996.h b/mt7996/mt7996.h
index 94555a6..57f1046 100644
--- a/mt7996/mt7996.h
+++ b/mt7996/mt7996.h
@@ -484,6 +484,15 @@ struct mt7996_dev {
 
 	struct mt7996_phy *radio_phy[MT7996_MAX_RADIOS];
 	struct wiphy_radio radios[MT7996_MAX_RADIOS];
+
+	/* LEDs of band1/band2 (band0 uses mphy.leds) */
+	struct mt7996_band_led {
+		struct led_classdev cdev;
+		struct mt7996_dev *dev;
+		char name[32];
+		u8 band;
+	} band_leds[2];
+
 	struct wiphy_radio_freq_range radio_freqs[MT7996_MAX_RADIOS];
 	struct mac_address radio_addrs[MT7996_MAX_RADIOS];
 
-- 
2.55.0


