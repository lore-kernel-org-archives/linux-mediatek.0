Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAA1606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 16:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nzH7siMQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IX35W9T+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nIA91mSsNjCP1g878PYWnnNy7mb8JSA++LVV3PjR+TI=; b=nzH7siMQKob/E4SWWNpuUyTEyo
	BCTEjKqWnlQ9cllxIcGKLT7/3neE9R6qXPtzp/EJVAAs9uH476uM916fZy44yuRZY8WovuvwpLqKV
	R4ZHc5f4XICE0laWx5HXjqM/fuV1PLEZeVAcRK15RFI5YPLVqotGhLoZSZXo90GmHKP82e2lpKXNM
	PWnwB/SOXd0CSyPP7qY6MRbN8OktVZvlO4fKEDqpsvlmLpgSdtyZg0cHKNPyyGy+A1aAe5fe4v5on
	/ZMgHq+iG+uZR9kPLRR4YDo1BpHElJTu/jJ7FQ83G+tcd/ZWYf2aMwMoeHddSOYtK7KyGtl9c1KHG
	d61KMaNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwPS-000000062Mn-3YIK;
	Wed, 30 Dec 2026 16:20:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwPR-000000062Mb-0MWi
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 16:20:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9770A601F9;
	Wed, 30 Dec 2026 16:20:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798647615;
	b=KgyLndEm94MYqs4ypXGCkTgWmXGIXGYOwsiL6R3EqRopeNJn9xkyGkmrmiz2mz2U97pW
	 bjrdsUdcMWqh1nj//v4v57NG94SZwqdIBiKTfR8vui9ZF224OJS5I6Rje3ZsMpm5DcElx
	 yHaPUFHG5U4eul0rULIEm4czV0fgcXwH2HRHONBo0OsF8D08AnmXLTQlNyfjKveZ+lpQa
	 WP74LMuPTDAYKdKQLcUR/vYa8Mq0HkwRQnJR9BkjATKxJFKNg1PuN97b5Ga6V6XQM/PSu
	 eOPO9jqOBylTZY688LOTbb1WRUmvB97i49rAloGxJSBGldyvJmAAuzkEZehIasTGQuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798647615;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nIA91mSsNjCP1g878PYWnnNy7mb8JSA++LVV3PjR+TI=;
	b=3bz+Bys2Q9rsaIuPKLlO5egKQF0MiPTgubZdqSKyV48KUoLsWFK3LX+Dgigy0XXj5RY1
	 vGZzDbmtB0ezjv+AYgXc6aAQlC84yxlUciqQVoz/f3tJ2KCl9j1m/Gx2w5g1xZwOxgJ1C
	 aM2z1l7pPFZNckNJtOK9YZnKR9RgWIh9WTJzI9g48+MrxsFbeS7MPAs9sc2m6snFQw5BL
	 SfuPjjglyitcJN0m8UNhGrmo0bxA68dOHa+FQH8EHMEBrMwIsKVD9D6TwZTjyCyu3y5vq
	 X7ZipqpolWjqiB7Xx6qkkgFLw0tf4Mg97rSP/1cclZ5GQYu0C023F+WtIzM5J85dttA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE0501F000D9;
	Wed, 30 Dec 2026 16:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647615;
	bh=nIA91mSsNjCP1g878PYWnnNy7mb8JSA++LVV3PjR+TI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IX35W9T+tfl2G5B/WJ26EZGCKPi/oU6sx4O3sI7XFY/ktEvD5yaNcZwWdSnop2oh6
	 IjkYdpMX27ghwedX++Y6SQvjorKnPsDWx98M5RXYDao+E/nJg6rIw4iKsptYGIYmvV
	 n5aDX6TrpiLqXWPivt9DoayVndTmuh5PJ19MHUWtMPwBM+4j3IXoKP/mIRuElc721J
	 h94abAv8OBSSZyNy4iLVg6HmkWdON94b/dpt7WW5Yef8IEkS39daDow85IuJFrQmRs
	 S3jUiEGkXP6xP5/5IEdiMEPUGgzCKuk/ZppAqlAl8XE9VfjwGhyXC7twyJRv4kBeo8
	 C2wwwhUHLezwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 23B9F58BB8;
	Wed, 30 Dec 2026 16:20:14 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 17:20:11 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: keep the bitrate mask over a full
 chip reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-mt7915-bitrate-v1-1-7ce49dbcdc5e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WATa0SvUlxkkqkdwSiZKELp3
 U3q8j3e/wsoZ2GFS7dA5o+oPFMFs+sgzD7dGCVWBttbZ+yhx0c5nc0RSUr2hTGwjYaGyXk7QB2
 9Mk/y3Q5HqK2D69/qm+4cSvtqHXllpOxTmJtKFPdbva4/AoAF+pMAAAA=
X-Change-ID: 20261230-mt7915-bitrate-ce2d1b4f6a24
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798647613; l=3309;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=DodpMLdejpBKSOIBstDjeYJoYdFRZUhn6sLfnXdybeM=;
 b=WtUN/3rXsZkiWuD5TfvOO2BOIVgrAdAwpTnW9Mrc2rqptZ6y3buuHcfhi3CoG8d7346ux0NVT
 7Zq3PNJ0PEZBG0fykOUHyR341jLHwLlvIdOu/AhpiGkEkbr/BsPbQC9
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Krapp <achterin@gmail.com>

After a full chip reset, mac80211 adds the interfaces again, but does not
call set_bitrate_mask() again. The driver still has the mask, but
mt7915_add_interface() overwrites it with the default. Rates set with
"iw dev <interface> set bitrates" are lost, and nothing reports it.

Set the default mask only when a new interface is added. mac80211 clears
the driver data when it removes an interface, but not when it restarts
the hardware, so mvif->phy is only unset for a new interface.

Fixes: 8a55712d124f ("wifi: mt76: mt7915: enable full system reset support")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug, write the fix and run the test
below on my router. I reviewed the patch and the results.

This is the same bug as in mt7996:
https://patch.msgid.link/20261229-mt7996-bitrate-v1-1-2337ddb13625@gmail.com

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there. The driver with the
fix also contained the patch "wifi: mt76: mt7915: keep the throttle state
when a band starts", which I am sending separately. Both drivers had
changes to the thermal code for testing that patch.

HE TX rate in Mbit/s to a client on 5 GHz (80 MHz), limited with
"iw dev <interface> set bitrates he-mcs-5 1:3", read once a second. 136 is
HE-MCS 3 with one stream, the limit. Without a limit, the rate varied:

                       readings   without the fix   with the fix
  no limit             5          817-1134          817-1134
  limit set            5          136               136
  client reconnected   5          136               136
  full chip reset      25 / 24    544-613           136
  limit removed        5          408-817           272-907
  limit set again      5          136               136

With the fix, a new interface still starts without a limit after Wi-Fi was
stopped and started.
---
 drivers/net/wireless/mediatek/mt76/mt7915/main.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/main.c b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
index 4bb3e86c85c7..4c00d3eabf4b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
@@ -233,6 +233,12 @@ static int mt7915_add_interface(struct ieee80211_hw *hw,
 		goto out;
 	}
 	mvif->mt76.omac_idx = idx;
+
+	/* a hardware restart adds the interface again without a remove, and
+	 * mac80211 does not set the bitrate mask again
+	 */
+	if (!mvif->phy)
+		mt7915_init_bitrate_mask(vif);
 	mvif->phy = phy;
 	mvif->mt76.band_idx = phy->mt76->band_idx;
 	mvif->mt76.wcid = &mvif->sta.wcid;
@@ -274,7 +280,6 @@ static int mt7915_add_interface(struct ieee80211_hw *hw,
 		vif->offload_flags = 0;
 	vif->offload_flags |= IEEE80211_OFFLOAD_ENCAP_4ADDR;
 
-	mt7915_init_bitrate_mask(vif);
 	memset(&mvif->cap, -1, sizeof(mvif->cap));
 
 	rcu_assign_pointer(dev->mt76.wcid[idx], &mvif->sta.wcid);

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261230-mt7915-bitrate-ce2d1b4f6a24

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



