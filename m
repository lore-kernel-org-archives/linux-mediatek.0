Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0249606A32F
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 12:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wax54pGI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpnGtjS3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1WmP/tlmMh9o3UuYZg8dNxTUu4yt8d58rdGqZcZZF8w=; b=wax54pGIEugK0U/4fJslP5J/ne
	wKZTdN5fGij4yxAZiDzCGyq+j8aXhj9FZLkQV9X3/aQZ5vykXBO8F8yX5hJ1jMUvVLC2nWiMIP1qX
	mnszjPXK5FYvw1riDdWPZZYwamgKDz0+YKR2bNvoTJothGVd4ZTbLH3dzhx+lxrVkm539k1j+LSe4
	ycHKGg9zo/dehy6Vm8pUJxiiFaWcE7Vr56hfTiX2Z0LGqLWXt8NmKofZcg4RVzNSY8Y6pYWD62f/r
	0NCKn0rzhLogAbYYCwyQoZpUd6qG9PiCMINQJAtNqj+dm+SYwvq+Y3aQWoKZcB8CuBfpEP6uqxCMF
	EpEu2IGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetCj-00000004m6u-1mge;
	Sat, 19 Dec 2026 12:06:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetBi-00000004lTh-1SH5;
	Sat, 19 Dec 2026 12:05:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C328E61351;
	Sat, 19 Dec 2026 12:05:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681921;
	b=DnXZKZNBcxUxnuBrgCm4g/3DAJaX3WxP7khY+eq0jehSsMoD4+Yxvo3/Q/YAJkhiSMWZ
	 zGJ/9DogKNzoaoWjOrG7slDfR1OJoJ/UbK6OC4WmTNV6NDqD5DEaXDvZU5YyZmy9PlV5A
	 MkWwLnOvwx//eGX0+0v8SzRc+nUYUdNvJBE3SzDcgiIasZeZamiRkuyTpsFYSiHXe7r4h
	 hHjocaTn6wda7q4GRNhnR+/EtxTD5LYFRXIRa1c84N9Hl+sQ9u2DNIZzAeDm/K0mJGi0H
	 Ja47VjDW3wVFvbrnjuMODICH8LkBFrV4oDW5+4usTGw4/Bv/8MNFNA+cuLw00UMcdhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1WmP/tlmMh9o3UuYZg8dNxTUu4yt8d58rdGqZcZZF8w=;
	b=GiQt/l9UN2U/Gj74RgSD7HqAgPHdc2o+EId1sTwhM7m72g3rvjiL2Swfmb+AqmshgHmm
	 PsBAWs130TrZ9uXRgXBkCD944Uo+oR04BmICzdtWKq/9gMJVBkGFyh0O13tx0tMGj3dv5
	 2UaoIE/mcDwUjgpO3AEojBrqF8M5PbuofqQycQfBAgrPGKM19bFxWVPN2KRBUJZn5tevx
	 qs2oEZ/KDbqMZJNDFr7JPf84/BVJOKQ3nJmcqW80y6iFYy3qH2O5AHHoIA73/zszMmv99
	 fByVbrCO+fTSWhKeU2S4UbcZxuX+fNE8u9THMKVcwGE2IlvcoS8dbthTQI7VzBcgSRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8259F1F000DD;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681921;
	bh=1WmP/tlmMh9o3UuYZg8dNxTUu4yt8d58rdGqZcZZF8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LpnGtjS3byjP5W/uWF+tEdpUit2O6uyw15DYEYU6tZbSPQjME9mttT6o0VQg1kRVv
	 7oJy3NaRTwYRqm391X+mx48FH0yex3KNktxdiabSNFUN8S/HGSofPlaHNF1z4O3rPs
	 6bNpXzH5n0aFcf8asnGwu+Ya1b5zrKJ0CLLvI5ueh3S9pGneTtiYBU9twgbr0+VJfM
	 Wphy+Fo4uOBVL+AWFqWR2gpxMUPTVqotopnylNdSG99wp7eqgi8l214B6+B6n4ooT3
	 jWy4m6m/qc06drOIelNDD2GO1B9SXVghgzZZVyYKDs9/wkcHn/c7ydNdsUVJPg6J1B
	 wx9lhehzkgFow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A58155587F;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:16 +0000
Subject: [PATCH net v2 7/8] net: ethernet: mtk_eth_soc: keep XDP programs
 per MAC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-mtk-eth-resource-fixes-v2-7-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=4007;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=/dCjqktKYDEX939ITopx2a40ugRt1/oqLVAapkwJUsI=;
 b=9t/rm/VCIggevNQaTcRkWs1hLRUKxVZFGmmEmlLhi0GQGSRm+ezSz+BKZVhj6moVGXxI7fBKp
 QzksEYQgrHgAE+GoEtwCGehaTFc40oJtCSBuaCTYFw1ikM6LqDKnvx2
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

Native XDP is attached to each net_device, but mtk_eth_soc
stores one program pointer on the shared frame engine.
Attaching to one MAC changes what runs on the other. The
netdev core tracks a separate program and BPF link for each
device, so the pointer also needs per-MAC ownership.

Move the RCU program pointer into struct mtk_mac and use the
RX source MAC to select it. NETSYS v1 has no page pool and
cannot attach native XDP; remove the unrelated program
check from its DSA setup.

An AI code review agent flagged the XDP reopen path. OpenAI
Codex (GPT-6) found this shared-program error while testing
the fix. In QEMU, real BPF links on two synthetic MACs showed
the same program ID on both with the old driver. With the
change, replacing and detaching one program left the other
port's ID unchanged. The test used fake hardware, and kernel
selftests did not cover this driver. No NETSYS v2/v3 hardware
was available.

Fixes: 7c26c20da5d4 ("net: ethernet: mtk_eth_soc: add basic XDP support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 10 +++++-----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index fc8ac7c73cbc..2dd3a3eb205c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2146,7 +2146,7 @@ static u32 mtk_xdp_run(struct mtk_eth *eth, struct mtk_rx_ring *ring,
 
 	rcu_read_lock();
 
-	prog = rcu_dereference(eth->prog);
+	prog = rcu_dereference(mac->prog);
 	if (!prog)
 		goto out;
 
@@ -3637,7 +3637,7 @@ static int mtk_open(struct net_device *dev)
 	ppe_num = eth->soc->ppe_num;
 
 	if (!mtk_is_netsys_v2_or_greater(eth) &&
-	    mtk_uses_dsa(dev) && !eth->prog) {
+	    mtk_uses_dsa(dev)) {
 		err = mtk_dsa_metadata_init(eth);
 		if (err)
 			return err;
@@ -3706,7 +3706,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (!mtk_uses_dsa(dev) || eth->prog) {
+	if (!mtk_uses_dsa(dev)) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */
@@ -3807,7 +3807,7 @@ static int mtk_xdp_setup(struct net_device *dev, struct bpf_prog *prog,
 		return -EOPNOTSUPP;
 	}
 
-	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());
+	old_prog = rcu_replace_pointer(mac->prog, prog, lockdep_rtnl_is_held());
 	if (old_prog)
 		bpf_prog_put(old_prog);
 
@@ -4365,7 +4365,7 @@ static int mtk_change_mtu(struct net_device *dev, int new_mtu)
 	struct mtk_eth *eth = mac->hw;
 	int max_mtu, i;
 
-	if (rcu_access_pointer(eth->prog) &&
+	if (rcu_access_pointer(mac->prog) &&
 	    length > MTK_PP_MAX_BUF_SIZE) {
 		netdev_err(dev, "Invalid MTU for XDP mode\n");
 		return -EINVAL;
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 2778bceeb577..db6fb55bf8cc 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1347,8 +1347,6 @@ struct mtk_eth {
 	struct mtk_ppe			*ppe[3];
 	struct rhashtable		flow_table;
 
-	struct bpf_prog			__rcu *prog;
-
 	struct {
 		struct delayed_work monitor_work;
 		u32 wdidx;
@@ -1365,6 +1363,7 @@ struct mtk_eth {
  * @dma_user:		This MAC holds a reference to the shared DMA engine
  * @of_node:		Our devicetree node
  * @hw:			Backpointer to our main datastruture
+ * @prog:		XDP program attached to this MAC
  * @hw_stats:		Packet statistics counter
  */
 struct mtk_mac {
@@ -1374,6 +1373,7 @@ struct mtk_mac {
 	bool				dma_user;
 	int				speed;
 	struct device_node		*of_node;
+	struct bpf_prog			__rcu *prog;
 	struct phylink			*phylink;
 	struct phylink_config		phylink_config;
 	struct mtk_eth			*hw;

-- 
2.53.0



