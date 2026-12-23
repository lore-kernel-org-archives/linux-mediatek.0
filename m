Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BF4606A33A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 12:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R6r+kHFK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxaCj3e5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3muBphi5XJodZ6p4uNe8UqbYfKJVH3HCju4nAQOIE4s=; b=R6r+kHFKZ5SUvdqasRcW27qjQK
	rtgGMbuETxn/G5mIy2U142AhgH1xY0twNy1M28y3chWkef1fAWuwieUpLnGsrHYeT9Y/QUs+xPTee
	UtM0MVW7fOd+vmXEjfBPRizcGN4cQXihjosrS4BEo5EBXKxOVaZiLDGOBphJOwVfjBQ43HLqbxv0M
	bJxn1pYPAu1Lhqem1buixwaPSs0Z/Or6uRxq6Ff9C+qWakpWaCf+Jf0tGRAhAUD1P/K0VHku9Lfiy
	bS64Vwui6e/DPfF6t+q4kmggvQeRrI0wrsEg3ffJnB7R83UQwQU55ZUvjpCYynLqJsa6f4xfwWinX
	vgyHjjOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLtV-0000000DOxC-3ZRR;
	Wed, 23 Dec 2026 12:56:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLt4-0000000DOdS-2GF8;
	Wed, 23 Dec 2026 12:56:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BBE8861B20;
	Wed, 23 Dec 2026 12:56:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EE41F000DB;
	Wed, 23 Dec 2026 12:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030569;
	bh=3muBphi5XJodZ6p4uNe8UqbYfKJVH3HCju4nAQOIE4s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lxaCj3e5dpVnidHe+gq8M0SOyzmcnX/Jvu47lTm5Zb25BpoDUhdi1jaRlb21/M8JS
	 nMwCfcUALFvrIOSaKew2Mmr091bfg/XT5LMjj7dk1iEcXJPSfdZnS90l86EYGdagnA
	 0OPhyOPmISmKfNkVL+a6ZuNtlrmgUO1PNcodGLfYV751QVDTgLA5WWTswKtQ8++UDf
	 5QjJ+q1fy/kjGduRzKXmtkr3QCX0FYzxM889iP19tsojGT/GImnVjdgT0H6+rnZpIT
	 ghSn4009SutFwvpPvQGC4isiq+N4Q5kGSKFR1T0TovYY8DpxagzJoZ9iQbYDQ9nX3w
	 drfpYrZUqZZPw==
Subject: Re: [PATCH net v2 8/8] net: ethernet: mtk_eth_soc: gate TX on per-MAC
 DMA ownership
From: netdev-bot+sashiko@kernel.org
To: dormancygrace@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux@armlinux.org.uk, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, sean.wang@mediatek.com, sr@denx.de,
 arinc.unal@arinc9.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, john@phrozen.org, bpf@vger.kernel.org,
 igvtee@gmail.com, piotr@kubik.pl, linux-arm-kernel@lists.infradead.org
Date: Wed, 23 Dec 2026 12:56:07 +0000
Message-ID: <179803056754.179043.693832520955950379@kernel.org>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-8-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-8-0723d5df86db@gmail.com>
X-sashiko-severity: Medium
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message describes a failure that the current code
  already prevents.

--

net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership

This patch sets and clears mac->dma_user under eth->page_lock in
mtk_open() and mtk_stop(). It checks dma_user under that lock in
mtk_start_xmit() and mtk_xdp_submit_frame(). mtk_poll_tx() now only
considers and wakes queues of MACs that still own DMA, also under
page_lock.

> A reset can stop one MAC while another still owns the shared DMA
> rings. If the stopped MAC fails to reopen, mtk_poll_tx() can wake
> its queue from a completion on the other MAC. The core closes the
> failed MAC shortly afterwards, but TX and XDP redirect can run
> before that close. The failed MAC must not submit through its
> former ring ownership.

[Severity: Medium]
Can this scenario happen in the current tree? mtk_pending_work() sets
MTK_RESETTING before it stops any MAC. It clears the bit only after the
reopen loop, and that loop includes the dev_close() of the failed MAC:

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_pending_work() {
    rtnl_lock();
    set_bit(MTK_RESETTING, &eth->state);
    ...
		if (mtk_open(eth->netdev[i])) {
			netif_alert(eth, ifup, eth->netdev[i],
				    "Driver up/down cycle failed\n");
			dev_close(eth->netdev[i]);
		}
    ...
    clear_bit(MTK_RESETTING, &eth->state);
    ...
}

So the whole window from the failed mtk_open() until dev_close()
returns already has MTK_RESETTING set. Before this patch, every TX
entry point refused work in that state:

  - mtk_start_xmit() dropped the skb under page_lock.
  - mtk_xdp_submit_frame() returned -EBUSY on entry.
  - mtk_poll_rx() skips XDP.

After dev_close(), IFF_UP is clear. xdp_ok_fwd_dev() then returns
-ENETDOWN and the qdisc is deactivated, so a queue woken by
mtk_poll_tx() on that netdev does not lead to a submission.

The other path that could leave a MAC up without DMA ownership was the
stop/reopen in mtk_xdp_setup(). The earlier patch "net: ethernet:
mtk_eth_soc: update XDP without reopening the MAC" removed it.

The locking change does seem to close a different race, one the
message doesn't mention. __dev_close_many() calls ndo_stop() while
IFF_UP is still set. During a normal close, another device's XDP
redirect through a devmap can therefore pass xdp_ok_fwd_dev() and
reach mtk_xdp_xmit().

Before this patch, mtk_xdp_submit_frame() checked MTK_RESETTING and
free_count without page_lock, and mtk_stop() took no lock. If the
closing MAC was the last DMA user, this could happen:

CPU0                                  CPU1
mtk_stop()                            mtk_xdp_xmit()
  ...                                   mtk_xdp_submit_frame()
  mtk_dma_free()                          writes TX descriptors
    mtk_tx_clean()

With this patch, mtk_stop() clears dma_user under page_lock. Any
in-flight submitter has then finished, and later submitters see
dma_user == false.

Should the commit message describe this ndo_stop() vs ndo_xdp_xmit()
race instead of the reset scenario?

The Fixes: tag points at 656e705243fd ("net-next: mediatek: add support
for MT7623 ethernet"), which matches the reset scenario. Would a commit
that introduced the ndo_xdp_xmit() path be more accurate?

The patch also depends on the dma_user field added by "net: ethernet:
mtk_eth_soc: track DMA ownership per MAC". Could that dependency be
stated for stable backports?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db%40gmail.com

