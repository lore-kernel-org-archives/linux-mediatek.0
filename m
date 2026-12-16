Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB5260A380D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 16:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MsbtJviE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZzufHrB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U42klSGEeodD1o8d9UcFJF938aLTWdsYzUhp1iimajs=; b=MsbtJviE1868oEDUg0JhUmUO3l
	4j2V48sFa2468M9nYP/MoQjcePHYhPgoBQ5Qw1b6Lh7PB7OFuVvF8qiu8fd4aLuxjrkLU7DaoYi0a
	jepjFyIv/yU99Oq3aZg9m7MWavSm0eBCQ5bqT/0bdZFJx9YM6klJUo17VK8SJ6VJJATkcAiJwlHcQ
	lgisMPctg7WkEkHpDEUADWxsymbheMbx3uiSsUNa3UINVmPVPpjqasDKDxAVXZuCxmEO0j64LTt6/
	j7z9kfjqAxmgD+Xs7fbJueCHeQpw9hobWjlppTmum24hpPPeyosMQCMDk/cS0GtCGbpU+v88vJCg7
	ZTgxvXOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrSw-0000000EGqL-01ia;
	Wed, 16 Dec 2026 16:02:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrSn-0000000EGjm-2QLL;
	Wed, 16 Dec 2026 16:02:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3BD8745CD0;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436965;
	b=Ce4575MRxHWYEm9Qf0uqy9PSNFbNXOK/9lQJZdpq0xhqipk37JAsdFCdbJw5sJCF8bYQ
	 Hz1GqYaamJXdZrMQFWAs6kVj+7/pcrxTx9nA8GFgiv0Jgr7AmkDrV65jWm4sBqB/F3jwE
	 p0LFz3nVaXvW8veigcVdLt5hIQ+im4fVea8a5uwAbpf4IZgWDpzezf478K45yZm/2niFe
	 jaj7DVJUiqJEHCUlV8PraZkNpbIvY94xMx2Vx9eRp/+3MmCYsYN5nWOrum0oBgbbyv/oP
	 wnixvelP4aw25r7E8DYBaBGVxzfOYd+iiC4fX0toZwWlXgxRB96JCLBYq+SybQUlUKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436965;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U42klSGEeodD1o8d9UcFJF938aLTWdsYzUhp1iimajs=;
	b=xvHkyibhadV6hmHrPmHum78qdBEOGXvEh98Tl8v+TvxBaobBcRFC/BJHSYy4qFhdEf9m
	 TPpkygm5trqJNFP03PW7fkpWrPJfjgjjL5dRa+7GrtNgSJA+OuX1cu4SYTGsiwWo5WKj7
	 uzcSYdx3hB+lYkMO9i1IIusOZ4QzIS4Wc/uq2kljLsi2UP5rxP+ejxNSkCVwv+YF0Pku6
	 r6dnjpS4tyqLrI+cvZrGv2VXtG1/uyvkMg3Bzl3pY03CzpAt7+oUe6edqiUW7o/uy8wCc
	 eTmq/jLo7WVTJmNczc7Y34wc7Xe0VMaukjM8JVWeRrAl4nBznqWYaOnpKza94+q8iBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A5C51F01565;
	Wed, 16 Dec 2026 16:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436965;
	bh=U42klSGEeodD1o8d9UcFJF938aLTWdsYzUhp1iimajs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HZzufHrBX4XQZX7OhwhYPo+NEEXyUw46BzrmyH6YPBwBpbO0jwaCERdP4zsuRrnft
	 BW/sGq+V03w+MB8V94N3PhqrMZRQ54T9rffMVPP418RQL1j50kZxDcSsxtdKzV5ima
	 T2a+C7hMmgUTlPIlBMVupCc7LyQxrAWf09YVzscvr1IflVTPdmvx/NvjVvkRlA8wXK
	 lAzd9aUjV0+eNGM8FQOhut1lFWnLs2vVvjVjnLZnvzrhxk+Q4gbS1OQRa4urQTtU/o
	 nj8ZulAAxOJ/lhnBm7/oalun15vQ6p24qE0xvaVJl0H09VXqUxau/7KJXpElgXKkAL
	 QwEzKbn+3N8gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BE7F547C1;
	Wed, 16 Dec 2026 16:02:43 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:41 +0530
Subject: [PATCH v2 01/14] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-aries-audio-v2-1-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=1672;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=LspvCp5f0vlDyVzuUg/RODAyTnQnNeT5mX6g3Ew6fCQ=;
 b=7od19xeST1WMyLfbvU+U3KpboMYbpX34zjhjaTrvubc69qz5kpcFjVcPkxioJ+ew0rdSAbUjM
 DWMQRJ/gG8ZB/UHdEtjehO8Wsx5KNES3Vj8j9MoWOQvN26+tQN/TzwM
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

mt8192_afe_gpio_select() returns -EIO for a pin state the board doesn't
define, and the ADDA DAI events now propagate that error. Only the
mt8192-mt6359 machine driver looks the per-function pin states up, so
on a board that sets the audio pins up once, with its default pinctrl
state, every ADDA playback and capture start fails:

  mt6983-sound sound: ASoC: PRE_PMU: ADDA Capture Enable event failed: -5

A state that isn't defined has nothing to switch: skip it, as the
events did before they checked the result. pinctrl_select_state()
failures are still returned.

Fixes: eed9414a1b07 ("ASoC: mediatek: mt8192: Propagate mt8192_afe_gpio_request() errors in ADDA DAI")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-gpio.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-gpio.c b/sound/soc/mediatek/mt8192/mt8192-afe-gpio.c
index d2e99c55b8c6..de23acd17316 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-gpio.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-gpio.c
@@ -111,10 +111,14 @@ static int mt8192_afe_gpio_select(struct device *dev,
 		return -EINVAL;
 	}
 
+	/*
+	 * Boards that set the audio pins up once, with a default pinctrl
+	 * state, have no per-function states: nothing to switch then.
+	 */
 	if (!aud_gpios[type].gpio_prepare) {
-		dev_warn(dev, "%s(), error, gpio type %d not prepared\n",
-			 __func__, type);
-		return -EIO;
+		dev_dbg(dev, "%s(), gpio type %d not defined, skipped\n",
+			__func__, type);
+		return 0;
 	}
 
 	ret = pinctrl_select_state(aud_pinctrl,

-- 
2.56.1



