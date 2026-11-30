Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BCF606A333
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 13:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m+5nP072;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7zt72B6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=; b=m+5nP072fuu7mEEBLbBJxSVhXF
	qgsxka0bfCiZ7laUYleWrJi4BIzjPAmVhE2c04xeBvh1dPzNzfz2pPQyHrJ8b/VUtD93JuO7SV8X+
	4hdLn3Yt0McJ/IT/ZmPhYRVLbKGfsvMQlGzn1MNLCa1v0Axw5KDVjICNcijl+6VQHmQmyIdFnsZXI
	HkshMe5eQzqsJzARAvT2kg6WA0tpk2zrmickjWi5z9vwgG7qGyReJ1byCJ5Sd9gA9l98CE8MhRoAr
	zr1ezRxWq96QsoPZ0OY/DXMmluxqglw6hYcqi+hr7q6imZLqAhkjed72ECtM53BlYfl61kH8KGAox
	z+ZH62ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1uA-00000004obg-2ODY;
	Mon, 30 Nov 2026 13:58:54 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1u7-00000004oax-0X1S
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 13:58:52 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f046b0adc0so60037435ad.1
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047130; x=1796651930; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=;
        b=a7zt72B6TxAbCFjjXZb6j0mpOVWmeoQYc/S8DCewHVHq14aEa0ZmjKCp2SP77iGKoX
         U4yBF7RTe2V6HPftFeNLMcj5WRA6QiIiRN3mmiyqGKNbPLcMV5IfEeqgeUM0egjPZM8W
         R9hYME1yaPuwMnOtgCz/mRZh14QoDhSvNMxFw9Qy3cQ6M/LPF2OSlXeIoccFvNyrxAKJ
         8CMVIu/TQjxjrp0W+g5a8Y2e5QMQBstyVrx6SYRnU8Oq8FW8/4bDfnyBcz7NPmf7j2s0
         Ef2m1l4xraPOOZHM0+2KeCXmTNNczp+EW2qfkr3/J4+1Nz5zTIX3jXoGMEijokVd2zHH
         +elA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047130; x=1796651930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u9JMi/5kycn+VJK2ABrCtvDjK16zuKDKeB+yNXYbDbc=;
        b=HLsWP4K73IaCt10rz8OoyfUbZVcFQFuAZ4Gwb9mvhQdgcTN5B3bjHeWgGCOW5IiBtd
         BLW80nRv1tVF/B3G/sppeOLOQ8eJidDarobTN2ZrPLNLDatOSs1vfxDDKjtLXFmRU33M
         cgtSttQd1D4jsdqkCEw6eb826Mnr7pxBoeE/11nMs7rYQdD+aqMhPVSyO+RWN6ky+u8a
         vNQIrKXxahdxF1gcPiYIKzO9ghhBwkswrHOx0qHI81IsdTdPvt49OLIMfNDk3swFxydy
         0GSGDzh6icyUV27dQvzDhjgS1+62KcoSKprn7CyVtHxD1DxbhDfQ/9ZhYSQOs2gGfibh
         GGfg==
X-Forwarded-Encrypted: i=1; AL+hErFGzwsKtUtrzQBUycyQO1Qkuu1OscyaTqzjKde7/bEBWTz+d/TnC+1ddbjknVm1ZNPxiFdRW+x6QrfodT7Ziw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8NtuUOJu7Doe08rNJkCblbKmUb/WGqFrLjlgkSUUYlytqCTOZG
	J8P5GsNdWZA6bBJeJaE0HwNx4+JGq1JwM89M26/fdKEaddLYUwdH1PU6
X-Gm-Gg: AZFdTZdVrmuN67SvXeX5EG1KU+wD/1e4vgyLfVR4hkxENEhrPoO5+9/3SttyX3g2Yjr
	rLuAiqFygTfpFtK+b19RBGSSwT5vyE4kIU84yszctiLg/qiDcMm6T7KPW4kQnuFoY3FPgxJiXIz
	xeH6M5KBOg6HQ2u1AifncONWG/ZDKZrAxhyPSTGHMO86pKei8unT1y3x0VDxxL+6CDd7wXv4AaO
	QTkJthwm/7cLTA/y8sG2r31uAMOcil4MB7pM4DISInuO0K0U8FpCus3fLVXzrL129EnDCOwPb6R
	Hrebmlbxjb6NCwSkVo9lQ2NztUcFC/td6LL9CglWpxsLNO7AUt7t21EXTjcHALH0uK3VRG8Xrud
	j+DQW0Cmb1w3/Jd7zL3bgpI3oBbnviOzvE46ydbv2Io6byucO3Q44b7juQslItuKw78tv182Ak5
	GE7yhEbxMfhMc1HUtEYdpP0tXRFHaHIzZIsRsNh7hsaVMj2HUeNn/LQrV1WN8jc3O7ez28MVEDc
	8cUtrFkWnEMqU6NeIwALA9L+kau24bpkdbXqNmK1xULYfzJ/3eYxNhuRsJG3lfMNSPkev+rTH/K
	7/1ybMNrogt1r0dkVNeWqegDy4ek2Vc7d0VXj5J96mVij23LYcFRGQ==
X-Received: by 2002:a17:903:3b8d:b0:2ef:e946:cdd with SMTP id d9443c01a7336-2f03f17f019mr301587155ad.53.1796047129638;
        Mon, 30 Nov 2026 05:58:49 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm167744975ad.63.2026.11.30.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:58:49 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76] wifi: mt76: mt7603: drop RX frame with a header gap past its end
Date: Mon, 30 Nov 2026 21:58:43 +0800
Message-Id: <20261130135843.2678300-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_055851_158695_EFBB80C9 
X-CRM114-Status: GOOD (  11.79  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7603_mac_fill_rx() does not check the header gap against the linear
data of the skb. A frame of several DMA buffers is not linear, and the
hardware sets the length of the first buffer. If the header gap is too
large, skb_pull() hits the BUG() in __skb_pull(), or fails and leaves no
headroom, so the __skb_push() in mt76_insert_ccmp_hdr() writes before
skb->head.

Drop the frame if the header gap is not within the linear data.

Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under AddressSanitizer. Not tested on
hardware.

Fixes: c8846e101502 ("mt76: add driver for MT7603E and MT7628/7688")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
This is the same check as the mt7915 patch at [1], for mt7603.

I used an LLM to help write the harness and this patch.

[1] https://lore.kernel.org/linux-wireless/20261129193131.3367661-13-nbd@nbd.name/

 drivers/net/wireless/mediatek/mt76/mt7603/mac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7603/mac.c b/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
index c884576c9385..a1a2aa5b47a0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7603/mac.c
@@ -692,6 +692,9 @@ mt7603_mac_fill_rx(struct mt7603_dev *dev, struct sk_buff *skb)
 		return -EINVAL;
 	}
 
+	if ((u8 *)rxd - skb->data + 2 * remove_pad >= skb_headlen(skb))
+		return -EINVAL;
+
 	skb_pull(skb, (u8 *)rxd - skb->data + 2 * remove_pad);
 
 	if (insert_ccmp_hdr) {

base-commit: 87868333220b542ff6237c93abdca84c71337f59
-- 
2.34.1


