Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE55606A32E
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 00:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HI+qT3ni;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQnNJ9HX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tykChJpF3ni7LzABwhTr186w30DOZ/V2bLvyX73SxcY=; b=HI+qT3nikdHgpRpjJ9rSbZbTNf
	NU1QyeIcDRQ1RIoMvZ74NDZb3wo72hlKzHf+iHIuKq5Im9ENVyiyIqnlU29rvuQIuABFK6ZVFfPmW
	dF1jWiFUTaGBPTxYU+sLcJQIzUNb6AdeHnKbUaMiV71T3o/aJi8AqhXNo5Qtk9lbz2dfv0G9HqDLQ
	YN6bfWb8OklpTxbxG+JHjKrXr4gWdL8wFee6L1zaZc0+p0B8C8supQaevcYSA6VjeQHkfm+ME7K3i
	FfX+vQPaoik7/HYkZKYhO2dhkHVGm383P5iyZ3FJC9J8nNjOxP2XiWMCfoe8MGkjbawgIIcZaIl1z
	KJdPmq4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdG9m-00000009HsK-0DJG;
	Tue, 15 Dec 2026 00:12:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdG9k-00000009HrK-1JWp;
	Tue, 15 Dec 2026 00:12:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B512A4554E;
	Tue, 15 Dec 2026 00:12:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797293555;
	b=c5IPecTCbQ3W3q4BTKPZQ8YNJM0c+XDAksI1X91UoqYMZpR3pK4VZiqNxe1RMt94m+Bv
	 UrJuY0T0BhKNDBoKTd93zPn4wiGyhiUBs8EUSKYJUJdoZWJOKQUrs/j5FznTvOhkp7oMJ
	 31JKmDahC1C/BQaCJXvZNP8gYvM9Q1ZaIQ2ov6UkMHF6Dq7+LYbrgwhHrFc/9q5bTDIz7
	 E7PILf2nd3muYjL9pah5XwNiNewK8TkBOuK8uDAKWIdbl97o8P89YXSF9ZgUS/cuCTkWo
	 QyySUvIvEXk1zdfb3k0UqIrRCaDGczHpeE3q9V4w3JZzxln9NyenFTb2BEURLn5SidQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797293555;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tykChJpF3ni7LzABwhTr186w30DOZ/V2bLvyX73SxcY=;
	b=KKIgKX/OCvyDrTss1vePVI4aV7OcOtPGbrzAcCkbCGjHTDMpAgYqWX8mD044xHELYulk
	 NoGThVNzRPgC6yVEPPLwJNnuHoQTmLgY4PnJemaIfZLFkcu1OypHlns+tFgzTNoBGxf0h
	 kSIPO5JF0+kFy/7wttaqz4EQR5LjmVDSj24YACpFsGzakCUb93sRuZg7uC2DtKtZtYEG9
	 jAXPiAOz+U8u0TPZhhd8ms6h7ByNNm2hBtXN4rQd8BLS5bVjkg5PzK9DB8jla5m079ggw
	 S1tIf/g1819taAgruk9PdjSZD2WFCICG98CUg9vc31+Oe8M8H5XS/16kA1HSqea/UVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E47751F01565;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293555;
	bh=tykChJpF3ni7LzABwhTr186w30DOZ/V2bLvyX73SxcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZQnNJ9HXWbE/Iva/n1ijL/gDLxLLqKRLrCbc0McctKKUV/bh0OnUGuBdIzwskok8K
	 quyC2qDYT7ziG7z9D55r7KxI4q/MqSsFHBsYG0qycqPCfWmB2VAA+HTlqbBkYxeo+x
	 LuuSnG01TFqeMU05pqa9ilVk7kbNStabPHpXY2OxiWFJDJvsoVejecwKGcpaJxyHTW
	 bnvEV/nWaMrTSBtbs+U/wALnnvqAUi6BH17ju4+bPvcn5WXJVyp1xe8B8/kUxl8mbv
	 2AbbhiBHdFTxZJu4yLmSH3vhOtBkt9bcyH9JiB6Z8vSysCg1vJyq7quEGq/MCiRB2F
	 fiBMaGIn9g5/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DD0653E12;
	Tue, 15 Dec 2026 00:12:34 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:12:31 +0000
Subject: [PATCH net 1/3] net: ethernet: mtk_eth_soc: allocate DSA metadata
 before starting DMA
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-mtk-eth-resource-fixes-v1-1-e5e84e87f940@gmail.com>
References: <20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com>
In-Reply-To: <20261215-mtk-eth-resource-fixes-v1-0-e5e84e87f940@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797293553; l=4049;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=aRW462MoP7f8o8MTcGjQL3aReHZqKTYB7914qjlMNaQ=;
 b=xp1Ha3+VVHazeYiNFIqn7XJbl3Xx3um2K+FHvMz8oJrvh+sbdbSa5BSDWQVP0Pyn0sPVqxjrM
 76IVcVYwh9qBKIiVQsygj9VNB1H9L3KCj0D+hM/dhxf1E56QpsosvTH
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
Cc: Stefan Roese <sr@denx.de>, =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

On NETSYS v1 with MediaTek DSA untagging, mtk_open() can fail to
allocate a metadata destination after starting phylink and the TX
queues and taking a reference on the shared DMA engine. A failed
ndo_open does not set IFF_UP. Closing the interface therefore does
not call ndo_stop to release the PHY and the DMA reference.

If the PHY is still attached, a retry can fail with -EBUSY. On a
fixed link, the next open can take a second reference and leave DMA
running after the last close.

Move the allocation ahead of the PHY connection and DMA setup.
Keep the existing per-engine cache so a retry can reuse the entries
allocated before an error. Leave the register writes for interfaces
without hardware untagging in their original place.

The MT7620 DSA RFC included this change. Split it out to fix the
failure on existing NETSYS v1 devices.

I found the failure during code review with OpenAI Codex (GPT-6),
which also assisted with the fix, tests and commit message.

I compiled the driver's open and stop functions in a host harness
with stubbed netdev, phylink and DMA operations. On NETSYS v1 with
MTK DSA untagging and no XDP, fail each of the seven allocations
in turn, retry the open, then close all open MACs. Repeat with a
second MAC already up. Before this change all 14 cases left a DMA
reference. After it all 14 balanced. I did not inject faults on
hardware or run kernel selftests.

Fixes: c6d96df9fa2c ("net: ethernet: mtk_eth_soc: drop generic vlan rx offload, only use DSA untagging")
Link: https://lore.kernel.org/r/20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 48 +++++++++++++++++++----------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 6c8b039fad41..cb8cc2f33be6 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3552,6 +3552,28 @@ static bool mtk_uses_dsa(struct net_device *dev)
 #endif
 }
 
+static int mtk_dsa_metadata_init(struct mtk_eth *eth)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
+		struct metadata_dst *md_dst = eth->dsa_meta[i];
+
+		if (md_dst)
+			continue;
+
+		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
+					    GFP_KERNEL);
+		if (!md_dst)
+			return -ENOMEM;
+
+		md_dst->u.port_info.port_id = i;
+		eth->dsa_meta[i] = md_dst;
+	}
+
+	return 0;
+}
+
 static int mtk_device_event(struct notifier_block *n, unsigned long event, void *ptr)
 {
 	struct mtk_mac *mac = container_of(n, struct mtk_mac, device_notifier);
@@ -3610,10 +3632,17 @@ static int mtk_open(struct net_device *dev)
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	struct mtk_mac *target_mac;
-	int i, err, ppe_num, mtu;
+	int err, ppe_num, mtu;
 
 	ppe_num = eth->soc->ppe_num;
 
+	if (!mtk_is_netsys_v2_or_greater(eth) &&
+	    mtk_uses_dsa(dev) && !eth->prog) {
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			return err;
+	}
+
 	err = phylink_of_phy_connect(mac->phylink, mac->of_node, 0);
 	if (err) {
 		netdev_err(dev, "%s: could not attach PHY: %d\n", __func__,
@@ -3676,22 +3705,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (mtk_uses_dsa(dev) && !eth->prog) {
-		for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
-			struct metadata_dst *md_dst = eth->dsa_meta[i];
-
-			if (md_dst)
-				continue;
-
-			md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
-						    GFP_KERNEL);
-			if (!md_dst)
-				return -ENOMEM;
-
-			md_dst->u.port_info.port_id = i;
-			eth->dsa_meta[i] = md_dst;
-		}
-	} else {
+	if (!mtk_uses_dsa(dev) || eth->prog) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */

-- 
2.53.0



