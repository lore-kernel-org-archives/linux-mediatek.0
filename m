Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6051F606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 02:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RwJzDAcu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izlguYZS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RIGE7UaWJPM2m8a5gvugk70ru7fPd2JwOEm7dD5GgSc=; b=RwJzDAcuo2y3+tIVrUVJ67YvLQ
	gS0Fvt6fIr/5EPBZbhWgYIyXju3LB1zZoAt1PVMhg218eIGZ0m2u1kIwmJJj41bQeoDDFlqWN3tbh
	taYItJztqnnwAK09jpAasJqnC48O4NGB/48D9fA4rrUQzR9JN8egetCUFih/WM6kIcYh9chehNinW
	7tPhEucSrpoYpVB7WI1Tpjr5Eom5QTFHc1xm8hMu3JCyJyouW+h3jps5o0nxagArxLNeL5XNOmIx9
	4JZG4DyLCRjgxwWjg6xNkRueiM5wvRxNdwUEXY9lNdjD8+wN2iDDKK6bCjgdO4hjOzhx9J+QiNvcd
	dq2flv+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHVX-0000000Gw0W-0Orw;
	Sat, 26 Dec 2026 02:27:43 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHUs-0000000Gvcg-0inq;
	Sat, 26 Dec 2026 02:27:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9229060CA7;
	Sat, 26 Dec 2026 02:27:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B805C1F000DC;
	Sat, 26 Dec 2026 02:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252021;
	bh=RIGE7UaWJPM2m8a5gvugk70ru7fPd2JwOEm7dD5GgSc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=izlguYZS0M5JYd1sd5UYN4XqKcwe8A+eH+j5p08429qh/oc41O0aQZUXTZ8EhGlje
	 p0RoJZtNQ4vX2N18mVn8KfKf2P2n4xyWqt3K2s82ryBXIKqOsLaGYxQDuWXOh8jcuK
	 eIZxcq9/4kQx+XECTihbH8X0P0gWDJgCXMRBj9wPkYZUnoHJufXx0/GUFNNPOTbR1y
	 w/NLNHQj5oxrpR68JVPyAnA2dPIPuEtUNwJlc5fJlClMM1K8ZCqNZBncHYqQBrNCjL
	 Ui45D07xS+f/5+nYwBulcGpy4wlsJbJLEZ2b3+oThtI657YBPb2kcyS+s8DUMgXNKj
	 y8BP6H4hMNAZg==
Subject: Re: [PATCH net v3 8/8] net: ethernet: mtk_eth_soc: gate TX on per-MAC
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
Date: Sat, 26 Dec 2026 02:26:59 +0000
Message-ID: <179825201933.179043.249855429178679129@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-8-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-8-1d01af3e6104@gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 3 (6) · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The failure described in the commit message does not appear
  reachable.
- [Medium] mtk_tx_stop() can undo the stop that its caller just
  requested.
- [Medium] net: mtk_eth_soc: mtk_poll_tx() takes page_lock before
  checking free_count
- [Low] The commit message omits the most important problem this change
  fixes.
- [Low] The commit message says an AI tool "assisted with the
  implementation and tests" but does not say what was tested, how, or…
- [Low] The patch has a Fixes: tag for the original 2016 driver commit
  but depends on mac->dma_user, which is introduced earlier in this…
- [Low] The struct comments in mtk_eth_soc.h no longer match how this
  patch uses page_lock and dma_user.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  mtk_start_xmit() can return without flushing a deferred QDMA doorbell.
- [High] This problem wasn't introduced by this patch, but mtk_stop()
  frees the shared DMA rings even when the hardware still reports active…
- [Medium] This problem wasn't introduced by this patch, but
  mtk_poll_tx() under-reports its work when it completes XDP frames.
- [Medium] This problem wasn't introduced by this patch, but
  mtk_xdp_submit_frame() can return 0 after submitting nothing.
- [Medium] This problem wasn't introduced by this patch, but the TX
  completion paths publish returned descriptors without proper ordering.
- [Medium] This problem wasn't introduced by this patch, but XDP
  statistics writers share one per-MAC u64_stats_sync without excluding…
- [Medium] This problem wasn't introduced by this patch, but
  mtk_start_xmit() increments dev->stats.tx_dropped with a plain…
- [Medium] This problem wasn't introduced by this patch, but reset
  recovery ignores a failed hardware reset.

--

net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership

This patch makes both TX paths check mac->dma_user under page_lock, so a MAC
that no longer owns the shared DMA rings cannot submit to them. It also limits
queue wakeups to MACs that own DMA, and adds a barrier pair between stopping a
queue and completing descriptors.

> A reset can stop one MAC while another still owns the shared DMA
> rings. If the stopped MAC fails to reopen, mtk_poll_tx() can wake
> its queue from a completion on the other MAC. The core closes the
> failed MAC shortly afterwards, but TX and XDP redirect can run
> before that close. The failed MAC must not submit through its
> former ring ownership.

[Severity: Medium]
Can the failure described here actually be reached? In mtk_eth_soc.c,
mtk_pending_work() keeps MTK_RESETTING set across the whole window, including
the synchronous close of a MAC that failed to reopen:

mtk_pending_work()
	set_bit(MTK_RESETTING, &eth->state);
	...
	mtk_stop(eth->netdev[i]);
	...
	if (mtk_open(eth->netdev[i])) {
		...
		dev_close(eth->netdev[i]);
	}
	...
	clear_bit(MTK_RESETTING, &eth->state);

Before this patch, mtk_start_xmit() already dropped skbs on MTK_RESETTING
under page_lock, and mtk_xdp_submit_frame() already returned -EBUSY on it. A
spurious wake in that window looks like it could cause drops, but not a ring
submission.

The old XDP check ran before page_lock was taken, so a frame could race with
the start of a reset, but that is not the failed reopen window described
above.

Is there a path that gets past MTK_RESETTING? If not, could the changelog be
rewritten around what the patch actually fixes?

> Set and clear dma_user under the page lock used by both TX paths.
> Check ownership after taking that lock, before touching TX ring
> descriptors. Wake only queues belonging to MACs that still own
> DMA, under the same lock. This also keeps a stopped sibling from
> making mtk_queue_stopped() report a full active ring.

[Severity: Low]
Should the changelog also mention the ordinary close of the last MAC? That
looks like a use-after-free which this change fixes.

__dev_close_many() in net/core/dev.c clears IFF_UP only after ndo_stop()
returns:

	if (ops->ndo_stop)
		ops->ndo_stop(dev);

	netif_rx_mode_cancel_retry(dev);
	netif_set_up(dev, false);

xdp_ok_fwd_dev() in include/linux/filter.h therefore still accepts redirects
while mtk_stop() is freeing the TX ring. mtk_tx_clean() frees ring->buf and
ring->dma, but leaves ring->next_free and ring->free_count unchanged.

MTK_RESETTING is not set on a normal close, so the old checks in
mtk_xdp_submit_frame() could pass and the function would then use the stale
next_free pointer. Clearing dma_user under page_lock before teardown closes
this.

Could the message describe this case, so that the severity is clear for
stable triage?

> An AI code review agent identified the half-open TX risk.
> OpenAI Codex (GPT-6) assisted with the implementation and tests.

[Severity: Low]
What was tested here, how, and with what result? The commit message mentions
tests but gives no method, outcome or hardware coverage.

The patch adds a full barrier to every mtk_poll_tx() call, takes page_lock in
the completion path, and changes queue stop and wake behaviour on all
supported SoCs. Could the changelog describe the tests and their limits,
including whether a multi-MAC configuration was covered, or state that the
patch is untested on hardware?

[ ... ]

> Fixes: 656e705243fd ("net-next: mediatek: add support for MT7623 ethernet")

[Severity: Low]
Could the message name the prerequisite patch? The Fixes: tag points at the
original driver commit, but mac->dma_user in struct mtk_mac (mtk_eth_soc.h)
only exists after this earlier patch in the series:

  net: ethernet: mtk_eth_soc: track DMA ownership per MAC

If a stable tree picks this patch alone, it will not build. The patch named
above already carries a note of this kind for its own dependency.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 5036512090715..1917912217894 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -1787,12 +1787,23 @@ static void mtk_wake_queue(struct mtk_eth *eth)

[ ... ]

> +static void mtk_tx_stop(struct net_device *dev, struct mtk_tx_ring *ring)
> +{
> +	netif_tx_stop_all_queues(dev);
> +	/* Pair with mtk_poll_tx() so a concurrent completion cannot
> +	 * miss the stop while we miss the newly freed descriptors.
> +	 */
> +	smp_mb();
> +	if (atomic_read(&ring->free_count) > ring->thresh)
> +		netif_tx_wake_all_queues(dev);
> +}

[Severity: Medium]
Can mtk_tx_stop() undo the stop that mtk_start_xmit() just asked for? The
ring-full path stops the queues on a different condition from the one that is
rechecked here:

	if (unlikely(atomic_read(&ring->free_count) <= tx_num)) {
		mtk_tx_stop(dev, ring);
		...
		return NETDEV_TX_BUSY;
	}

ring->thresh is MAX_SKB_FRAGS. tx_num from mtk_cal_txd_req() is 1 + nr_frags,
and larger for GSO skbs with fragments above dma_max_len, so it can exceed
the threshold.

With MAX_SKB_FRAGS=17, take free_count == 18 and an skb with 17 fragments:

mtk_start_xmit()
	18 <= 18, ring full
	mtk_tx_stop()
		netif_tx_stop_all_queues()
		18 > 17, netif_tx_wake_all_queues()
	return NETDEV_TX_BUSY
sch_direct_xmit()
	dev_requeue_skb()

The queue is awake without any completion having occurred, so the same skb is
retried from softirq until enough descriptors are freed. Previously the queue
stayed stopped until mtk_poll_tx() ran.

dev_watchdog() also skips queues that are not stopped, so could this hide a
real TX stall as well?

Would it be better to pass the required descriptor count to mtk_tx_stop() and
wake only when free_count > max(tx_num, ring->thresh)?

[ ... ]

> @@ -1815,12 +1826,13 @@ static netdev_tx_t mtk_start_xmit(struct sk_buff *skb, struct net_device *dev)
>  	 */
>  	spin_lock(&eth->page_lock);
>  
> -	if (unlikely(test_bit(MTK_RESETTING, &eth->state)))
> +	if (unlikely(!mac->dma_user ||
> +		     test_bit(MTK_RESETTING, &eth->state)))
>  		goto drop;

[Severity: Medium]
This is a pre-existing issue, but can tx_dropped lose counts on the path that
the new !dma_user check also uses? In mtk_start_xmit() the counter is updated
with a plain increment after page_lock is released:

drop:
	spin_unlock(&eth->page_lock);
	dev_kfree_skb_any(skb);
dropped:
	stats->tx_dropped++;

QDMA devices have several TX queues, and mtk_select_queue() spreads DSA
conduit traffic across them, so the per-queue TX lock does not serialize this
counter. Two CPUs dropping packets on different queues of one device can
overlap here.

Would DEV_STATS_INC(dev, tx_dropped), with DEV_STATS_READ() in
mtk_get_stats64(), be appropriate?

[ ... ]

> @@ -1846,7 +1858,7 @@ static netdev_tx_t mtk_start_xmit(struct sk_buff *skb, struct net_device *dev)
>  		goto drop;
>  
>  	if (unlikely(atomic_read(&ring->free_count) <= ring->thresh))
> -		netif_tx_stop_all_queues(dev);
> +		mtk_tx_stop(dev, ring);

[Severity: High]
This isn't a bug introduced by this patch, but can mtk_start_xmit() return
with a QDMA doorbell still pending? By the time the queue is stopped here,
mtk_tx_map() in mtk_eth_soc.c may already have skipped the ctx_ptr write:

	if (netif_xmit_stopped(txq) || !netdev_xmit_more())
		mtk_w32(eth, txd->txd2, soc->reg_map->qdma.ctx_ptr);

If more skbs remain in the batch, dev_hard_start_xmit() then sees the stopped
queue and breaks out with NETDEV_TX_BUSY, so the transmit that would have
written ctx_ptr never happens.

The drop path and the NETDEV_TX_BUSY return in mtk_start_xmit() have the same
gap. Neither one flushes descriptors deferred by earlier skbs in the batch.

The usual result is a delay until some later transmit writes ctx_ptr. If the
unflushed descriptors fill almost the whole ring, though, completions of the
published ones cannot raise free_count above ring->thresh, and nothing wakes
the queue. That looks possible with MAX_SKB_FRAGS=45, where 45 skbs of 46
descriptors exhaust the ring, if BQL allows that many bytes.

mtk_tx_timeout() returns early unless mtk_hw_reset_check() reports an error,
so the watchdog may not recover this. The new smp_mb() pairing only orders
CPU accesses.

Should the driver write the pending ctx_ptr on these exits, and when it stops
the queue with deferred descriptors outstanding?

[ ... ]

> @@ -2026,14 +2046,16 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,

[ ... ]

>  	spin_lock(&eth->page_lock);
> +	if (unlikely(mtk_xdp_tx_busy(mac, ring, nr_frags))) {
> +		spin_unlock(&eth->page_lock);
> +		return -EBUSY;
> +	}
>  
>  	txd = ring->next_free;
>  	if (txd == ring->last_free) {

[Severity: Medium]
This is a pre-existing issue, but can mtk_xdp_submit_frame() return 0 without
submitting anything? Later in the function, a multi-buffer frame that reaches
last_free partway through mapping jumps to unmap without setting err:

	txd = mtk_qdma_phys_to_virt(ring, txd->txd2);
	if (txd == ring->last_free)
		goto unmap;

err is still 0 from the previous successful mtk_xdp_frame_map() call, and the
unmap path ends with return err.

mtk_xdp_xmit() then counts the frame as sent, and mtk_xdp_run() treats XDP_TX
as successful. Does that leak the xdp_frame and its pages?

The free_count check normally prevents this, so it would need a nearly full
ring and a CPU that sees a new free_count with a stale last_free. The recheck
added here narrows that window.

Would setting err = -ENOMEM before the goto fix it, matching the check on the
first descriptor?

[Severity: Medium]
This isn't a bug introduced by this patch, but are the XDP statistics writers
serialized against each other? mtk_xdp_xmit(), which calls
mtk_xdp_submit_frame(), updates the per-MAC counters with no lock held:

	u64_stats_update_begin(&hw_stats->syncp);
	hw_stats->xdp_stats.tx_xdp_xmit += nxmit;
	hw_stats->xdp_stats.tx_xdp_xmit_errors += num_frame - nxmit;
	u64_stats_update_end(&hw_stats->syncp);

Devmap bulk queues are per-CPU, so bq_xmit_all() in kernel/bpf/devmap.c can
enter this for the same MAC on several CPUs at once, and counts can be lost.

mtk_xdp_run() and mtk_stats_update_mac() write the same syncp too, and only
the latter runs under stats_lock.

Should all of these writers take stats_lock, or should the XDP counters be
per-CPU?

> @@ -2597,9 +2619,14 @@ static int mtk_poll_tx(struct mtk_eth *eth, int budget)
>  			  &dim_sample);
>  	net_dim(&eth->tx_dim, &dim_sample);
>  
> -	if (mtk_queue_stopped(eth) &&
> -	    (atomic_read(&ring->free_count) > ring->thresh))
> -		mtk_wake_queue(eth);
> +	/* Pair with mtk_tx_stop() after returning descriptors. */
> +	smp_mb();

[Severity: Medium]
This is a pre-existing issue, but is there any ordering between last_free and
free_count when descriptors are returned? mtk_poll_tx_qdma() and
mtk_poll_tx_pdma() both do this without page_lock:

	ring->last_free = desc;
	atomic_inc(&ring->free_count);

The increment is relaxed. mtk_tx_map() and mtk_xdp_submit_frame() run after
free_count has been checked, then compare against last_free under page_lock,
which the completion side does not hold.

On a weakly ordered CPU with a nearly full ring, can a producer see the new
free_count with a stale last_free, and abort a mapping although descriptors
are available?

The new smp_mb() runs after the whole completion loop, so it does not order
the individual returns. Would release/acquire ordering on free_count, with
marked accesses to last_free, be needed here?

> +	if (mtk_queue_stopped(eth)) {
> +		spin_lock(&eth->page_lock);
> +		if (atomic_read(&ring->free_count) > ring->thresh)
> +			mtk_wake_queue(eth);
> +		spin_unlock(&eth->page_lock);
> +	}
>  
>  	return state.total;

[Severity: Medium]
Does mtk_poll_tx() need to take page_lock when free_count is still at or
below ring->thresh? The old code checked both conditions before doing
anything:

	if (mtk_queue_stopped(eth) &&
	    (atomic_read(&ring->free_count) > ring->thresh))
		mtk_wake_queue(eth);

Now the free_count check is only done under the lock. While any active
MAC has a stopped queue, each TX NAPI poll takes page_lock, even if too
few descriptors have been returned for a wakeup to be possible.

page_lock is shared by all MACs and is held across descriptor setup and
DMA mapping in mtk_start_xmit() and mtk_xdp_submit_frame(). The extra
acquisitions therefore make completions wait behind producers just when
the ring is saturated. Mixed skb and XDP traffic can prolong this, since
mtk_xdp_submit_frame() only needs free_count > 1 + nr_frags and can keep
the ring below ring->thresh while the skb queues stay stopped.

At runtime only mtk_poll_tx_qdma() and mtk_poll_tx_pdma() raise
free_count, and both run from this same NAPI context. The producers only
lower it. A value at or below ring->thresh before the lock therefore
cannot rise above it while waiting for the lock, and a later completion
poll will check again.

Could the free_count check be added to the outer condition, after the
smp_mb(), while keeping the recheck under page_lock?

	if (mtk_queue_stopped(eth) &&
	    atomic_read(&ring->free_count) > ring->thresh) {
		spin_lock(&eth->page_lock);
		if (atomic_read(&ring->free_count) > ring->thresh)
			mtk_wake_queue(eth);
		spin_unlock(&eth->page_lock);
	}

[Severity: Medium]
This isn't a bug introduced by this patch, but does mtk_poll_tx() under-report
its work when it completes XDP frames? In mtk_poll_tx_qdma() and
mtk_poll_tx_pdma(), budget is consumed for every non-dummy buffer, while
state->total is only incremented in mtk_poll_tx_done(), for skbs:

	if (tx_buf->data != (void *)MTK_DMA_DUMMY_DESC) {
		if (tx_buf->type == MTK_TYPE_SKB)
			mtk_poll_tx_done(eth, state, tx_buf->mac_id,
					 tx_buf->data);

		budget--;
	}

A poll that spends its whole budget on XDP frames returns 0, so the
tx_done == budget check in mtk_napi_tx() fails. If no new TX-done status is
pending, NAPI completes with finished descriptors still in the ring, and they
wait for the next TX interrupt.

Should the returned count include every buffer type that consumes budget?

>  }
> @@ -3718,7 +3745,9 @@ static int mtk_open(struct net_device *dev)
>  		refcount_inc(&eth->dma_refcnt);
>  	}
>  
> -	mac->dma_user = true;
> +	spin_lock_bh(&eth->page_lock);
> +	WRITE_ONCE(mac->dma_user, true);
> +	spin_unlock_bh(&eth->page_lock);

[Severity: Medium]
This is a pre-existing issue, but can mtk_open() get here during recovery
after the hardware reset has failed? On MT7628-class SoCs, mtk_hw_init()
returns early if device_reset() fails, before it reprograms interrupt delays
and masks interrupts:

	ret = device_reset(eth->dev);
	if (ret) {
		dev_err(eth->dev, "MAC reset failed!\n");
		goto err_disable_clks;
	}

mtk_pending_work() ignores that result and goes on to reopen the interfaces:

	mtk_hw_init(eth, true);

	/* restart DMA and enable IRQs */

mtk_dma_init() only checks the DMA busy bits, so an engine that is idle but
was never reset would pass, and dma_user would be set.

Should mtk_pending_work() check the return value and avoid restarting DMA
after a failed reset?

>  	phylink_start(mac->phylink);
>  	netif_tx_start_all_queues(dev);
>  
> @@ -3772,10 +3801,13 @@ static int mtk_stop(struct net_device *dev)
>  	/* Recovery can close a MAC after a failed reopen. Removal
>  	 * can also stop a MAC that is already down.
>  	 */
> -	if (!mac->dma_user)
> +	spin_lock_bh(&eth->page_lock);
> +	if (!mac->dma_user) {
> +		spin_unlock_bh(&eth->page_lock);
>  		return 0;
> -
> -	mac->dma_user = false;
> +	}
> +	WRITE_ONCE(mac->dma_user, false);
> +	spin_unlock_bh(&eth->page_lock);

[Severity: Low]
This isn't a runtime bug, but do the struct comments in mtk_eth_soc.h need an
update to match this use of page_lock and dma_user? They currently say:

 * @page_lock:		Make sure that register operations are atomic
 * @dma_user:		This MAC holds a reference to the shared DMA engine

page_lock now also serializes dma_user changes and queue wakeups.

dma_user is now a TX submission gate, and mtk_stop() clears it here, well
before refcount_dec_and_test(&eth->dma_refcnt) drops the reference.

Could the comments describe this, including the rule that writes to dma_user
require page_lock?

>  	phylink_stop(mac->phylink);
>  
>  	netif_tx_disable(dev);

[Severity: High]
This isn't a bug introduced by this patch, but can mtk_stop() go on to free
the shared DMA rings while the hardware still reports active DMA?
mtk_stop_dma() in mtk_eth_soc.c polls the busy bits ten times and then
returns void, with no error or message if they are still set:

	for (i = 0; i < 10; i++) {
		val = mtk_r32(eth, glo_cfg);
		if (val & (MTK_TX_DMA_BUSY | MTK_RX_DMA_BUSY)) {
			msleep(20);
			continue;
		}
		break;
	}

For the last DMA user, mtk_stop() then calls mtk_dma_free() unconditionally,
which unmaps and frees the TX ring, the RX rings and the RX buffers.

When recovering from a DMA hang, the hardware reset only comes afterwards:

mtk_pending_work()
	mtk_stop()
		mtk_stop_dma()
		mtk_dma_free()
	mtk_hw_init(eth, true)

If the engine is still processing descriptors at that point, can it write
received data into pages that have already been freed? Whether a given SoC
does this after the enable bits are cleared can't be determined from the
source, but nothing in the driver guards against it.

Should teardown confirm that the engine is idle, or reset it, before freeing
the rings?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104%40gmail.com

