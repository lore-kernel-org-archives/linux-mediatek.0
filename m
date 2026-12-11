Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC0D606A69E
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 22:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TbYICE6s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhRCXQX0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UX0DujLYy7nE+BAJs4Sb8ab8Ju0rt/kXkBWo2xR/xyc=; b=TbYICE6syJ89GQA87FPGi+nkUM
	wqKl9uwsETvmTL7QBE317CHhSR9+7NRiN11vUXEgBw5SfpNj6u/6/yMxGo0/FiIWDFS52pRHcw/Rj
	C5+s5Dm6ISl5O2m1i1x8iCkQJneSH2EXHHxz5HjDuYJHH8Gi6yFSv1CK/O+HkeNATjjqFZqDr+tGH
	g0zgPbkU6V6W0xN7l748cowz7yUvM0WZuQWfrcpN+Kbkj8D28PYH7JagVJj+Ggk+6WhHGfMk8hb+W
	9Sxo9ZrZXZgrkL1r7htwYruqy3+1yrF39uhMq0k/W5te2gT+ei1IFRvfiib96JIzHlvyr1Ha8NgKv
	P4eZrsPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc96a-000000025CK-1MeR;
	Fri, 11 Dec 2026 22:28:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc96X-000000025AP-2iWz;
	Fri, 11 Dec 2026 22:28:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B3E7C62117;
	Fri, 11 Dec 2026 22:28:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797028120;
	b=apNCXbC+W3lqcAA+M+3uBTdtsFRXk4U/+jp6vYtgllHwFLpE7tKrD9mZWYtckiEEDyGL
	 57Q5yJ1cqpFo2waYt1JaTArKQz2b0owozxZ5wzbXkvVEKKgGjgVZ2fkcdAM01MTKAFMXk
	 Jl9BgHXqZPzt1wKZO6HFHvPpxSjWXQHrQ9Wnp/Phqeb2yw5R5x0Mo+CRO+9C5f9YpiqHW
	 CHQuKVniNfQRkK1gef3UO6Mk6lQuDFRkYYXBNGBk9Iy2fXgmVyRSui3HfUANg/kNlva4i
	 cPZ3tMetNwyo8fqx/fkCL2h3pno2iWUVVU1Z+IuU5v8apPRvyEk54pv+ZnnonmAUg3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028120;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UX0DujLYy7nE+BAJs4Sb8ab8Ju0rt/kXkBWo2xR/xyc=;
	b=QsAo0fQLMzntHMR/ozJWks4e0Xd05LyTiDQdufZPWwBPH5vzO1/slac8/wLLv8IdvlYx
	 /zq+CuvLbti3L/cx4hzrLn/QlzsGulGLKf3vedvKKaDhb7Nr+EcgGeNMAIJPNZfn+zAO+
	 3NUX+PyG1ph7Fyq8jyCNK+Y/cMp2qrele6lfK/PiW///E+gc0fSg89+pDooIt0x36T4V7
	 5+szEwC6PXjvjp1zavk/zKLbBOCxL7YpPAb1+5vpDm07Xu8JoWE8jBFIe0HfStALpIKDO
	 WS8YGcG1Vi2xj8UgBSO1hSmV3K1CJKMyywGFREZ+Y44BbM6i8wY6aYoS7RPL3dUsW0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C58F01F01564;
	Fri, 11 Dec 2026 22:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028120;
	bh=UX0DujLYy7nE+BAJs4Sb8ab8Ju0rt/kXkBWo2xR/xyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JhRCXQX0doaIfrNRAwFoFWNv2V5Kc47xi39VdW7u2BVZQ7Rm1z6hfGRHmKuJgx7ag
	 IiQOoB6azkHGWQm2Fs+TcTxGM6iIsLZaokM7tRmhwnOjkA0MLzC1LcD5g9KTiNHKxh
	 DChkYgD8J82j686AishcE2XQu4MB+joPGac6oonfqeYTtWwrUyxhra9s0Lu2R3jyZ0
	 Y3zKnwTkKF5e/cFsUA8Og3Z8hz2s2IQXj1+pPjs/8Nndgymfw5ykVFEngzDLvJDAu3
	 /K2oLyMlXgqkq7T+iiPAecECAoBE22R5WLxZBIgCyOtKduVKD+PJJh8Qkq5W9mY/wC
	 HMLogkA+og4ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E65C52B32;
	Fri, 11 Dec 2026 22:28:39 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:28:37 +0000
Subject: [PATCH RFC net-next v4 1/5] net: ethernet: mtk_eth_soc: honour the
 RX checksum feature flag
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-mt7620-ethernet-rfc-20261208-v4-1-9c7c415f278f@gmail.com>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
In-Reply-To: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797028117; l=1213;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=SC5Hx4ZR6CE6uHTASeCvwKDfUGRMfYGM9AXHpFysF3Y=;
 b=jzjEONYp++K+xLM3JQOgGhun0p/EvVX5KEh3iuunlULMrYbNhIev6+sYbyqAhP2kpAwYW4icU
 ATrgnp2qKJAA7geCntO1XMVQfzLD7EHTTK5vOqq0e+R8YHgWpwe4+2v
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_poll_rx() marks a frame CHECKSUM_UNNECESSARY whenever the receive
descriptor reports a valid L4 checksum, including after the user has
cleared NETIF_F_RXCSUM. NETIF_F_RXCSUM is part of hw_features on every
supported SoC, so it can be toggled, but turning it off has no effect.

Only trust the descriptor bit while the feature is enabled.

Fixes: ee40681037c0 ("net: ethernet: mediatek: add HW LRO functions of PDMA RX rings")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index ba0ba0e89309..4d2baee8a645 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2387,7 +2387,8 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 			rxdcsum = &trxd.rxd4;
 		}
 
-		if (*rxdcsum & eth->soc->rx.dma_l4_valid)
+		if ((netdev->features & NETIF_F_RXCSUM) &&
+		    (*rxdcsum & eth->soc->rx.dma_l4_valid))
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
 		else
 			skb_checksum_none_assert(skb);

-- 
2.53.0



