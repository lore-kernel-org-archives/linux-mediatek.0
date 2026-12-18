Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20379606A32E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 22:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=doz2G0yY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/WAQMHC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vSHtl61enPiJt7xoGSzcmSkDsulUchGTQ0n6ofGmkDI=; b=doz2G0yYwc6hXHGLFj+y7lIO/A
	2+B8qUbN18H3rdMcHMnZKJc8s80nyp0yXD3zkTPAsK3wXVt/3WYsmhYOXcTFWL+CSDyN4IbwbgItz
	uGr3hFg61IUoezYkcPBMRBL7PtIqeIjfUtdteLKkGpMiO0SwW9lkmnAFrIJk+q2BWWbSfM62WQoHa
	DMrGrVAgBB7NEBSbqtVBSiaXjswlKoiInu2wM5LCjchbQgFCLoa6qJayiL+ADUcTNwwD9iMSzTEyB
	8ysk2BujnBzoaeRuv8geehA4bqiss8NNpvk9kB9kM7bdiy8JB18MtAGbrpHP+5MH+BWxbJZZC8Zlq
	v7zf74lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeggu-00000003kME-3Xhq;
	Fri, 18 Dec 2026 22:44:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeggb-00000003kH8-1scP;
	Fri, 18 Dec 2026 22:44:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CFC3960D51;
	Fri, 18 Dec 2026 22:44:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797633864;
	b=Tq+/eOze+9SZR96pPiaBWGO99lnhC6e6qKz2/AkRXB8YtN+85GFDXgZYbKoeL4swz5RP
	 iITHEq0HT4tIhuuBlMHu2xEdc5NCulmvvdH/AOkM7lKhdyRbC2ObJ2izYz584KsyREj/7
	 FwOFBuzU9StIiiuyAMBYnR/u6wefZ4WlWQjmM890VdYMB1aQl89WQTBHv3/4eWsfsYQdo
	 WNDBcJ1Eky0oAfPHLGdGFw8EHXPa1BLkaV/nOpcTObWk7f/2pv5AdtpsFCkAOHoyFS7LI
	 vZwgeX/fI8nveX59AVPeeqWYCA2AMDBZsRDwcfLmf8HeflbX1yhaBnWOlw1prjv/9ZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797633864;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vSHtl61enPiJt7xoGSzcmSkDsulUchGTQ0n6ofGmkDI=;
	b=zpzgMefBqzeIbMEJE7BbvWTqrG+lH2ANXlTYcj3jSLz0e7O3+TP1VhKeM5765lYGJeGU
	 pEqLnOezOtBocFbRZwJu9L5sxizaLWaDAHbG4o6//Oe5r4dmcip+waa0zwBX2v2uAB3J0
	 5E3dhNY28T0/FHSexJJHNSwj+j7UQltvaAiyehdkMysjhegWabjARbba4j8M/3cIn6dIT
	 /f75oxkDGVUiQK7Pgy9U7/OOvaIpLYZCtzmAAODY/zaGKlYqoOSJmfrcKYvDgYFOH9hUV
	 ToSF9/MS2hCDerV2UiYergMT1P6kCcbaKiOcOl7IBqV4AdcfzdcSKKOkdc/dpVRf3UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00AA71F000DB;
	Fri, 18 Dec 2026 22:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633864;
	bh=vSHtl61enPiJt7xoGSzcmSkDsulUchGTQ0n6ofGmkDI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i/WAQMHC+HZSd+s2htYcBdgsFDKdzcuT3/Wb9cqa2YSFmRWByt5sZNQZgjBO8eTH+
	 VH4+Cc5zSUl3LPz4343meZ+sjenN3pnEOak/vCSY+MTTkCFJOSxUhJ5GaWK7YJy/y5
	 nwzRC6tPiuHmDZf7sv+FGPTOlKE4AkFES5G63ChrQaDgOLFsNJjN5hkatlOjsG7DbJ
	 V4epx0V+rDxf690GzGyeMuPsw/qMCvGd6dT2Tw3pOgOHzlGJKThClgQN0y0SyiF3pd
	 VPBaslEy76VFyUUjF/1wN6TbcZBtZBAFtCftW5k24Xt2gAjnr4EwjiaQrVrAKU8rcN
	 sA3zBzcN/+adQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 833035552E;
	Fri, 18 Dec 2026 22:44:23 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 17:44:24 -0500
Subject: [PATCH mt76 2/2] wifi: mt76: mt7615: do not fail a ROC cancel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-disp-8829d1e7-v1-2-caf25d4010f6@proton.me>
References: <20261218-b4-disp-8829d1e7-v1-0-caf25d4010f6@proton.me>
In-Reply-To: <20261218-b4-disp-8829d1e7-v1-0-caf25d4010f6@proton.me>
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Leon Yen <leon.yen@mediatek.com>, 
 Quan Zhou <quan.zhou@mediatek.com>, linux-wireless@vger.kernel.org, 
 Deren Wu <deren.wu@mediatek.com>, Viktor Pashaiev <w.paszajew@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797633862; l=2713;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=6nN9nX+pC7cElUJJCV1MYcOLdazbenZmXPK8+KIXyIg=;
 b=xLKR9LbkOzDpVbrMls6rLmRAAZ2aNifNulRZ7AWaqZhZGiaR4BCkzcmYnNfZVFXipFci+3ssf
 lLzxoxYcpHDAu69djLCh38gSZ/YLRp7AeVLcXfZwoNRVZh/yvG7Vb+5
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bryam Vargas <hexlabsecurity@proton.me>

mt7615_cancel_remain_on_channel() clears MT76_STATE_ROC and stops the
ROC timer and work, then returns the error from the MCU command that
ends the ROC. As on mt7921 and mt7925, the driver does not report the
end of that ROC later. By inspection, the result is the same: the
WARN_ON_ONCE in ieee80211_cancel_roc() fires, and the ROC stays on
mac80211's list. The next scan never ends, and later scans get -EBUSY.
The ROC ends when its interface goes down, when the system suspends, or
when a second cancel comes.

Send the command and return 0 whatever it returns.

Fixes: c3800cc29197 ("mt76: mt7615: check mcu returned values in mt7615_ops")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
By inspection. Not run: I have no software model of an MT7615 or
MT7663 device. Built with W=1 and sparse: no warning.

mt7615_cancel_remain_on_channel() has the same shape as the mt7921 op
in 1/2. It clears MT76_STATE_ROC first, so mt7615_roc_work() and a
second cancel do nothing for this ROC later. mt7615_mcu_set_roc()
sends the command without waiting for an answer. c3800cc29197 changed
the op's last line from "return 0" to "return err".

The op is used only with the offload firmware, which only the MT7663
has: without it, mt7615_check_offload_capability() removes both ROC
ops.

On mt7663u the command goes out with usb_bulk_msg(), as on mt7921u,
so a failed transfer fails the cancel the same way. 1/2's notes on a
device that missed the abort apply here too.
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..85405c6e1a00 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1226,7 +1226,6 @@ static int mt7615_cancel_remain_on_channel(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif)
 {
 	struct mt7615_phy *phy = mt7615_hw_phy(hw);
-	int err;
 
 	if (!test_and_clear_bit(MT76_STATE_ROC, &phy->mt76->state))
 		return 0;
@@ -1235,10 +1234,13 @@ static int mt7615_cancel_remain_on_channel(struct ieee80211_hw *hw,
 	cancel_work_sync(&phy->roc_work);
 
 	mt7615_mutex_acquire(phy->dev);
-	err = mt7615_mcu_set_roc(phy, vif, NULL, 0);
+	mt7615_mcu_set_roc(phy, vif, NULL, 0);
 	mt7615_mutex_release(phy->dev);
 
-	return err;
+	/* The ROC state is dropped and its end is not reported later, so an
+	 * error here would leave the ROC on mac80211's list.
+	 */
+	return 0;
 }
 
 static void mt7615_sta_set_decap_offload(struct ieee80211_hw *hw,

-- 
2.56.1



