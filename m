Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDDB606A6A3
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 15:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ja68OPfK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYQ/SeOL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5Tr1tmozLklUXBXtASaa/gyX+l01FxQSpX5u4fOrulc=; b=Ja68OPfKmjZksDNdsxfnBf06YQ
	dchXMvMBfIXjKw3HwkVagwyAyJOn2K5gSqREi2aCN+GbG1ycaBx2fRHZRrTqv8IsfuEBEsiN774iZ
	0Db6MCoBGwVhxRUYlDhyVWqjVeedEwryzf+TKxjiB3Xc1y2LHJeYNLM91e3l0RV9l4jr6dHczaWY3
	auXBeF5XozJCDPOr0SUcz15h8pklv6ptjS/1XnrmQ9Zh+oV+Zl+FmdnWO6wU+h4tCvGgoA93ZqTnz
	KMRaIuFTNV6wPUbSLTxvjz9hK+RU8YNmZ0WhgpNFU0cGuPc8by0Wgnd4INx8Qdw/osuvecDPuINYb
	qcgmH05A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJdo-0000000CRtU-2svD;
	Wed, 09 Dec 2026 15:31:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJdm-0000000CRs2-3int;
	Wed, 09 Dec 2026 15:31:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96A8240144;
	Wed,  9 Dec 2026 15:31:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796830294;
	b=GLeD61EemObec0Nkd++Px89F3CrSDEWdqT/iW7HqTK5l0X5l6S+ukLP19yTUwM0FhMtF
	 /EeDPJIG/lQT9BxsnzmGSVq/rxbloc7biTxoiayMTTjoxq/B63L0Wgmv6XzuNdecbBP13
	 VXqOdX5i5OX2jCDyr/WwG+txj62DOO6hMbtKxTXV+eI46/GKwBuQEFgo/tUl7SmUWc0DW
	 7x2hGIw+nqVOKugIDTj+3uUy87gF3kudj95KiX8337cWq10nqTHgtRRah22YF+UuMcpX6
	 HyZFP0HbXtP73VQq54GM5loNgOZqGVPHbmrZKSyYJIvclRnyhNTPGjTe1X5BuizzG7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830294;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5Tr1tmozLklUXBXtASaa/gyX+l01FxQSpX5u4fOrulc=;
	b=XVLtVqSnq1TxDJgQZXhgMJGYv80fGvk1b3fqowae8AXH9VpflSdLUEf8oMAQSgqVRnHY
	 IZEn5GLCdHW1RW8u+rFoeI0LuZbNs6yks/ynTYeYUL2xPSX6GIb/WCc6hPOLJpjN4XAqL
	 FsfH2XAjYuPjSanXIM1/0JcBOE/Dve+0F6ZurqW304NqJUfwuPp6DMqUjQrHNZEg7cNDj
	 1iiUBzwTvQrmGPPCJMb6fZPU5ELOapHP60SK8cUAKWM652OVFHhrRU+qhPcuWdWbftUNX
	 MOEcPUVU/2MaeQ3nUv2bxdqQW6qPZj+Bx1if5cDDoiuiCL55K5gwyzTWonw0z5UZT1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5A061F00A18;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830294;
	bh=5Tr1tmozLklUXBXtASaa/gyX+l01FxQSpX5u4fOrulc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MYQ/SeOLEdxbd9tLD0XteTDLidxGND1oPocNQ/Oe4i48Dq2nKtpi8BPF8L7brhXt9
	 m34b5F5JUhLQXr6iY4ejogjqsr9rp1v+7MF9o9x8nZhdrvMG5Bj8rt3as4kE+8aJhH
	 tItm2ct1trp8UrAxUaTasXJdbDO6g9HmoazxLIYhpW/nSLqPbFmOZXCCJLk4r7LBYx
	 Og4KEcMC+YYhrDWlD0NiIcb+YznN09Kf/lWmPsfM+wSLjc9VBeiiMCipl2adsz3vtg
	 AxCldWCakCqMDTCOaj3f9fUTA1DF2ED7ZzcURPI/RK2YWlgUc67d3F8YjMeyisqiz+
	 4mCXMHHKD0lYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6422E51A06;
	Wed,  9 Dec 2026 15:31:33 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:31:32 +0000
Subject: [PATCH net v2 3/3] net: ethernet: mtk_eth_soc: reset PDMA TX
 completion index on ring setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mt7620-pdma-net-20261208-v2-3-be0ed4f7627d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796830291; l=1580;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=uzfpu6JXlgWH30+wfK1MWv+psrzCdFCLwQ5PsccZHo8=;
 b=KMrCXcEGArxKXRrrLykM1G7MBxs4erUwO6E0ZW/NBX2JwndGpfyQ+FaFIWtgJISKQJLZ4HvcQ
 a7a7r5CyII8B65awSyQKQccKyzcJqYYB5865mKwhK+6u0l9G0G4bSwJ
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

mtk_tx_alloc() starts a new PDMA ring at descriptor zero. After a
close and reopen, mtk_poll_tx_pdma() still starts at the index saved
from the previous ring. If that slot is empty, the poll loop stops
without reclaiming the outstanding buffers at the start of the ring.

Reset the software completion index when programming the new PDMA
ring. The QDMA completion path uses separate pointers.

Found by code inspection while working on MT7620. With a mocked DMA
index and one completed skb in slot 0 after reopen, the poll function
reclaims no skb when the old cursor is 5, and one with this change.
This has not been reproduced on MT7628/MT7688 hardware.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Link: https://lore.kernel.org/r/20261205172152.3142989-2-hjf3108@gmail.com
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 3a8a2bfd3552..88626e01e1cd 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2773,6 +2773,7 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 		if (mtk_is_netsys_v2_or_greater(eth))
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
+		ring->cpu_idx = 0;
 		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
 		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
 		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);

-- 
2.53.0



