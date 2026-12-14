Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AE9606A339
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 16:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d+Loye8H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgP7llkx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YOlFAFhhuO2/xK1GFC5CwqxL1Myo7fnzlBEpv0dC0JY=; b=d+Loye8HRwLhKP7W0akRIidk66
	uQHuKnhR48SIujZ03V4EssI/iTyNAF78LQHNftN61BN2icZ9XAYsPGYLxvEoMr6II4eEXhxvPsS17
	zyEkAHz8syoHh9Bc7SfsrrMIcWD0ehogOsH1gN65CroTdIM3+jZ7hWdYiPX00LD51EtfVwsZ8Zcn0
	Ce3iAJZrpMo7NkDiIxiGJIK/NqtPwEEKfnn1nkilyY9GYfPzCaNBl+dvWHODoaCmg8aMosL7BAoZt
	GhpsLZUPNVotQ8WROG7SjrpyJ4BKWXKbQubZ9q4HCUwjghJ4DGOvUnwlcGCmAiF+SDRLbajwfnxle
	JBOWRdeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9NH-00000008J3V-1LqX;
	Mon, 14 Dec 2026 16:58:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9N5-00000008IsE-2H7U;
	Mon, 14 Dec 2026 16:57:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0205C622B7;
	Mon, 14 Dec 2026 16:57:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267474;
	b=pEnPcPUwBX73ky3Wshy0QLnZuq46N0tPNnmf/042PX/KUKEMgGzHumWy6pXNLOOpIbjJ
	 Ib6zN4ZYQYxgg5DIoWVw8j5P77lNbfr+nMy0X3zQFOuNe0DZKtvJOZnRe32hIydMjX9oD
	 dBkFCAwj6Z8kYCoy2Ci7qOJyHdUtf9h9zA1oUEOb+blgb0JcxoSXHbXW/wGImBXZOFqo+
	 g1jPj/ZzM4vhM705oko+jRGkcBFS2+ZS/NQL11u0d21vMWb7xzn+zTOug+U096b7501oE
	 BztdFAjAX6RTTFvdwb47DedA7dYegP7+7bBPIH9xA66BHb0tT83dr+oj2w1FE1f6umA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YOlFAFhhuO2/xK1GFC5CwqxL1Myo7fnzlBEpv0dC0JY=;
	b=W0ed7QRLvnKj0unG9OhAv3ypjy1/FwLaucUHVnyMNxgWUGwWQgzQy0CZWmakyvxgfV1N
	 tEM7SFX34i7lbnlsTThP5juX9iL4N9kV+TEkBFechXkpy1+vUTIsTqRxGs64LdZhXpagL
	 TiZGBtX5QxFyTwx18G71zmPOcA9JkFhWxmnD65KztUntq7hq9JU98z2BjdVqMM0b7gpZI
	 mjL0s8hk2/XN54mnBbzccWQJlm3WB8Vhg/iq8PAjbC+/Sfo8LKu18Xy3MOH9HYWXKdPr1
	 Dn9l8/Co2ibmoZ4y5/2416P9KmrU9Mvjqxl63j0OF3DZEgLqc5dhkkczVXvGFuUEr8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 734151F01565;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267474;
	bh=YOlFAFhhuO2/xK1GFC5CwqxL1Myo7fnzlBEpv0dC0JY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GgP7llkxz4STKHGUuXj4Lb01QTJNijpLUe0Sy0d5/rbSZhAZPmawdE47kg5rod0vI
	 R1Z9/F/f0cyekQ7N6UtP73pY4Zm8zMVgkDTGJkKCcTrSXi2LQovncYmO2GbuJv+Rx5
	 Gho3DwPbyEPyF/S3r2jp6xnpi6+MeiVksiBciftz3ekEno3yKeRtNB/yQN2HF/Hy7W
	 L2hy59hRZWC1xeD/aCstvoKPNyd2R4MTzx9MA7OeCNRL9gWNA1kCsFGlynCRH/QvMi
	 yLKLp/wVbxWgtHWeQs4tg4KhxSmkYzMHB0wl2LpL0SJpzioC487cw6LXH7ItKcgMOe
	 ATKJdcXk6IfAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05F3253C69;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 11:57:52 -0500
Subject: [PATCH mt76 1/4] wifi: mt76: unregister the LED when
 ieee80211_register_hw() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-disp-5716648d-v1-1-1a1f97cb997e@proton.me>
References: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
In-Reply-To: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Rosen Penev <rosenp@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267471; l=2943;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=VXzNsHQMzDqrbiv7/GpNW3lFKtOciCay1CaUbjmo284=;
 b=AIXPuYnlSXQNORX9A4n9RN0iaYeN1e6fLq8zUKJO7TtQqj6dVF/ZunUilykJwZXMXTXKaX6nY
 0w4gHUWG4LxBZrh5KqWWzK4D0nAWh9okyvmbjv4pW3wCYrJtZz8ljc/
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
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
Reply-To: hexlabsecurity@proton.me
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bryam Vargas <hexlabsecurity@proton.me>

mt76_register_device() and mt76_register_phy() register the LED class
device before they call ieee80211_register_hw(). When that call fails,
nothing unregisters the LED. The callers free the device without
calling mt76_unregister_device(). If a later USB disconnect calls it,
it returns early because MT76_STATE_REGISTERED is clear. The
led_classdev lives in the phy, so it is still registered when the phy
is freed. A later read of its sysfs files then uses the freed memory.

Unregister the LED on that error path.

Fixes: 36f7e2b2bb1d ("mt76: do not use devm API for led classdev")
Fixes: 9e81c2c7b9af ("wifi: mt76: mt7915: enable per-phy led support")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter. mt7921u sets no LED callback, so
the test build sets an empty brightness_set() in mt7921u_probe(), and
mt76_led_init() then registers "mt76-phy0". failslab makes one
allocation below ieee80211_register_hw() fail in the init work.

  before:  "register device failed", no wlan interface, and the LED is
           still in /sys/class/leds, even after the driver is unbound.
           A read of its brightness file then gives a KASAN
           slab-use-after-free report in mutex_lock(), called from
           brightness_show()
  after:   no mt76 LED is left, no KASAN report, no warning

Same result before and after, as expected: a probe with no fault (one
LED while bound, none after the unbind), the same fault with no LED
callback set, and a fault in led_classdev_register_ext() itself.

A test build with the new call taken out of mt76_register_device()
gives the "before" result again.

mt76_register_phy() has the same order and gets the same lines. No
driver that the model can stand in for uses it, so that half was
checked by reading only.
---
 drivers/net/wireless/mediatek/mt76/mac80211.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 33eb003eccc9..02dc9eddc157 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -597,8 +597,11 @@ int mt76_register_phy(struct mt76_phy *phy, bool vht,
 
 	if ((void *)phy == phy->hw->priv) {
 		ret = ieee80211_register_hw(phy->hw);
-		if (ret)
+		if (ret) {
+			if (IS_ENABLED(CONFIG_MT76_LEDS))
+				mt76_led_cleanup(phy);
 			return ret;
+		}
 	}
 
 	set_bit(MT76_STATE_REGISTERED, &phy->state);
@@ -855,8 +858,11 @@ int mt76_register_device(struct mt76_dev *dev, bool vht,
 	}
 
 	ret = ieee80211_register_hw(hw);
-	if (ret)
+	if (ret) {
+		if (IS_ENABLED(CONFIG_MT76_LEDS))
+			mt76_led_cleanup(phy);
 		return ret;
+	}
 
 	WARN_ON(mt76_worker_setup(hw, &dev->tx_worker, NULL, "tx"));
 	set_bit(MT76_STATE_REGISTERED, &phy->state);

-- 
2.56.1



