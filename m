Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841B6606A6B2
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 00:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4m5uYrxq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKYDHPzB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FiSD6Q1Aryg0gsGuSZIUcjT5BQs9KcAsFVykkke8FUs=; b=4m5uYrxqRE9SLedeESs6jniGye
	ST04UEe/NfKPQfQlhTxFjj81RfwR38RDyvBJvReWovDPIJ39K8rin21agYAp4kFcQBYp9a2mhZw8b
	AMGIXBUsspTU/WGtbfi05aQYdj/2gB2dM2klwp2wIqTp6SvCx3Cd1LdDM4kBOZZ5gqutpr7IMqJhN
	6RjN2RKCPp6j+UUoMC01qYXlo3csyJ+76sh/wVHttHIkIOqoTrM3z73/RbS1H0s5pwFvFRZqbcKwV
	hIhFIKpyV/yS5sA3PaiQYE/ItqfaAG+ZsPy5Mh78Z/sKDau5jIddKi6HdGY5fYMSsIOOM47dt2qv4
	EiLuSClA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJD-0000000BrkO-13Ee;
	Wed, 23 Dec 2026 00:34:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJ9-0000000BriS-3sd9;
	Wed, 23 Dec 2026 00:34:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7593044475;
	Wed, 23 Dec 2026 00:34:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986059;
	b=emla3R6M4tBXGHa8hXujOAtKh3LjRmaPka5rgg8m6gcVHzo+OSm6AthiS7GhmXtDGjD9
	 vkLogG5KEaGnPTcYrVrpUyuBFP8I4I/fvqT5lvhXEpPmVSG3bje5fdRMxk2iobuNip3Ch
	 PAW7l2Nwg3VhfbbZDR2/vjfgUzxBr09MvMCkLZBwYiEPNmDxgVcRoVqaF+Fubih8SNTOJ
	 9+0e7692NZQc3nsfOau7ptKkiOxlOmPZNEiVxhr0aXigUavVI7Be1bgga4kyTyfvoNHAF
	 ooFJthDlxdqfP72nssaEJpKYdBtuDQKPpO+Oo032YcwzP7WmeGuU5MZ15p/boSy9ynQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FiSD6Q1Aryg0gsGuSZIUcjT5BQs9KcAsFVykkke8FUs=;
	b=Wm+VgBL97C8n04EhXI4x4u1OlJHD73x70Tgrx/3epyYC/z67uR/sQgS3HuUTN6phakou
	 kql7P/vmc4GfMkWlVYaM9W7+ex19umac2DK5RcFPbjooKfm3VYLZb41m/rBZV6ig0F4Uw
	 fZw1pDMwFQJJ3PkFPxtDe+sn2XEYCvYOKBLrX3LDFai0rXjhivMoR6aInyrC+ikUO9/jK
	 Ho9DwBsYy7nwdM2sPoIH+iWHbq5zOvgDg7XJExIZ41hBJCJVfVZahyLVJKC48uOPGI87a
	 9Kzn4zecNpImJvnIlrUzKN7eqU2TXSzJ+wFrJC+z81/+4ZgDVFdfj4eWLGyordgsMow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65AA71F000DE;
	Wed, 23 Dec 2026 00:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986059;
	bh=FiSD6Q1Aryg0gsGuSZIUcjT5BQs9KcAsFVykkke8FUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eKYDHPzBf28twHAz4XB5MODob0b1ORjGkyP0RXC1XwFBY1pNMDbggh2Wn/KSfyTcu
	 IgL9KVlp6z03ZKJKnFPkHYlk0WExzV1wwrZ02x0RCqefETc8Ca6wS0nlAWIYkH24Xr
	 nfP2+Ovt1N+RhfAoRXCJO4zbNZLAV9vTCOfX7f4AurY36kfg0365vITlPu6qG2vz2V
	 Zgijr/3T3Aovoa3y73VTYAFT9/1e/Inr224lmQVrmCgFtdEjEeoxHh0udVG6QDx8Hh
	 cQwZ1fQJuvZHvOyneOOEb+52djA3k94eublZvo/I5DSTSY6OycSIOond9vfJSukmOb
	 LNzjwzHkSj9zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE2C256C8B;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:15 +0000
Subject: [PATCH net v3 6/8] net: ethernet: mtk_eth_soc: update XDP without
 reopening the MAC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-eth-resource-fixes-v3-6-1d01af3e6104@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=3360;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=6QW9I3pAFn3rRZ6wYr3O5j+r7s3ElNh+AnStQeHqQeI=;
 b=NMvB9nL+NAW7jwKSvQPW3ILpv+vL4Kx8Tz5vpR0tfZ7JaL0dc3+kz3RA2lTuae128r18XfQaR
 mNn1IA2acFxDUdzAgrUGPUhDdbQ75lN4nf8zmriZFr3rypzO/3TTOqt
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

The page pool is shared by the MACs. mtk_xdp_setup() stops and
reopens one MAC when enabling or disabling XDP because the pool
DMA direction depends on the presence of a program. If reopen
fails, IFF_UP remains set while that MAC has no DMA ownership.
A sibling MAC can keep the shared ring alive and wake that
port's TX queue. If the last MAC later closes, XDP redirect
may still reach an already freed ring.

Create page pools with bidirectional DMA mapping from the start
on NETSYS v2/v3. Program changes can then use RCU replacement
without stopping either MAC. Reject native XDP on devices
without a page pool. Detach succeeds even if the device has
subsequently changed MTU or HWLRO state.

An AI code review agent reported the half-open state. OpenAI
Codex (GPT-6) confirmed it with a failing-reopen stub and
IFF_UP still set. A QEMU test with real BPF links attached,
updated and detached programs while two synthetic MACs were
up. After this change no stop or reopen occurred. The test
used fake MAC hardware, and kernel selftests did not cover
this driver. No NETSYS v2/v3 hardware was available. Using
bidirectional DMA for ordinary RX traffic needs hardware
performance testing.

Fixes: 7c26c20da5d4 ("net: ethernet: mtk_eth_soc: add basic XDP support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 27 +++++----------------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 5fb4631b2a4d..f8d36e0271d3 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1918,14 +1918,14 @@ static struct page_pool *mtk_create_page_pool(struct mtk_eth *eth,
 		.pool_size = size,
 		.nid = NUMA_NO_NODE,
 		.dev = eth->dma_dev,
+		/* A sibling MAC can enable XDP_TX while this pool is live. */
+		.dma_dir = DMA_BIDIRECTIONAL,
 		.offset = MTK_PP_HEADROOM,
 		.max_len = MTK_PP_MAX_BUF_SIZE,
 	};
 	struct page_pool *pp;
 	int err;
 
-	pp_params.dma_dir = rcu_access_pointer(eth->prog) ? DMA_BIDIRECTIONAL
-							  : DMA_FROM_DEVICE;
 	pp = page_pool_create(&pp_params);
 	if (IS_ERR(pp))
 		return pp;
@@ -3815,35 +3815,18 @@ static int mtk_xdp_setup(struct net_device *dev, struct bpf_prog *prog,
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	struct bpf_prog *old_prog;
-	bool need_update;
 
-	if (eth->hwlro) {
-		NL_SET_ERR_MSG_MOD(extack, "XDP not supported with HWLRO");
+	if (prog && (eth->hwlro || !mtk_page_pool_enabled(eth))) {
+		NL_SET_ERR_MSG_MOD(extack, "XDP unavailable on this device");
 		return -EOPNOTSUPP;
 	}
 
-	if (dev->mtu > MTK_PP_MAX_BUF_SIZE) {
+	if (prog && dev->mtu > MTK_PP_MAX_BUF_SIZE) {
 		NL_SET_ERR_MSG_MOD(extack, "MTU too large for XDP");
 		return -EOPNOTSUPP;
 	}
 
-	need_update = !!eth->prog != !!prog;
-	if (netif_running(dev) && need_update)
-		mtk_stop(dev);
-
 	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());
-
-	if (netif_running(dev) && need_update) {
-		int err;
-
-		err = mtk_open(dev);
-		if (err) {
-			rcu_assign_pointer(eth->prog, old_prog);
-
-			return err;
-		}
-	}
-
 	if (old_prog)
 		bpf_prog_put(old_prog);
 

-- 
2.53.0



