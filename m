Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D54606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 22:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=utldFRV9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEaugP4D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=td0VocgJ7Krk36s0c9a6nRwnngX19KjNvH9cJoJWQ/s=; b=utldFRV9OcR9Fporcyv0BanlHI
	6O9fUhVuSdAnda69aOfQQVPDiUlROQRGpw6hIRxPWq9Qv2diDMvd2TagN1SNK2hJNOyil0miamylU
	mvpWcdzYvx5JiJ2ILSd+VZEhqMW5AQ5G05aAR+WGBsw1Nz/6wCIdtzvE+7XNGw9pVvZVPZ2xYOiw6
	dVpAy64DlIDi5u1CvhuKRMGWYnJisAnI3joLgKq3K8CEc05+wK1TruWyyNCVYGE0ZhT36Sb2cAldw
	ntCc6ldKcj60c3RJQRIuPXdixTmDllTUklzKNgYCWT4qAxQCziHc6VIrkEEAp3PNlBnCbr9IEKKwa
	0FcMXvCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1kI-00000006RgM-2TWn;
	Wed, 30 Dec 2026 22:02:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1kH-00000006RgB-1sGK
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 22:02:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB92940585;
	Wed, 30 Dec 2026 22:02:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798668128;
	b=F9B3kpyn7KRPbL4bmAmEIB7p+C1zqn2CaUP66HJqwookxgev0KIk7bVz5Naiwuv7c2YO
	 NR1nJSbgASzcYE1FCjdwtpVq+hTjHkfhvxVqB9vczwlbWO4oCojPiATeQdu6/Pco9oEcI
	 tMM14DNQ/Nceq4Y8bQceIXM7n5gN7+EzKczpjPh1aHzlqElveP3pUVlcSWZzC0EDj1eap
	 Xrn90k7bTHet3gksuZJSVVbmrN+J7dW/jUZEZWU3ro/zL2y8O3M92JyoWNMO0VAPEs73X
	 seoo53bdhuh+ouzivOOHd5wPUiL1M6BfAvJ0DCngzBbQy56i3GLML2c9tt1WVnouLww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798668128;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=td0VocgJ7Krk36s0c9a6nRwnngX19KjNvH9cJoJWQ/s=;
	b=Cvinm0disr0W+ICedtLijJftGcHg4A7fmUf8c7ixHV69qFR2O+TkXoS0MD7KYZYeZ6wN
	 DAZCEY5hVJM+RgBy4wJHQGcPzdWaf7YC/B0YWcTzHiKHPV8st+WhHJ0l1LSzOwtuuV028
	 Kh/L1+INz9vNULAv+L5k/7bc75DrF7INsA3p8AlG4cMIP5tnGgm4rD/6fcF9xeb9Sr+hR
	 X12aBGSOML+cOxKv7rc4r6WIxbNET/LJlB8qJbLcrvpBSKgHtgM1TXngcsvwTXP+rzGdg
	 HpEFoJrVKijAQBLFsik5Mz3pF4XBuXSsHIwF43kLbFuPDKoDKYxfrnJ6Te6W2QA/kYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 389581F000DB;
	Wed, 30 Dec 2026 22:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798668128;
	bh=td0VocgJ7Krk36s0c9a6nRwnngX19KjNvH9cJoJWQ/s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FEaugP4DJEYAx+7AH+GhfBoCbngkGvUTB5+f2ir7DLstbiw3djg6E1eRPB1NVYWmI
	 Xs6gd/zRVcHNlHw1dZ1gE8ShsCAha5WgaP7xZ8FrcjLc+GUGx30CCmarLgy22sXVO+
	 ZEqW8HeqmJv/bPXsWn7xcrYV9DuXQaW2aSmb2v8ZaDQQ/sC5jRUZ7ox8bWCNzo445k
	 dyCKfiBMs+Q8rCD0Gd6Aa2NeWB9h/DvKSFKDuowDd4Fk5xl+p/FWAGkgc38y/1MEKp
	 Ht6ZUBFgMfgRccM82HtE0C+I3QCWRcqblMTtGCF/KvKpJVXvz548xB4wo0ldq6Rx+z
	 Hng+bBt/dTPIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDA8B58C7F;
	Wed, 30 Dec 2026 22:02:07 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 23:02:07 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: do not upload beacons before the
 BSS is set up again
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-mt7915-beacon-restart-v1-1-5c85381a8873@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CMAwEv1L5jEUTSkv5CuJgJ4YGiRQ5ASFV/
 TtJOe5oZhdIokESnJsFVD4hhTmWYXYNuIniXTD4ssG2tjf20OIzD6M5Igu5OaJKyqQZOyt+PHX
 saDBQ2pfKLXy33wuUpIfrn6Y3P8Tlelk9piTIStFNFUX2+81e1x/66d6SmgAAAA==
X-Change-ID: 20261230-mt7915-beacon-restart-42ed984bca71
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798668127; l=4084;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=uH48GRH7U12N3nJ3fF9k5kzHfeLpX95iwSNUOU3WTXs=;
 b=6jtlSI97gAtZz+0eS/Bntw80wjb8axk2pbBKBxA+AuDBne0I6Y7i9eNNllPaFyfM1PL1lELAi
 PnotRL/b9E7CvHXZUkHxKAIf2oCzJo5CkID9u/k39BUlmJuZhMrctnj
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

After a full chip reset, the firmware does not know the BSS until mac80211
has added the interface again. A channel switch or color change that is
requested during the reset waits for the mt76 mutex and then uploads a
beacon with a countdown before that.

If the interface gets the same BSS index as before the reset, the firmware
does not report the end of the countdown, not even after the interface is
added and the beacon is uploaded again. The channel switch or color change
then does not end until the AP is restarted. The AP stays on the old
channel, and hostapd can no longer update the beacon ("Cannot set beacons
during CSA period").

If the BSS index changes, the countdown ends normally. The two bands are
separate devices for mac80211 and are not always restarted in the same
order, so on a dual-band AP only some of the requests get stuck.

The reset clears omac_mask, and mt7915_add_interface() sets the bit of the
interface again. Skip beacon uploads while the bit is not set. mac80211
uploads the beacon after it has added the interface.

Fixes: 8a55712d124f ("wifi: mt76: mt7915: enable full system reset support")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the cause, write the fix and run the test
below on my router. I reviewed the patch and the results.

This is the same bug as in mt7996:
https://patch.msgid.link/20261228-b4-mt7996-beacon-restart-v1-1-0c2ec1f23cbb@gmail.com

MT76_RESTART, which the mt7996 patch uses, does not fit here. The scan and
channel code checks it on the first phy only, but mac80211 restarts the two
bands of mt7915 separately. omac_mask is kept per band. The reset clears it
since commit cd043bbba6f9 ("wifi: mt76: mt7915: fix omac index assignment
after hardware reset").

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN) on 5 GHz, using the
mt76 driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there and debug prints.

I requested a channel switch or color change one second after the start of
a full reset. This is how many of the requests finished:

request                            without the fix   with the fix
both bands running
  channel switch                   3 of 10           5 of 5
  color change                     1 of 5            5 of 5
only 5 GHz running, channel switch
  same BSS index after the reset   0 of 4            4 of 4
  other BSS index after the reset  4 of 4            4 of 4
---
 drivers/net/wireless/mediatek/mt76/mt7915/main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/main.c b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
index 4bb3e86c85c7..a13a970a393e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
@@ -624,6 +624,7 @@ static void mt7915_bss_info_changed(struct ieee80211_hw *hw,
 {
 	struct mt7915_phy *phy = mt7915_hw_phy(hw);
 	struct mt7915_dev *dev = mt7915_hw_dev(hw);
+	struct mt7915_vif *mvif = (struct mt7915_vif *)vif->drv_priv;
 	int set_bss_info = -1, set_sta = -1;
 
 	mutex_lock(&dev->mt76.mutex);
@@ -674,8 +675,11 @@ static void mt7915_bss_info_changed(struct ieee80211_hw *hw,
 	if (changed & BSS_CHANGED_HE_BSS_COLOR)
 		mt7915_update_bss_color(hw, vif, &info->he_bss_color);
 
-	if (changed & (BSS_CHANGED_BEACON |
-		       BSS_CHANGED_BEACON_ENABLED))
+	/* After a full reset, the firmware does not know the BSS until mac80211
+	 * has added the interface again, which also uploads the beacon.
+	 */
+	if ((changed & (BSS_CHANGED_BEACON | BSS_CHANGED_BEACON_ENABLED)) &&
+	    (phy->omac_mask & BIT_ULL(mvif->mt76.omac_idx)))
 		mt7915_mcu_add_beacon(hw, vif, info->enable_beacon, changed);
 
 	if (changed & (BSS_CHANGED_UNSOL_BCAST_PROBE_RESP |

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261230-mt7915-beacon-restart-42ed984bca71

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



