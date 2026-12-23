Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F354606A6B6
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 08:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xQ9LPjVQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPm//jhj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VYAo0/fyVQzw2jYUkUGMfqCbbVd6B0tkq3Zgfe4+2XM=; b=xQ9LPjVQxOHD5exgRbZzD8V6UM
	kqH1kPhO0LkD+WTDOhmC5QDe540k5w6AU/yqKPz8iMZ2mPcr1hfUcTGH97abAIY4T8uAzt2ZUJGVn
	uSX11qRkH/zOj2lamuMG6zMdurx4Pxc6N+iF6gVqIxBMTINVI+5RMgxUIwOJiw4SPCLXHZG4C2nNj
	w1TnftXYmVhkueJNqXqtzCcWJDLWgUNnt2DK4I6N80XgmZIxNC/q6ZB9k6kew+91RfpCWl9Rb5Po9
	DO78lUsmo9qEqT9m0INbRXohNOGcH85U6yUPL0kLLE0ztCiAAl1YXb1PclQg9LxYua58cAmwUmL28
	DY5+1KBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI4k-0000000Cq5V-3WKK;
	Wed, 23 Dec 2026 08:51:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI4j-0000000Cq4B-174C;
	Wed, 23 Dec 2026 08:51:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E65AD444A4;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798015916;
	b=BnUeGUUCT0C26c52Cds4KTxcnphdQpe2JeFCbTajckUb8tDICCL0QBPha+lTZ2w9wp3w
	 LmeccoUc4ScP0C9Qb/TsIwMa79owimkje3/FC2j3ns5TqC4Js/YDZq2ewT5AKIKzpNuwT
	 fJWGdChMiODfH+tb1eJoNSUNqEjQKLqkVkQmaHx4cD6wVjfw0G4tgIkf0wk48722+4Lkq
	 YvCO14AomHGQvmGuY99qyHQuNsJKFdICJCUCGc33PfbFCkBG8bs9XpKDELkDaGNuRWzhQ
	 ZrhZKDDIj+zO9AaAOlBIIkly42TEppM7WDBRZ91uiw9eIKwIPm2Gp4Vh+mzCo9pQbrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015916;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VYAo0/fyVQzw2jYUkUGMfqCbbVd6B0tkq3Zgfe4+2XM=;
	b=I4XEIu2znJ4/AKSZAkfgjikDE3jPr0UccseejXe4/+MIZq/qred1HWJRl4CUMBknMEAW
	 gUXF2hIYS/n9j1/+65J9yBFWK8St6bBVgksJqoqNIBkIM3tjmN4gWo3v0rHMVyY9UwD0G
	 Dxt12Bt6FiBQsGJJrc6//Sfky24vehtfXTAQsYfyq5qjQkgBoHSeuOZ2khPbwd99vaeVj
	 c8Cuc9YxwEIZyYaxj1UK+jfGaoLWXylq/ViUoiW0pouMVKUwpI6glDM5SnRNlIUTWSo74
	 PIMvfxhkDX4fkK3M7qdf1z3YhGiXlkbN7vqAea9uNKp6nPFHr2tX36T8d2tZ0D3LMzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 392291F000DB;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015916;
	bh=VYAo0/fyVQzw2jYUkUGMfqCbbVd6B0tkq3Zgfe4+2XM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bPm//jhjytECHudAFM3/tfLtyRkUFfzIOJbVYwF4ne6srZiR6rEYjCTMar3djEwbz
	 z+CmnsJSpZ/96vxm5yBXmqZe0C4hRBZe/bGOpdg4xIlpZQEew+PyXjDEkW+q6jJu/+
	 OrW32i7SBbKC0bkVnGtTHXkvhHmqG4sJK+tjR6jUvpx5ZMJZIhIZfzQIX5ARmI4c4R
	 qssUQNWOJ/cxOhC10uhvsqIzl36vJ8N4ZpoDNvMd3j+lvzjlDUEtO67dwqCy8TIPCB
	 +BfKFEY8W475jnp96rr7IzvATbi5jDx/0zNGtUT1lVk+9q1t82G9cvEEIGFxkTt3sC
	 xObKJt2sgIKIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7D9856EA1;
	Wed, 23 Dec 2026 08:51:55 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 08:51:50 +0000
Subject: [PATCH net 1/3] net: ethernet: mtk_eth_soc: check PPE L2 table
 initialization
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-ppe-fixes-v1-1-a77496249fd8@gmail.com>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
In-Reply-To: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>
Cc: netdev@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798015914; l=1139;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=9/AyM9Kl9y5JJvhAf0Nv4INBlloqZFb2Z6UmgADIlH4=;
 b=HMq9o7YhD5qzV7VObE02MNRS48Rt5XtmBcf8ed/wD+iBiN17KEp2lPBLrD0YPHbySnqffreeC
 hOAuocb0hTwCwLwALFa7cWyMyNY5H5nXdmAhdikgBhDkZt6BxQI3DfE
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

Stop PPE setup if rhashtable_init() fails. The later allocation
error paths and normal teardown both assume a valid L2 table.
The caller already handles a NULL PPE and unwinds earlier instances.

OpenAI Codex (GPT-6) assisted with the change and testing.

Fixes: 33fc42de3327 ("net: ethernet: mtk_eth_soc: support creating mac address based offload entries")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index c60aac7fcf03..5f9021c3adea 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -889,7 +889,8 @@ struct mtk_ppe *mtk_ppe_init(struct mtk_eth *eth, void __iomem *base, int index)
 	if (!ppe)
 		return NULL;
 
-	rhashtable_init(&ppe->l2_flows, &mtk_flow_l2_ht_params);
+	if (rhashtable_init(&ppe->l2_flows, &mtk_flow_l2_ht_params))
+		return NULL;
 
 	/* need to allocate a separate device, since it PPE DMA access is
 	 * not coherent.

-- 
2.53.0



