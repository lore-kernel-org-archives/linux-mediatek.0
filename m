Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD91606A32F
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 15:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tic+zcP7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCOdHzkw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bhMrGuHHN9OwpqIr8fwfn4sLOZlJD5pcXSu9tv86rug=; b=Tic+zcP7POmQ4e7qQgFd2kKJqp
	AOOBeKMKAq7Hmjv8LMSPd2xBe8Jejn7BhmBm2okPyezsmA07SxLkmTZNc4bZi3u2IfcXr0+GqZKY4
	LyPLwHk+C4y1ntESjOtkpKfHFR6xs1TsE/8E4rCHj0MLFd589ARJU2O7v2+itvX1Dr7IoKG5FndfC
	RD4vD1dyh9sDxjwQy+JkeMFzOVdPYQtbLTgAl7Upm/F7hExNi9j7vAgtNwAS55tRn4rcpMNoPDAGS
	0JvdJXupfcr7YyzfRLRwbOkkZ+0ccCOep59YyM5XVw8TN8Ot8ryxuV9KobpeDVJL1G0+OSfClOOgn
	UjzMzQ3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJdo-0000000CRte-3bzz;
	Wed, 09 Dec 2026 15:31:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJdm-0000000CRrx-3io1;
	Wed, 09 Dec 2026 15:31:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 783324569D;
	Wed,  9 Dec 2026 15:31:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796830294;
	b=haVguqxTULnd61R2WSrX5iDSwIEioqM4N+NdZ5iCdQS2XkrC1T2vq1TFUSGuGqYGEnTt
	 GYShaTnnpld4hCz82LnbZn2CfRTeuyCKzU/NXUh+sVhfiuwuYdwb2N4rvoX8DLOyLlQIS
	 wQ7drxBzTMtjMUcMVupeyhDr2wZvs8EFLS3sgtz1l+ruYqD2dE3Bp+gXLTK991ZlvwpPk
	 j+7JMeLR0sp/kg4iuymlE6RH4YRT/RjsmO+0U1vvv0KMbdzsuZROBfCQxI10fzUAHko/i
	 jZ2HK7bnAQQaCx7f6cRv10P7+fozTdNeaGCNDXRj7R/ZN2lJmWS6c4jza7wpTb981/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830294;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bhMrGuHHN9OwpqIr8fwfn4sLOZlJD5pcXSu9tv86rug=;
	b=kjb/CS9KSu+cnnUeb26WFk7JKbuHg0Fo3kzx1S3DdqqR/ltUabTF9AtEu9gk/NJ1eNGd
	 QqMNV7Dr+wcZGPr4bN1AgOS0FLkgix/rfAslJWKZIM+GyVE1wYWUgYzidq9k5KJZJlDjO
	 ZzgNBqUMc59tOWL3RkoX9G73hJqKDETGWjF6qUf+oqDjR9/zdL8ZSJcUg8LX61OZKpeR3
	 COqZyb7rUtvqskHEa+CsD/XLY1aPB/JuxhA9XzU7uXXjodgl+7tRyZIEXbVGGDr1Oluus
	 3I4i70SZN480jKwZYAKgXe/Kwa/FtcIVtXR5iBK0r7Omwb5t8asyeCMOuMsEdQlAz0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9ABC1F00A2B;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830294;
	bh=bhMrGuHHN9OwpqIr8fwfn4sLOZlJD5pcXSu9tv86rug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dCOdHzkwKSgQRvkHEZzE1ivxC5E68a0mmEU5tiZWQuWaFn6tghrBQL1/SrE/HkbCz
	 /n2e3HmcCy3GKkTwLZM5MOzIQ81gpgq3CIahkKPjthl+DLNyQ0nyXdCb4hsdvxMU9Y
	 xQd7vNLW0gB3Dr03nrkOykNu77TfUPbdBTWtXeM/xt2rNukQb/5y9ZE0idoUmFx3Am
	 yZPhb4v9IpL5FkOKLDA+KWQwmX4DJmRl8krofRDzYlpwAd3WFXEzAL9HoGTTicyHHF
	 qQW7LpD73oHYgtyAf4oH4SKFE12jE4Gd1kXuYIW2RCbT+Ou1EHVk2vtdz+Hzddd8e/
	 Op2xCSFWsUnCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35FE651A02;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:31:31 +0000
Subject: [PATCH net v2 2/3] net: ethernet: mtk_eth_soc: do not unmap
 completed PDMA TX buffers twice
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mt7620-pdma-net-20261208-v2-2-be0ed4f7627d@gmail.com>
References: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
In-Reply-To: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ho Jie Feng <hjf3108@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796830291; l=1734;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=XSt9rtMOijMW/KNgqOfuYpUci/3bTEv/GkDlGoJWR+E=;
 b=ecg+xClxJzFrN7NvbFGkR+Ys2DMmel/sn8i9RQBuoGEwQlcsYIRQps02GzUOUcG4RO2LZo5RA
 8xTRXt/X3ogBmh3KpiVq2ufryNQhE3Hsn0XosOPNJr1wq/s+IIp5ZnI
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

On PDMA, mtk_tx_unmap() decides what to unmap from the lengths stored
in the tx_buf, but only clears the flags and the data pointer when it
is done. A buffer that has been completed by mtk_poll_tx_pdma() keeps
its stale address and length until the slot is reused.

mtk_tx_clean() walks the whole ring when the interface is closed or
the hardware is reset, and unmaps every such buffer a second time.

Clear the lengths once the buffers have been unmapped.

The lengths only exist with CONFIG_NEED_DMA_MAP_STATE, so this is
limited to configurations that keep DMA unmap state. Found by code
inspection; not reproduced on hardware.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index b857bc437a06..3a8a2bfd3552 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1432,6 +1432,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
 			else
 				dma_unmap_page(eth->dma_dev, addr, len,
 					       DMA_TO_DEVICE);
+			dma_unmap_len_set(tx_buf, dma_len0, 0);
 		}
 
 		if (dma_unmap_len(tx_buf, dma_len1)) {
@@ -1439,6 +1440,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
 				       dma_unmap_addr(tx_buf, dma_addr1),
 				       dma_unmap_len(tx_buf, dma_len1),
 				       DMA_TO_DEVICE);
+			dma_unmap_len_set(tx_buf, dma_len1, 0);
 		}
 	}
 

-- 
2.53.0



