Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E0D606A687
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 04:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=De6fo/dA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4/4K8Hx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MGdQ/dyEn0+Zff+SfEIbb73Rdia6YGAUPAFrWHRjH68=; b=De6fo/dAWyMYqUm+3FAb7CEAle
	8ZG0RbLoMMGscFY72goEvUdEr4NL137hyAbBoqIST1vXkadBgu1pSznrdkESAaSYn/8hBqHWicDR8
	tMCqcd1ftMovO8qPJEXfcADM32seo8pmW6+hYay1RZkGVlTswnS+ZXRm3yfy5l2Jb+3MrrP6MCBXK
	d0WE+RCLQcurF4iNANnwHRiP2bzgT8EsyWL2eGnIi6FA6udf6nVeL9indYi1idYX3ffMkGvtUeAyW
	CHw5qTodmC55Wr74KJyQdcidVnTbUBbFm1oYPjZSB2TpTIL4OZb3YpuF0/SyGgTueP/yJZXFxx4F5
	dmE5J4vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi29F-00000001YSf-2m3L;
	Mon, 28 Dec 2026 04:15:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi29E-00000001YSC-034W
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 04:15:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6CF0B417CB;
	Mon, 28 Dec 2026 04:15:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798431346;
	b=wPxMA8TqRtyt0lPx/69IWE4tJUOAY00Ni1JXjPrbDLe9NTADcgHLHhsegFxwM0SvlBkx
	 /sLeR9pI30AtJ0110otkTdHemxMkV04mP22fUij5FfJ2Dup/CmE2m18eCkre+rgo/Wyrm
	 zoBUo2TifbEIQGlemf5pQVOwQpzc/fN/gqg9jcKO1ZeXXNCND9Txwtbj/47wy8CX7mjKC
	 XysxZ1OwlLidDmWBRhrfKpCiezysKXB6zo9FaM2qWk6NMdkhm13wh1H7k86hc86tBzif0
	 rvbyqGIgsq+Z9QlCbNebXv1y70wWabhga4cG8t5Lp1n1k+hqZtlO59+J/7zllipzQtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798431346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MGdQ/dyEn0+Zff+SfEIbb73Rdia6YGAUPAFrWHRjH68=;
	b=ATVhZEX8m1sIZaTIsC8qK8lYYqS5ulfRkW/vk+AdXzz60R+R8GXLQtVWvXKHpWaeYS7a
	 t6nWCsdnphYhYLSqo/e2snUz5xjEgjhq3jfiwLbe7JUjAPcMt7nUPYRqsyg/K+6s/jK9b
	 Wxmq0o/sXNhdqcRpk8yoBv2wISzgRpcsP86Kd1iYN116XlmMOcDYrXgAKWdO4SJQEtOD0
	 4n804u6OCmC/SQTczrZjGVzib2z4mgjcxfOmqUDBsv59BwquniyNURSOG8zg4FoYii0C3
	 JBdSrkV/uY3FbvZIcF2qCozULUPsxZa1v4hstoEpdShK5lEPxEwNbcd9aoCxfnGgzRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9AA41F000DB;
	Mon, 28 Dec 2026 04:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798431346;
	bh=MGdQ/dyEn0+Zff+SfEIbb73Rdia6YGAUPAFrWHRjH68=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k4/4K8HxsbJkFgnl1qGgESvI3WnqRTyRmgeJ0zpdXe/bW5ZWsUDNHmXHnQ9pCS//q
	 d62jXG2iF7SZttXKd63jB3350vRCWmK4yJhzYM0xpMALCl9VetY2PUE7oy2EEccXOy
	 zOctCJL3Z8fU7XrTZ59QLVtuIHI1VhKLtsfMa0N0jMaMkS54x6Cze8zq4nTy7IcEXU
	 rq/o6D7XuTvsYx1r8zJyI9Clw8aWwg/uCiYwdv3UOB/Z+B7SIFs6n/YFJbietzI0c7
	 NyWYrhKmn6/8pn2W8ty00H73RZWO96yUJwgrg5T1PdSL0wBpQPli/hkWC/hveXX1yg
	 wGpuae7pvFFYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57A4158277;
	Mon, 28 Dec 2026 04:15:45 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 05:15:35 +0100
Subject: [PATCH mt76 1/3] wifi: mt76: mt7996: turn off the LED of a stopped
 band
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-b4-mt7996-leds-v1-1-7d7a60b68ab3@gmail.com>
References: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
In-Reply-To: <20261228-b4-mt7996-leds-v1-0-7d7a60b68ab3@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Petr Wozniak <petr.wozniak@gmail.com>, 
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798431344; l=1816;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=5kcKPY5VPcULmPc3KbgUvcXM3mnMUBhvM4a93Yip2Cs=;
 b=XQqKAIwb7xMXeriRsG5hs6VZwn7HbG3gfirQR0w1uyX29kEue+DeiTkmerohVG2PiOMLgAX2X
 naOJY11VlYHB7i5UuHnu8aHiIKymH1irk19u74wCgvDNm5F+70opNdn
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

All bands of a mt7996 device share one ieee80211_hw and with it one
mac80211 throughput LED trigger. The trigger runs as long as any band is
up and sets the blink mode of the LED once per second.

The 2.4 GHz LED therefore stays lit when 2.4 GHz is disabled while another
band is still up.

Keep the LED off in the blink_set callback if its band is not running. The
trigger calls it every second, so the LED goes off shortly after the band
is stopped and comes back on after it is started.

Fixes: 69d54ce7491d ("wifi: mt76: mt7996: switch to single multi-radio wiphy")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/init.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index 794d642e4..cb23c684f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -367,11 +367,22 @@ static int mt7996_led_set_blink(struct led_classdev *led_cdev,
 				unsigned long *delay_on,
 				unsigned long *delay_off)
 {
+	struct mt76_phy *mphy = container_of(led_cdev, struct mt76_phy,
+					     leds.cdev);
 	u16 delta_on = 0, delta_off = 0;
 
 #define HW_TICK		10
 #define TO_HW_TICK(_t)	(((_t) > HW_TICK) ? ((_t) / HW_TICK) : HW_TICK)
 
+	/* The mac80211 throughput trigger is shared by all bands of the hw
+	 * and keeps blinking as long as any band is up. Keep the LED of a
+	 * band that is not running off instead of following the trigger.
+	 */
+	if (!test_bit(MT76_STATE_RUNNING, &mphy->state)) {
+		mt7996_led_set_config(led_cdev, 0, 0xff);
+		return 0;
+	}
+
 	if (*delay_on)
 		delta_on = TO_HW_TICK(*delay_on);
 	if (*delay_off)

-- 
2.56.1



