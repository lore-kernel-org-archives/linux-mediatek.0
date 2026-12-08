Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8AD606A68F
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 15:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=stAq5pNX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me2mC3nY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8EvzKDUU5oUbaLJeMF9VKcw8rsQtyq9hUeqf/GVUxdw=; b=stAq5pNXIQqV/ciU3PHEOp1GYM
	yImddpYSj18StveEWnkuJ3VK9q2pN1G5u8wnqlYm8n7SLs/DDsb+kPwmNF/wYvFLxJVBwjA4bmqAN
	21MGEcQe6s3W18vknVULQ8ONyRFcm7XPNdxw98ebhD6IVo8LriXbCTnlh32L6ykWxnyJ601j8VXzJ
	tSRJQMArBc3454uwGDgy6aci8NvjmuxCJgwloJPHNBRoG71UmUzTKD/1BZaHbEqxbZhQWjbXEvaT+
	qC083JedrLtFgBrbPzkRTndy5gVaEWJipHI7/jwHsQ9aMfq44QGak/A6EVrWIoRcIRS8ewA62ai49
	85fqtoIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax9n-00000009PhL-0JcU;
	Tue, 08 Dec 2026 15:31:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax9j-00000009Pfl-34Fx;
	Tue, 08 Dec 2026 15:31:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 478C4446C6;
	Tue,  8 Dec 2026 15:31:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796743863;
	b=YMTu7YRIKxCNxJje+xnjM5lAuLRtPwFmnvy52LWaLjXB1qqVc94gqHVLvWbXLs2D1Xo4
	 /FsVRUukaOVSEd+JBPsA90eBUc8mtefPqIcbOQy3Ls0fMTLt6YtRK4Y1J9mBPaJmANzJK
	 3j/nxE0pEZ4btvrxeDXFI0ly2RrTMdSAUb/kfyzgdZDAEtgIu4dzqXsBjIaVYVy0XuYNd
	 eun1Vq2zJ/EFJ5u/jfs9hxmOYjlwHulB4KLmvyFlFd4ej7E6Q/9QRoOAiEuzDLsZSr47F
	 0VS1L9fY1FppGV4nPuF4nS6hlmc3r8jf7TmW0ZfAeus76MA/MKngoN/DTGyr0MsOGOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743863;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8EvzKDUU5oUbaLJeMF9VKcw8rsQtyq9hUeqf/GVUxdw=;
	b=Xa/H3pCND583uGNO5CDkpoXBXhRvQaYvxq5tl1MG/FbEoo4FgQhADXHBbJVpklqee3N8
	 VIYHtbvMDzgB54N6xHLVYNeJhDx/ave684iD3/TE9O2fTIVU8CT2M27fA2qObkBuYVnO7
	 Nn3sUkNmiGfA0oZE/wQELTfM7xYhxV4WJG2gHc6RTndMuWpO7jF3QvNvQ2+oaWp+dyJ/x
	 xnSicH727W7/eJ5m3PFsF2FJVNddwm6kXqshER69MWbdHVUOMXhHJJ8RJtoYBxKW4i9eS
	 bC4sC6lZVge6eRRT5b13goIWfNP2bzt4qV6RYH7C08ZOW2inPG5q8bSgHV6HCmIoTjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 611A51F00936;
	Tue,  8 Dec 2026 15:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743863;
	bh=8EvzKDUU5oUbaLJeMF9VKcw8rsQtyq9hUeqf/GVUxdw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Me2mC3nYpEuT8KSQIDJrs0LAHf9KuVMdQU7e6aIjKKYhPZWWVX3ydJ9L27FVA2u58
	 M0/ySWuYxpBBE1chj29pe4qyEAOEM2ryyY1zuKVYNGlH7cXzbErK99xcvBhL4c13CG
	 Eu0JWpeJnqnUCNtMSYEQoIC5hzqJqgepMS1Cx0qeui1WK/FstaeJLOBbdsAEaXt+dD
	 BCPKvPVqQ5aXZeYGbov4ilT+tfEisy8H1wkRrWKdSkTFIWHFOSp8N/LDMEGr05mZne
	 miFLUv9+DuqNYfCzzg2W5Wz/hZv5598prjUccuJXgVQzhVpATyIVzXLpMpMvKrxK5V
	 UQ3lSCbGpJZwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E14A9513A8;
	Tue,  8 Dec 2026 15:31:01 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:30:35 +0000
Subject: [PATCH net 2/2] net: ethernet: mtk_eth_soc: do not unmap completed
 PDMA TX buffers twice
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796743860; l=1728;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=HCeqwIW2AUBAJKoCgQ45s9xRgAJWAvsQt1LYTNSQH1Q=;
 b=VDjUBHl4T+R/4ddJmNPlZ46ObxcthNrQDE+YRTWVEGeVq0qyFB7wf/CNh5llsfjhYeX2YmIRx
 V1sMLVpDqAkA6LSw/9749GsbF8o/SUkfCXLOZGwAvvopMkaceitrOGp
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index afc92e39c5fa..1d60af957d1e 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1432,6 +1432,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
 					       dma_unmap_addr(tx_buf, dma_addr0),
 					       dma_unmap_len(tx_buf, dma_len0),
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



