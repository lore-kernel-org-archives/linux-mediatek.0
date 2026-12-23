Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C0860A3839
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 00:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UA6u55I2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7qv+xmM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I+Yzfrnw6l/t99a/1nF8L7tBmmN/DfmPMA7Q4KU/ias=; b=UA6u55I2rSRfqKo6wp2CnHH0+6
	Ex3drFm/Q2UtHI70tOdiznP8ZFA22PL6UXY7kiXGldScFYs7OxXQDtybpCdoC84BuZoUnyHgb1cXT
	CEnaS41JeSttspry9mnvB4F+sEKWKO69OLyyrZ3J51CzVLafBgz95MPwlsGcMtTaw3ZRj0EDUK/Hu
	TkxSvfvnaCosu6JLHHNVW6rdXYonao6B4oJdud+SNpWJ9JE8AU37FdZuAsWn4uFwF3Nks/CdPgksG
	fBIsZesuTfxThHWYAdwe47pfAfOk3lPfaVxB1K6jqAOvWR13B2TsX5zZnsuz4FVUrT8QES8BlAUY/
	oz1AACbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJD-0000000BrkK-0okO;
	Wed, 23 Dec 2026 00:34:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJ9-0000000BriO-3IX7;
	Wed, 23 Dec 2026 00:34:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C41944EEE;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986059;
	b=ddLAzVdXvOV2Qs4LyoOBkLmtuSQO6Q3tFTalap0/8LA0stpNffyPcqwtkTcKetli1jzK
	 F8A23924HGVrXq8qp1bh+OuQhKm+USUVrYRu0UVoYVnHEh1iqklUcE3OorARitrpaGCPP
	 o3PTnls1frTdYSNIg851L3dWTczu2BeZi7d8YcThOfaGftUkvrE1Noo3X3AX0eQKEfiZn
	 uYl7dBFMx1kpBtVEjefkRMAQWa5srkP+OrLd2OpaBVKbCMKubprd7ydFFwqe/ryDNzjEj
	 xT55EkKK8W0Zwcpq2K81/332JGBBORe/3HXNcFtmlxbbWbKNgvEu3JSDCQJwcHhm+ew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I+Yzfrnw6l/t99a/1nF8L7tBmmN/DfmPMA7Q4KU/ias=;
	b=Gqy9JSprOpZk2XbX1Bm9kJ0iuZrqxLN7WJOrx894QhJod7xpCTWvVi0ohOIAxcdO3geo
	 MI8vLlkucHHCgKKmoFqAUCbXTnutJ/xxL+1+wNU1JZ0vZ6/hda+BLbUU5hHfweaAx16/Z
	 My/yN660zSjr7sVTa0HuB+0bp7FSGX2O9Za0PHdpqc7LjM6UYbL9Xffq0k8rp9v2s6UIT
	 DPgZLrhjpiave37oOq4w4/dHs/Js/u2kQs2lXFEPPdOhDzr+dh4TRmSpmpuE0zwLQGSfh
	 yxrfZlrkQCJ7GALJb+J7gG0hVl8j+tuoNNwTSQpUIW6yiJ2ar23j+IRRlaHnh/1VGoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D12C1F000DC;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986059;
	bh=I+Yzfrnw6l/t99a/1nF8L7tBmmN/DfmPMA7Q4KU/ias=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K7qv+xmM0xEudFUGddjt7wVMhnNZ6y+rQIHmIb44gqrXkZkoRqcY9WH+t2xzSLpiE
	 t21shjYEAifCPUObtZwrcO5WKGymPj5lpapOxxx8sNDN3DPQOVM0RvSOBvxV2JbZPL
	 xM40Z9pZxVfso07JcZaGKutatwmtDHM1NLcFW+iW6f9WiYcO2P7qrPy9gB9lnOsc+s
	 ZfJIGgKDcMlmPCql2iYp9dBn43n4RXOKF2M5EIGIENxThDcCfMvnwGh6La8h6a8vxv
	 eU4r5GFs5eyVutOPijL3ivhVl75LgQLn/kKcBeVaOr3Gdi+iGNV/Nt+8LQCmCDugu/
	 r28XtkQsGE1dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF13256C7B;
	Wed, 23 Dec 2026 00:34:16 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:11 +0000
Subject: [PATCH net v3 2/8] net: ethernet: mtk_eth_soc: track DMA ownership
 per MAC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-eth-resource-fixes-v3-2-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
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
 Stanislav Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=3348;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=eGrirOh00YaCrfURFlEWRMRulmi+iDkcBsBlGpu/kPo=;
 b=fUU4Z0JXXIoB23gX7r6pBxI0MMtKR7SdusHtZm4bfA5R204URmw+YqfZeStRe0Zatp6lS6D3W
 TyjRIUWaMnhDiLU4WDqAd7RwN3BCg6hp0RC692f/UDZtJQsjYpT7oQm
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
Cc: Stefan Roese <sr@denx.de>, =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, Piotr Kubik <piotr@kubik.pl>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

During reset, mtk_pending_work() stops the running MACs directly,
leaving IFF_UP set. When a reopen fails, dev_close() calls ndo_stop
again. A second stop can underflow dma_refcnt or stop the shared
engine underneath another MAC that has already reopened.

Record each MAC's reference after the last fallible step of open.
Check it before stopping phylink or dropping the reference. The
global count alone cannot identify the owner. The guard also covers a
close after a failed XDP reopen and an interface already stopped
during driver removal.

For stable backports, this patch requires the preceding patch,
"net: ethernet: mtk_eth_soc: allocate DSA metadata before
starting DMA", on trees containing c6d96df9fa2c. That commit
allocates DSA metadata after acquiring the DMA reference. Without
the prerequisite, an allocation failure can still leak the
reference even with per-MAC ownership tracking.

An independent review with Claude Opus 5.5 identified the extra stop.
With OpenAI Codex (GPT-6) I reproduced it in a host harness using
the driver's open and stop functions with stubbed PHY and DMA
operations. Failing the second PHY connection after reopening the
first MAC disabled both NAPI instances. With this change the first
MAC keeps its reference and NAPI until its own close. I did not
test the failure on multi-MAC hardware or run kernel selftests.

Tested-by: Piotr Kubik <piotr@kubik.pl>
Fixes: 656e705243fd ("net-next: mediatek: add support for MT7623 ethernet")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 8 ++++++++
 drivers/net/ethernet/mediatek/mtk_eth_soc.h | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 31f056ff75ee..8880416632ec 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3718,6 +3718,7 @@ static int mtk_open(struct net_device *dev)
 		refcount_inc(&eth->dma_refcnt);
 	}
 
+	mac->dma_user = true;
 	phylink_start(mac->phylink);
 	netif_tx_start_all_queues(dev);
 
@@ -3768,6 +3769,13 @@ static int mtk_stop(struct net_device *dev)
 	struct mtk_eth *eth = mac->hw;
 	int i;
 
+	/* Recovery can close a MAC after a failed reopen. Removal
+	 * can also stop a MAC that is already down.
+	 */
+	if (!mac->dma_user)
+		return 0;
+
+	mac->dma_user = false;
 	phylink_stop(mac->phylink);
 
 	netif_tx_disable(dev);
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23bea..2778bceeb577 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1362,6 +1362,7 @@ struct mtk_eth {
  *			SoC
  * @id:			The number of the MAC
  * @interface:		Interface mode kept for detecting change in hw settings
+ * @dma_user:		This MAC holds a reference to the shared DMA engine
  * @of_node:		Our devicetree node
  * @hw:			Backpointer to our main datastruture
  * @hw_stats:		Packet statistics counter
@@ -1370,6 +1371,7 @@ struct mtk_mac {
 	int				id;
 	phy_interface_t			interface;
 	u8				ppe_idx;
+	bool				dma_user;
 	int				speed;
 	struct device_node		*of_node;
 	struct phylink			*phylink;

-- 
2.53.0



