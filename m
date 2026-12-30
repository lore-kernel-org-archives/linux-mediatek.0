Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B0B606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 22:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D7swPFte;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbM71Ajb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CAVeXV4Epjtqjg8FjViNyPni2nCZzSbAoNKwDQNztjc=; b=D7swPFteC7nt3ZfHgedNxkynS2
	OeQfuuOldthiIaJ3Ehi/95TIZvkGsQDmb54kC1U9/pBwxo0Gm9Z4F0ydzlcIru6WQXgyJ8qZtNrLE
	HpH4+BQkBuehZi3+mVfA1C9nArcDp+SU7yyJAr/cCHEIsWzoE/v3uBRpAf6QmsKu7wS+tFRUUCYy5
	BV1sLaseZ+8KQ+mXh+oF0zdzj74NNrqIVmSHS/hwPzAGllGC0NSSo9Jp5bAHUQY/FkZG68aI2g/ZH
	L/mHwET/IXLNGHgigQ2K7WNIZqlweqTXBf/uuexps9ECuixU+uOjyW50npiIb3LM4zIt2MGgMbaSs
	u8UsTkkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1k4-00000006Req-1xIA;
	Wed, 30 Dec 2026 22:01:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1k3-00000006Rek-3yZL
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 22:01:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E042F600EA;
	Wed, 30 Dec 2026 22:01:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798668114;
	b=j3stDmpbXh7mILUzBCd57x/I4i+p8S419/RjggbyskraeDsIHhS0b04EaKEBZqbMOyyt
	 nj+V2FDQia4wKcGoPgRCQK+W71u8mShLwRmWfmacGI4rC7UmD9dcXd00idKSxRgAVm5Fd
	 X9Z6U3eef2GpuFt+Zbw4yLrhdyqRHHcNglyEJYOJMnfIFt+bOqpFLT8GMIEtM9awFi//4
	 zF8RemfOPqv0Gd3xsyBabzznMMat4k03a2Rhwr27lVkRez/Ip2PNfzvFqdiRAW7Pk1piV
	 xF/JJBu3rHkTbc2gVnl1fxBvyS2v3Xh6yzp80mHObO9IuxaS6z/UewCun24p1FRnFQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798668114;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CAVeXV4Epjtqjg8FjViNyPni2nCZzSbAoNKwDQNztjc=;
	b=0dWOrrCHVUsdVm9IVKlA0LErXKhg1hsh0oDK1ciMoZY3OzX7FOOtS/nf4ybpdOm4JKc/
	 pot9eds1MYLx8KtCAZrRoAD/feXW5C55C2P2c1LR6QJF8g4HEPH/IgP0rbDjMN7dS8ey/
	 oW5vYg+Su8lLVOpGJdJxjO/cZX1sSV3iDnjB3XuNp2mfZWrQiDs8DcuRSmZuITqi7+LoF
	 eDAHmEnBtpqCkdUK7t5X3th8+s06FoUdC/DTSBMcmsvDcIIWwF7usJR9qmgiwq3rmEdSL
	 uiBrzTbum1/o7Ec+9w7iqM6snQmRDWuhLS8KroDiSuydIrGuKcaJJ9gXAEhyN1KS+6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2513D1F000DA;
	Wed, 30 Dec 2026 22:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798668114;
	bh=CAVeXV4Epjtqjg8FjViNyPni2nCZzSbAoNKwDQNztjc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hbM71AjbArIK9+Mpbs1sp36POdX7/wYG0zn2Cn97C80BTxlgnxkZXGhECdBKfUPBy
	 Wn0Yqvi8E8keBfjASrMbqkANdJasBgCB5ufmNbVGK6GTurfdgGCiOt3EgbvlA6wReG
	 POQiMKNft+h2vWEDoh8h9jbCDi1rWIBVvSCc2cNsDu8b+Y4JSX8UZaYAPJMTEtLZ1v
	 oZKYu6qytdlEEVeRpq16UGcIHtu8NlTuDAygxnfooCuxzN+0PXS7+3lwcVF927Ao2I
	 ztBWC7KQJALtyzGLpDGuEAyjPSSa2soDe5FHBFbVzXp+npxbu0OYls1KbkRVJbdN8s
	 WKweLTzq1M1zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA22E58C8C;
	Wed, 30 Dec 2026 22:01:53 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 23:01:53 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: do not count the time a band is
 stopped in the survey
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-mt7915-survey-v1-1-72c895f6fc66@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0JmbQOtUsGrGBeddpCaWM0MEA3h7
 ra4fC/v/xWEOJLApVqBaYkSXymDPlTgR5fupGLIDKYxVptjo57TudetkpkX+ioabEc9YmfDCfL
 mzTTEz/53hZxauP2tzPggP5Wr0qETUsgu+bGohKHe6237AcaeTkqSAAAA
X-Change-ID: 20261230-mt7915-survey-ef68e9bb86d4
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798668113; l=2841;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=OVHqLet0wVmn9LiDTnahABs3GIkQr0Y2Q0hYG8CPdo8=;
 b=IFff1tZmfDTlzRE6RgwPwRxAq1OgzAiuPBKunNrgImCcScZ+i711eAAxcB/TVrdZbqQjcrsnn
 3vRtwWwyp+pDSWBlPj+JeOK1IaPfD+rM9qXHhhEFi2ybCFPei8gpz/O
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

mt7915_run() normally restarts survey_time only on the first start of a
band or if no other band is running. When a band starts again while the
other one is running, the next survey update adds the time it was stopped
to the active time of the channel. This also happens after both bands were
stopped, to the band that starts last.

The channel then looks less busy than it is. hostapd uses the ratio of busy
to active time to select a channel.

Restart survey_time on every start.

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chipsets")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug, write the fix and run the test
below on my router. I reviewed the patch and the results.

This is the mt7915 part of the bug I reported for mt7996. mt7915 needs
both patches: [1] stops the counting in mt76_update_survey() while the band
is stopped, and this one leaves out the stopped time when the band starts
again.

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there.

I stopped 5 GHz for at least 25 seconds and started it again. Between the
two survey dumps, it was running for at most 12 seconds, so the active
time of its channel must not grow by more than that. It grew by:

                            neither   only [1]   only this   both
  only 5 GHz stopped        33 s      33 s       4 s         4 s
  both bands stopped        36 s      36 s       6 s         5 s

I also read the survey every 3 seconds for 15 seconds while 5 GHz was
stopped. The active time must not grow at all here. It grew by:

                            neither   only [1]   only this   both
  5 GHz stopped             15 s      0 s        15 s        0 s

The busy time did not grow while the band was stopped.

[1] https://patch.msgid.link/20261228-mt7996-survey-v1-1-5e8710223f68@gmail.com
---
 drivers/net/wireless/mediatek/mt76/mt7915/main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/main.c b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
index 4bb3e86c85c7..a8160036a6fd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/main.c
@@ -81,6 +81,8 @@ int mt7915_run(struct ieee80211_hw *hw)
 	if (ret)
 		goto out;
 
+	/* leave out the time the band was stopped */
+	phy->mt76->survey_time = ktime_get_boottime();
 	set_bit(MT76_STATE_RUNNING, &phy->mt76->state);
 
 	if (!mt76_testmode_enabled(phy->mt76))

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261230-mt7915-survey-ef68e9bb86d4

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



