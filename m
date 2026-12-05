Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70C2606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DlsWeIWt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXySFNYX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=80nDh2iAPp/Q5xcYD5/fOKMDFDL1HPYHD8xXYX7HF98=; b=DlsWeIWtpSu70OjlDXGG4gq1QF
	5mFyThAoPBSHxvQEIM4xrmJ/GOHbw/fYCWPLg3qaMSlw67Dy1I96LH81Z/Pjz6MJyX9WhYoujRwI0
	FEqB6JbDRZSHTACV6dbyF1A8ZGs/9RFvjcwIdr8sDQoVTIeES1/La0juIxCQz+NElOylWdvMcJ1bA
	PPvx9DytgsqBAPIq2VZtxHyd0Kt66MqeKWN0/nlNYdlLtcGGDrBI6wosPl9aKv4NBizZjswjFMLCZ
	Ai9xgu7b4om6J6l4f7MVH08Tul7vC1UKIaC7gYCcOzpdwuZ/aoe1CnZJwTdrbgTAmfxlAcrYBQxUc
	j9yFf9eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtr6-00000002kSI-1f6q;
	Sat, 05 Dec 2026 17:47:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtr5-00000002kRy-0ySI;
	Sat, 05 Dec 2026 17:47:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E5AF444E5A;
	Sat,  5 Dec 2026 17:47:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796492846;
	b=kd7FJ5XUiEg/cMOqrFOuGhOAHgzz2D/vcOyy+VzqqMEj59WCtqjOzz9ol9eJTVcSmD25
	 G5/kzqJpblAYah6CvBWzfyYa5qtQJoNqoTOOSaCOpGPmqYrij4+pblaDvzKDeQi1GMexJ
	 ZFmB5BuoFs8pTG+g+R3Iomji2wWHtCqa9UsP0b0kvCuJSU++4cYBlELk2Vhjm7JZbGRSw
	 XfgFoNo6+RrtS4BhTw8YuaZ35CQJq4jqeo31obPCyFR4r5dtkav4VbFTyZfSQ8TfvyulE
	 JJSNIK3/1Nae9BQcHDVtOkhp5oBicDHHNUuRo6Ac5bYUZU6bBChAWu/DmBJs+ASz1uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796492846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=80nDh2iAPp/Q5xcYD5/fOKMDFDL1HPYHD8xXYX7HF98=;
	b=ihWuujeupImaufeAzeJ3nJGkPhmodYtSO1ta+kLTibs2WV2l5yEpLxaA4OajP1xldvHQ
	 HaHT3wsGhk4O+uMiUW7zfOM/lO0+MFG82ogq9eqW5SIdBT6CVKV8UarZ+dDc9EZl7hAMq
	 PL4VRMhW/k6ZQfT+l77Ti4+YxyEaWpw3xX0FWGTPUlqUii1E5LrSPkgKSgqXOh8qqI8L3
	 LbgngIofqo4j3SCgKCbghquQkn7xTVDXgMDXlSK2ya/ajwyJPZrQep9gfOOvKI2jxCSjp
	 9veffbZhZtVvmQKpckZo4kKlR8q/gxK6bIxPiXVeu86Be3EHrRdGMWCeKIc2yRJ9YJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 62D5D1F0092B;
	Sat,  5 Dec 2026 17:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492846;
	bh=80nDh2iAPp/Q5xcYD5/fOKMDFDL1HPYHD8xXYX7HF98=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XXySFNYXSdUJWrZmyhSF+jdufuFcyYrvFZ+bfW7PCpWiZP5ly5wZkitaRPhfSy0rw
	 xehj+Zs895f97UvL/YKacb6FMc1EydbJ+CdWSV7zmsY3MMFwONp0LhRhuTt8ovF1ym
	 5FcBYrNqhB3RR2R2OaiS5WRWR/YZ5Z8C53aITTjQTmPXto6iR9vKBDic9jsfDylrRg
	 EnWD6C5xU3fSYOnuF1aWWBN61JFU74L1P/V5+2l3zrK0GKfe8CLatdVKBOkPKQuWfW
	 d2jLVA0Eqc3ldGwuBOvHlaz/JrNvSe3x+NrhDWjy7g5EHwYez/iPUOFZYNViIaQJWw
	 aB2raYcKFRAoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8186503F7;
	Sat,  5 Dec 2026 17:47:25 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:47:25 +0800
Subject: [PATCH mt76] wifi: mt76: mt7915: drop a first fragment without a
 station
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-mt7915-frag0-sta-v1-1-06f16f98e5b1@gmail.com>
X-B4-Tracking: v=1; b=H4sIACxOFGsC/2WMwQ7CIBBEf6XZs5sAiaD+ivGw4NJiIhqWGpOm/
 y7YY48z8+YtIFwSC1yGBQp/kqRXbkEfBggT5ZEx3VsGo4zVRll8VnfWR4yFRoVSCdmRdSYEMqc
 I7fYuHNP3r7xCoy3ctlZm/+BQu61znoTRF8ph6tXO23dY1x+9/taOogAAAA==
X-Change-ID: 20261206-mt7915-frag0-sta-e7a672cca28f
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796492845; l=1933;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=/XpUvsxOpMPJbCIFDqMU3ByKZW5Su++M4iUUDWHwk+k=;
 b=mranRmoDKHgXeRePZE9ehahW+BWVj+Cf1axc1f+mn+yuba4er8Nc9UTzF0cjijEHVSOKOPwPH
 MQlMc3CQcbyAMH6hS+67hmayFMFT4KiRSswZZlfO91HW9IofCo2K83d
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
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
Reply-To: maoyixie.tju@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

For a unicast frame, mt7915_rx_get_wcid() returns the wcid of WLAN_IDX
unchecked. WLAN_IDX 0 is the global wcid, which mt7915_mac_fill_rx()
takes as a struct mt7915_sta. In the first fragment path, msta->vif
reads dev->mt76.wcid[0], which is not NULL.
mt76_connac2_reverse_frag0_hdr_trans() then fills addr1 and addr2 of the
802.11 header from other fields of struct mt76_dev. Without DS bits it
also copies the BSSID through a pointer read from that struct.

Require a station behind the wcid, as mt7921_mac_fill_rx() does.

Noticed during an LLM-assisted review of the first fragment path.
Reproduced in a userspace harness with WLAN_IDX 0. Not tested on
hardware.

Fixes: dc5399a50b45 ("mt76: reverse the first fragmented frame to 802.11")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I do not know whether the hardware ever reports WLAN_IDX 0 for a unicast
frame.

I used an LLM to help write the harness and this patch.
---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index 2265f9adb336..20b2c6f98e9e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -478,7 +478,7 @@ mt7915_mac_fill_rx(struct mt7915_dev *dev, struct sk_buff *skb,
 		struct ieee80211_vif *vif;
 		int err;
 
-		if (!msta || !msta->vif)
+		if (!msta || !msta->vif || !status->wcid->sta)
 			return -EINVAL;
 
 		vif = container_of((void *)msta->vif, struct ieee80211_vif,

---
base-commit: 58b6c16c5470af35b5342485b52d9dfd23e801a3
change-id: 20261206-mt7915-frag0-sta-e7a672cca28f

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>



