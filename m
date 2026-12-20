Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CCB606A338
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 00:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C4Q3VZ2k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gwo1L5Fq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uM7HSeEVCFNmvQB7e2YguAvFTnZtjxXT8XpTHttZ2dE=; b=C4Q3VZ2kv35wrnsQsRKmXRGTl1
	jS1Ibiv2jwGXytraXKRlPPpsg3h7UucJKm1jkTU+EZz1nxAmQop92xirGOMO9nTUICNnmBXgT47Sa
	E0spQLySCBKta/V2nolX1cWK+/9olB/H+0nJHKKRW5zCoNEn9mnTX9PsiUaMgaGtZwrOoWvD4ARGC
	ryQbHPPlLBYKLYy2yYnO9KOvhW6yzA80C8J6nBZMw+O0BcNCoxvq689GCBrplb9gmVbJ11sfFsjLf
	jVNNnZBbULoVDoLk8oDuf71d3WwHBb2+gV1rDceKb+PYBVr4ObsxfypfGxZUrl6hUKt+e8aVZTIZ7
	n/1tlSNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf59T-00000005Uya-3s8o;
	Sun, 20 Dec 2026 00:51:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf59S-00000005UyH-1QRO;
	Sun, 20 Dec 2026 00:51:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 095D8402B5;
	Sun, 20 Dec 2026 00:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8F4B1F000D9;
	Sun, 20 Dec 2026 00:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727909;
	bh=uM7HSeEVCFNmvQB7e2YguAvFTnZtjxXT8XpTHttZ2dE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Gwo1L5Fqav6+IVqek/4YTnyko9QIibBBJ4BVjW50DJLkhMWhWPB+VM2sWauw1awaT
	 2sj4p39s1UFbb6AkOn56/00B9UF2nqrYe4jykCJJiZW5iLrSsLDNy4ZbYthX5A1B9C
	 bnCQjYBYEkaFxlbi0kBxTUmRk4zO0NFmIWT4ljckOCqXuj+zSgGYna74QoKhX4OC1Z
	 x5OnzEUW5Gd086+UqpKtfAu+5IRp9VItrmj4xjuehhJIW8cMbbxEfmqpFKRmXpFLDm
	 OP2SFMgWuY7zckTXAAgLvM8j82gGDUE7GMwsm0GC6X1rMmYqqC9Pq+r3EQCkT9uo79
	 a6gnAQZQCC60Q==
Subject: Re: [PATCH net-next v10 1/2] net: ethernet: mtk_eth_soc: skip page_pool
From: netdev-bot+sashiko@kernel.org
To: sandeeph@loljews.com
Date: Sun, 20 Dec 2026 00:51:48 +0000
Message-ID: <179772790848.3147.8013755229818609632@kernel.org>
In-Reply-To: <patch-9b7210778ac5499368ba933c257d0f9d@loljews.com>
References: <patch-9b7210778ac5499368ba933c257d0f9d@loljews.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: mason-cw.chang@mediatek.com, linux-kernel@vger.kernel.org, angelogioacchino.delregno@collabora.com, andrew+netdev@lunn.ch, netdev@vger.kernel.org, linux@armlinux.org.uk, daniel@makrotopia.org, edumazet@kernel.org, linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com, kuba@kernel.org, pabeni@redhat.com, lorenzo@kernel.org, davem@davemloft.net, linux-arm-kernel@lists.infradead.org, nbd@nbd.name
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The subject line "net: ethernet: mtk_eth_soc: skip page_pool"
  looks cut off.

--

net: ethernet: mtk_eth_soc: skip page_pool

This commit adds a ring->buf_size <= MTK_PP_MAX_BUF_SIZE check to the
page_pool setup in mtk_rx_alloc(). Rings larger than that fall back to
the existing netdev_alloc_frag()/mtk_max_lro_buf_alloc() path. With
current MTU limits every ring still fits, so the new check only matters
once 9K jumbo support is added.

Link: https://github.com/mediatek/mtk-openwrt-feeds

> net: ethernet: mtk_eth_soc: skip page_pool

[Severity: Low]
This isn't a bug, but the subject line looks cut off. It doesn't say
when the page_pool is skipped.

The change only skips page_pool in mtk_rx_alloc() for rings where
ring->buf_size is larger than MTK_PP_MAX_BUF_SIZE:

	if (mtk_page_pool_enabled(eth) &&
	    ring->buf_size <= MTK_PP_MAX_BUF_SIZE) {

SoCs that support page_pool keep using it for every ring that fits.

Seen alone in a shortlog, the subject reads as if page_pool is being
removed from the driver. Could the condition go in the subject? For
example:

  net: ethernet: mtk_eth_soc: skip page_pool for rings larger than MTK_PP_MAX_BUF_SIZE

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/patch-c389a2c7359fa031d97b153db89af4c8%40loljews.com

