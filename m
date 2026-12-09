Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D28606A6A4
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 18:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Klm8JSA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D30t1ZzC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EF4npeXtxT3msSUyFhiNqdKdyuqCwKV8P/zGc8MYfF8=; b=0Klm8JSA/R5PFfhhV5p5mhvIAH
	PwPWYj96AbTaitlYVK5BHYcYp1y1nY/cBIuytpSvIfnZHjFy5TDMvQ04vIujyoeg7Y0/E3lWI5vEX
	jasy2YedFtIOgW8529LHf8reY4kD7GH+AcyTMtmDNbhqSPlVsA/wbPuN80p1NHUd/r8piUDUsJb5D
	guzUIAO+m2JJKL2JRcPmcZTIloU465yubIuR2fZ1dGa3mWgMmub0gzAHaTptnsQmrWgBWRwCIv18T
	ck1oM7y0aDnhqttb8HeyyP9Y+1by1uE3uKShO3xi/ku3nd7Da4cBZRdQegwPQF0n2C0QK9qzQbHlk
	lpP8nVbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeJ-0000000Czpp-1ux7;
	Wed, 09 Dec 2026 18:44:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMeH-0000000CzpS-3hAs;
	Wed, 09 Dec 2026 18:44:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9B2560624;
	Wed,  9 Dec 2026 18:44:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1441F00936;
	Wed,  9 Dec 2026 18:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841856;
	bh=EF4npeXtxT3msSUyFhiNqdKdyuqCwKV8P/zGc8MYfF8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D30t1ZzC4heKzP9gj35nUvE0wcO8W2Tv+LUntvKddZVJQKUowG8YQUOWqa+I/4Bcb
	 cB47N1G+7VIkJRjpWeTXM8fUHGmqhL52kGgJsgQrD5x+w+vrVJv6ia3IcpQpHHsd0A
	 2bEp8gPDYe9PZ+HmSW7zMCbnNDhK5Faa3yhadeLSwvo4/0xIhgUE9FC875hUVFo/mM
	 U4FJmGKZjAJH25Fj/oAcWhKu9271M8fRgrU0CorLD1bK52KTtO9VhGwAX7KzJ/KVTc
	 i5vrS/mb6DNkoaNdQR55ngtJJ5Ia29gcWLYLcBowEtgjDZ1nZj6Uf3btEW2Aedbsyd
	 6BAEgtSBYmSfA==
Subject: Re: [PATCH net-next 01/13] net: ethernet: mtk_eth_soc: reset PDMA TX
 completion index on ring setup
From: netdev-bot+sashiko@kernel.org
To: hjf3108@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux@armlinux.org.uk,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
Date: Wed, 09 Dec 2026 18:44:15 +0000
Message-ID: <179684185501.3148.11968031571601709602@kernel.org>
In-Reply-To: <20261205172152.3142989-2-hjf3108@gmail.com>
References: <20261205172152.3142989-2-hjf3108@gmail.com>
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
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "net: ethernet: mtk_eth_soc: reset PDMA TX
  completion index on ring setup" explains the mechanism but not how the…

--

net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup

This commit resets ring->cpu_idx to zero in mtk_tx_alloc() on PDMA-only
SoCs, alongside the existing reset of the hardware CPU and DMA TX indices.
Without it, mtk_poll_tx_pdma() resumes from the software cursor left over
from the previous ring.

Link: https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d

> mtk_poll_tx_pdma() resumes from ring->cpu_idx, and that field is only
> ever written by the poll function itself. mtk_tx_alloc() resets the
> hardware CPU and DMA indices of a new PDMA ring, but leaves the software
> cursor at the value it had when the previous ring was torn down.

[Severity: Low]
The code change looks correct. Could the commit message also say how this
is triggered and what users see?

As far as I can tell, any close/open cycle of the DMA rings on MT7628/MT7688
triggers it. That covers ifdown/ifup and the reset and recovery paths that
call mtk_stop() and then mtk_open(). The ring setup path is:

mtk_open()->mtk_start_dma()->mtk_dma_init()->mtk_tx_alloc()

After the reopen, mtk_tx_alloc() allocates a zeroed ring->buf, points
next_free at descriptor 0 and resets the hardware DTX index. However,
cpu_idx still holds a stale value N, so mtk_poll_tx_pdma() starts at buf[N]:

	cpu = ring->cpu_idx;
	dma = mtk_r32(eth, MT7628_TX_DTX_IDX0);
	...
	while ((cpu != dma) && budget) {
		tx_buf = &ring->buf[cpu];
		if (!tx_buf->data)
			break;

The loop breaks on the NULL tx_buf->data, so descriptors 0..N-1 are never
reclaimed. free_count is not incremented for them, and
netdev_tx_completed_queue() never reports their bytes. BQL accounting then
stays unbalanced, and TX can eventually stall or hit the watchdog.

Once new transmits fill buf[N] and beyond, can the poll also unmap and free
skbs from N onward before the DMA engine has sent them?

This patch carries a Fixes: tag. Would it help stable maintainers to have
the trigger and the user-visible effect spelled out in the message?

Also, the Link: tag points to a commit in a GitHub fork rather than a lore
discussion, so it adds no review context. Is that link meant to stay in the
final commit?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205172152.3142989-1-hjf3108%40gmail.com

