Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1230B606A334
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 02:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NDOBvYnw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpZqzQ90
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JCdYI1d27RlLya2pHn7YimRRrMm3i1N0VN7lrEPm5Uk=; b=NDOBvYnwTOP9SPHgIETvXdbLn+
	bYQZGn5nUuXH7VpwPcsnF3RnmJzzNAeqQhyxgRwhPKlhIa5KiJJBZ0xQAly5UtAl/NoB0PQ7a6TEP
	nTsStvXbOnxN7cD45Qfw5kxAUgS6T5ASG3+IWD5Dk/0urnsIljNDRCOheyBUTjZz1MjwsMGFWDjGX
	ymSekA39Jz7Y1uT3MeP/HIOsQ4jd/uuT5afOMGH2a1ap9fMjis9R/fI1xa2MPcxKaaLqWk7vXcrwT
	raxvzgd0eBeAYpLRRGsd9an14duqcAdW9sdp3GnTva2+YBMf0zVaFmY0IFmQjxSIreB+8GPl3jiOQ
	U4rOcS4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHUj-0000000GvZr-32WW;
	Sat, 26 Dec 2026 02:26:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHUi-0000000GvZd-28k4;
	Sat, 26 Dec 2026 02:26:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CDC9600F1;
	Sat, 26 Dec 2026 02:26:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8D21F000D9;
	Sat, 26 Dec 2026 02:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252011;
	bh=JCdYI1d27RlLya2pHn7YimRRrMm3i1N0VN7lrEPm5Uk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GpZqzQ90Gn4Em0acDcVPPhJ4DI42TdizR2uY1SNEwZYmO3X/YZIjN0MH12/Qq4189
	 YgTLEeiHAFaapBym5sXX9wNXLq6cWyl7zbfbv59Qosf+QTt+sLjkcfZhuNrjfUJ1NU
	 2MmYqQbKQjG7btsrmGgWgTilu6HGcweS2q+nASsgyvvcQvlCu83SxmRrjZYmyEF5Es
	 1hRADCd662OmT1HkjDyycFaM+IkzmHsmO+9Rc4nuEU1NfYUlrmv9WqD8mYhAFCwGdQ
	 lzNwkyXv8yCYsxLgogyxmmhebe7g+1lIOaGr/zXzN1OgnkJKzJQsv8qQWIAprQ5oAb
	 9SNYKNUM8tWRw==
Subject: Re: [PATCH net v3 1/8] net: ethernet: mtk_eth_soc: allocate DSA
 metadata before starting DMA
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
Date: Sat, 26 Dec 2026 02:26:49 +0000
Message-ID: <179825200951.179043.474475951409542612@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-1-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-1-1d01af3e6104@gmail.com>
X-sashiko-severity: High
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Real in this patch taken alone, but resolved by the end of the
  series.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but mtk_cleanup()
  in drivers/net/ethernet/mediatek/mtk_eth_soc.c frees the netdevs…
- [Medium] This problem wasn't introduced by this patch, but mtk_remove()
  in drivers/net/ethernet/mediatek/mtk_eth_soc.c calls mtk_stop() at…

--

net: ethernet: mtk_eth_soc: allocate DSA metadata before starting DMA

This commit moves the DSA metadata allocation in mtk_open() ahead of the PHY
connection and DMA setup, so that an allocation failure on NETSYS v1 no longer
leaves the PHY attached and a DMA reference held. The allocation loop becomes
a new helper, mtk_dsa_metadata_init(), and the per-engine cache is kept so a
retry can reuse entries that were already allocated.

Link: https://lore.kernel.org/r/20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 2acadebb036e5..31f056ff75ee0 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -3629,10 +3651,17 @@ static int mtk_open(struct net_device *dev)
>  	struct mtk_mac *mac = netdev_priv(dev);
>  	struct mtk_eth *eth = mac->hw;
>  	struct mtk_mac *target_mac;
> -	int i, err, ppe_num, mtu;
> +	int err, ppe_num, mtu;
>  
>  	ppe_num = eth->soc->ppe_num;
>  
> +	if (!mtk_is_netsys_v2_or_greater(eth) &&
> +	    mtk_uses_dsa(dev) && !eth->prog) {
> +		err = mtk_dsa_metadata_init(eth);
> +		if (err)
> +			return err;
> +	}
> +

[Severity: High]
Can this early return leave eth->dma_refcnt unbalanced for the callers that
stop and reopen a running MAC internally?

For ndo_open the new ordering looks correct, since IFF_UP is not set on
failure. However, mtk_xdp_setup() and mtk_pending_work() in mtk_eth_soc.c
call mtk_stop() and then mtk_open() with IFF_UP still set.

If metadata_dst_alloc() fails during that reopen, mtk_open() now returns
before taking a DMA reference. mtk_xdp_setup() restores only the program
pointer:

	err = mtk_open(dev);
	if (err) {
		rcu_assign_pointer(eth->prog, old_prog);

		return err;
	}

and mtk_pending_work() closes the device:

	if (mtk_open(eth->netdev[i])) {
		netif_alert(eth, ifup, eth->netdev[i],
			    "Driver up/down cycle failed\n");
		dev_close(eth->netdev[i]);
	}

In both cases dev_close() or a later ifdown reaches mtk_stop() a second time,
and it drops the reference unconditionally:

	if (!refcount_dec_and_test(&eth->dma_refcnt))
		return 0;

If a second MAC holds the last reference, would this free the shared rings
through mtk_dma_free()->mtk_tx_clean() while that MAC is still running and can
enter mtk_start_xmit()->mtk_tx_map()?

With a single MAC, does dma_refcnt underflow and saturate, so that later opens
skip mtk_start_dma()?

This needs a NETSYS v1 device with MTK DSA tagging, a failed GFP_KERNEL
allocation, and an eth->dsa_meta[] cache that is not fully populated at reopen
time. The cache can be empty if the MAC was first opened with XDP attached or
before the DSA switch was bound.

This appears to be resolved later in the series by these commits:

  net: ethernet: mtk_eth_soc: track DMA ownership per MAC
  net: ethernet: mtk_eth_soc: update XDP without reopening the MAC
  net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership

The first makes mtk_stop() return early when mac->dma_user is false. Could
that ownership check come before this patch, so the intermediate state is
balanced too?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
mtk_pending_work() run on freed netdevs during driver removal?

mtk_cleanup() in mtk_eth_soc.c frees the netdevs before cancelling the work
items that use them:

	mtk_unreg_dev(eth);
	mtk_free_dev(eth);
	cancel_work_sync(&eth->pending_work);
	cancel_delayed_work_sync(&eth->reset.monitor_work);

mtk_free_dev() calls free_netdev() without clearing eth->netdev[i]. If a frame
engine reset is queued or running at that point, this check in
mtk_pending_work() dereferences a stale pointer:

	if (!eth->netdev[i] || !netif_running(eth->netdev[i]))
		continue;

mtk_stop() and mtk_open() could then be called on the same freed netdev.

Is the cancel order also reversed? mtk_hw_reset_monitor_work() can call
schedule_work(&eth->pending_work) after pending_work has been cancelled.

This appears to be resolved later in the series by "net: ethernet:
mtk_eth_soc: drain reset work before teardown", which disables the monitor
work and then pending_work before the netdevs are unregistered and freed.

[Severity: Medium]
This isn't a bug introduced by this patch, but does mtk_remove() drop
eth->dma_refcnt references that a MAC does not hold?

mtk_remove() in mtk_eth_soc.c stops every netdev that exists, whether or not
it is running:

	if (!eth->netdev[i])
		continue;
	mtk_stop(eth->netdev[i]);

For a MAC that was never opened, mtk_stop() has no matching reference to drop.

For a MAC that is up, IFF_UP stays set after this direct call, so mtk_stop()
runs again through:

mtk_remove()
  mtk_cleanup()
    mtk_unreg_dev()
      unregister_netdev()
        ndo_stop

Can this underflow dma_refcnt when the driver is unbound with an interface up,
or on a board where only some of the MACs are open? If a MAC that was never
opened is stopped first, could shared DMA also be torn down while the running
MAC's queues are still active?

This appears to be resolved later in the series by "net: ethernet:
mtk_eth_soc: unregister MACs together on removal", which removes the direct
mtk_stop() loop, and by the mac->dma_user check from "net: ethernet:
mtk_eth_soc: track DMA ownership per MAC".

>  	err = phylink_of_phy_connect(mac->phylink, mac->of_node, 0);
>  	if (err) {
>  		netdev_err(dev, "%s: could not attach PHY: %d\n", __func__,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104%40gmail.com

