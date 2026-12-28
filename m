Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72794606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 02:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A88/9Eto;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8aMVeel
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EtaSJtNZg3kkcfR2+AJyBC66SBE/BvcX0vNz+0ZUKN4=; b=A88/9Etok0VzlTfNSXV31J7kqA
	nJygBDyhB/IhhaudjN/UBGFg7fzw4Bs22atlLETpCPhTswTT4zwrubeKS+uSlJNXQSvWqY/CkmqAZ
	2GsQibj8DVmVFgJtjdfJqPhmYSwQjt4EC/qutNulf3IPFR3AdAz1fXemiMFbgGbJ6treGPuq1ARge
	SeUKXutxuzRM0MAZyrGiERAVG6SQkb2FPapYAsvg/PR7LVLk5hd6IXURY5fgfrXkKAoPz6HUid5px
	abEi8xHGMwMpJ84YxQPCq5RNJ9BA3eYoreVhKPwZPNwg/RvSgG6abSkwyG30F5/lbBJOXg01Xe4Rc
	HP03a/2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0ir-00000001TV3-1cDJ;
	Mon, 28 Dec 2026 02:44:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0iq-00000001TUx-0AXd
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 02:44:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 32AB860D21;
	Mon, 28 Dec 2026 02:44:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798425866;
	b=XuDTS08I5Xi33dpV91v/4IM9oraBIZTolXwKh9/COr5FMO1FXvNy3Hal6Utqo63zWwP/
	 OPwvdtmrWUOjdnVk7x43S4bjDQPN1UTTQjVHjoEZJ+p3RCEO5RV5oD3+w3DLh1uls7puS
	 yKWRCFR3vNTuCt1QIaGVQnk5pDOxPcZe6EP9ef2vH/8sI2cyIsI/XboQzagYJmNapU0hP
	 //GzGC4KuKV22iCpfoMONS6HFi9Zi6JI0/nwNwy9jmW+8nArfWxnHLPSiE5nUFiterW1d
	 Yx8RrwwklPg2486Tj0VOKYOpzdwiZfaibsAFvCnqC1wps1WQblt8v1zCrn4srM5m6iA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798425866;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EtaSJtNZg3kkcfR2+AJyBC66SBE/BvcX0vNz+0ZUKN4=;
	b=v77sWhbcsW/Do3HmaMEr9fw33iz/qYDDleCXAt33dLJE08E8hmFjeVo3YvdWBlmfkoue
	 ZqyOVt0EvPRCtLT/dRnYyCTptaoWxnzWUYu+3LNzHc0kFoouaTdcOKMwmHTyaHnqB8K5V
	 o3rWzX0Hdfv1IYMPz6ChhVJsuS2WeuV+uUUJk9V0sarXSBPsyflzSvTzBCxPK6DjKhNPj
	 xdATKb2GoVEF+L8bjXuA3CbMv/Skz6TjfWVNZQmSO9+cFEoVckMBRJpZTGdH1FyU/lX3g
	 3SBv2ao5HFf8uMzdv3078MQ3H9ywIcczV5U+2SgBT9nE8wzHvVWqzLzdyP+g0V+baGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 670AB1F000D9;
	Mon, 28 Dec 2026 02:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798425866;
	bh=EtaSJtNZg3kkcfR2+AJyBC66SBE/BvcX0vNz+0ZUKN4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=S8aMVeelwuJ8eTiBTqu/vqjdhCSzbCFEKgb2GZP9dh4sSdc9GYAh/fyP+wpHj7Z6t
	 BUZ3tpoM75+4onytNGRTgnobTqMtI/CP62cNV+TYxzm3bIrcmc/c2ZTrK/YFvT9aB6
	 znoL2uq4l45l8EsanGrOJUOiGQ9GJZmfRNI0f0poPwmYaM+pzR6iGryHt6vOPGDGfl
	 ZSC75BGQv3MOgejDk8m9pbWugc6ysQ3tII7Su+R25rw+QQJgzo4EQCAIEZYeG2FPy7
	 lz9pAHJ5OEEsJi+asUOZU7mSU3o5CdKqdjVKf0EEPT7vPlgHeYNwG2VfchEpwZn/IO
	 Atg+PJT1TwKVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE9EC5824C;
	Mon, 28 Dec 2026 02:44:25 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 03:44:06 +0100
Subject: [PATCH mt76] wifi: mt76: mt7996: do not upload beacons before the
 BSS is set up again
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-b4-mt7996-beacon-restart-v1-1-0c2ec1f23cbb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LM2omFCG29inHBwGgxkRoGjUnTu
 wt1+V/e+ysI58gC526FzJ8ocUl1qEMHfnbpzhhD3aB7bZXWI9IJn2WYJovEzi8JM0txueDIyvW
 kB2NMgJq/Mt/id7++QE0sXP9U3vRgX9pr88gJI2WX/NxQonDc7W37AW37w8adAAAA
X-Change-ID: 20261228-b4-mt7996-beacon-restart-8e1a0b27555d
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798425864; l=2919;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=N4MeLBBr3hySuSzRUcr3/mHVLExSEdLrT+qzL08KExI=;
 b=/ZzExKaXd93oLGZ0mcMmaw8vanrvBpjVFzyE49qZWy037TmDFGsNxYjEBUy1Xcm7V0HH7K+GJ
 x9O8hUeEmUZCZhCIE+CxPfKxN1tVhG41jaWaP7/X05zq3fw14b6B9bd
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

After a full chip reset, the firmware does not know the BSS until mac80211
has set it up again. A color change or channel switch that is requested
during the reset waits for the mt76 mutex and then uploads a beacon with a
countdown before mac80211 calls mt7996_start(). The firmware accepts it,
but never reports the end of the countdown, not even after the BSS is set
up and the beacon is uploaded again.

The color change or channel switch then does not end until the next full
reset. The AP stays on the old channel, or hostapd can no longer update the
beacon ("Cannot set beacons during CCA period").

Skip beacon uploads while MT76_RESTART is set. mt7996_start() clears it,
and mac80211 uploads the beacon when it sets up the BSS.

Fixes: 27015b6fbcca ("wifi: mt76: mt7996: enable full system reset support")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the cause and write the fix, reviewed it
and tested it as described below.

Tested on an ASUS RT-BE59 (MT7991AV, PCI ID 14c3:7992) on 5 GHz, using the
mt76 driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build and load there, debug prints
and my patch "wifi: mt76: mt7996: do not queue mac_work on a stopped phy"
[1]. Each request was made one second after the start of a full reset:

                      without the fix    with the fix
  color change        0 of 5 finished    5 of 5 finished
  channel switch      0 of 5 finished    5 of 5 finished

I also connected a phone after such a color change. Without the fix, it
kept disconnecting and reconnecting. With the fix, it stayed connected.

[1] https://patch.msgid.link/20261228-b4-mt7996-mac-work-v1-1-7debf1cbb924@gmail.com
---
 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3cea..2ce31d170 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -1246,8 +1246,11 @@ mt7996_link_info_changed(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 						    &info->he_bss_color);
 	}
 
-	if (changed & (BSS_CHANGED_BEACON |
-		       BSS_CHANGED_BEACON_ENABLED)) {
+	/* After a full reset, the firmware does not know the BSS until mac80211
+	 * has set it up again, which also uploads the beacon.
+	 */
+	if ((changed & (BSS_CHANGED_BEACON | BSS_CHANGED_BEACON_ENABLED)) &&
+	    !test_bit(MT76_RESTART, &dev->mphy.state)) {
 		link->mt76.beacon_rates_idx =
 			mt7996_get_rates_table(phy, info, true, false);
 

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261228-b4-mt7996-beacon-restart-8e1a0b27555d

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



