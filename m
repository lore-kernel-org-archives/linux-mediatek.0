Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B98606A320
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 02:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r9u9D8lw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYR5jU7z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6HGnd8nW4ymj4DI0NHQQTNcMB8DXbrLLPAh+9p/OkJU=; b=r9u9D8lwWgjPogQ5HG47vkPk7s
	IYp2XT/cWruNqXZQFYuRE7SsGm8wa1r34kyxzxkxA418m7LBLkCMXr3UJhQ79mH3wvZIWMnMyQtR8
	GGiTmIsWwtUyLGLyvx0TT+z6cbqn8MTSUXYlAnX41J2nD7RdYdo3VddJZzYr8hPqflFKC1JH1HJPp
	OtZVxknmrqc1TGODxDzzyf4UJRiI5QlQR3/SVfnN9iJjfjNBuVct9M1ItforqMNUwM9DMJvR/O+ZM
	z+S/+oP1BRFhj3N+S+GjGLiV4GaZF/wwwKfuWlt6xSXfhB3hRKJTdfo18E5WFTYQu/3ZofkSp5ZiU
	HtJps03A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHUu-0000000GvdX-4BXx;
	Sat, 26 Dec 2026 02:27:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHUk-0000000GvZm-08Nc;
	Sat, 26 Dec 2026 02:26:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F7B04050F;
	Sat, 26 Dec 2026 02:26:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35CB1F000D9;
	Sat, 26 Dec 2026 02:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252013;
	bh=6HGnd8nW4ymj4DI0NHQQTNcMB8DXbrLLPAh+9p/OkJU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mYR5jU7zoSHo740nbdh4loMncpQgQe5NP9kzf4CTQq24zlpalUuOUesgwqQcPnh3T
	 6vqYzHea1hBRW2iSfhXfSSGVPWyTTu9aM23/eiG5+02LC6Wie0jeG0KMSFzyCbb6Qf
	 hdIpaesjZrhSnRamKL0846HrV0ChhZkGCPOpy+rKMasKDCc7zYc06lBjf9Q+2b824Z
	 LoZyovvlPQS0em8EodN5aYfqxFUvBVBElAEJqNW4F5e/twXeSBkWuiI1RZ57KQo3jV
	 RnAaDsQjEKsuskHDqkFra4CDOAUnso8OMuYNTEGG+9KJ9OCyep6eSPy7VIoyK5b7aZ
	 ak4rgFtruBiqg==
Subject: Re: [PATCH net v3 2/8] net: ethernet: mtk_eth_soc: track DMA
 ownership per MAC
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
Date: Sat, 26 Dec 2026 02:26:51 +0000
Message-ID: <179825201144.179043.6937650395713412939@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-2-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-2-1d01af3e6104@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (3) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] At this commit, mtk_stop() tests and clears mac->dma_user with
  no lock of its own, so it depends on every caller holding RTNL.
- [Low] The stable backport paragraph in the commit message names only
  the DSA metadata patch as a prerequisite.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  a failed mtk_open() in mtk_xdp_setup() restores only eth->prog and…
- [High] This problem wasn't introduced by this patch, but at this commit
  driver removal cancels pending_work and reset.monitor_work only at the…
- [High] This problem wasn't introduced by this patch, but mtk_stop_dma()
  polls MTK_TX_DMA_BUSY and MTK_RX_DMA_BUSY for at most 10 iterations of…

--

net: ethernet: mtk_eth_soc: track DMA ownership per MAC

This commit adds a dma_user flag to struct mtk_mac, set in mtk_open() once
the MAC holds its reference on the shared DMA engine. mtk_stop() now returns
early when the flag is clear, so a second stop after a failed reopen no
longer drops a reference the MAC does not own.

> For stable backports, this patch requires the preceding patch,
> "net: ethernet: mtk_eth_soc: allocate DSA metadata before
> starting DMA", on trees containing c6d96df9fa2c.

[Severity: Low]
Is this prerequisite list complete for the range implied by the Fixes: tag?

The new guard in mtk_stop() also seems to rely on the netif_running() check
in the stop loop of mtk_pending_work() in mtk_eth_soc.c:

	if (!eth->netdev[i] || !netif_running(eth->netdev[i]))
		continue;

	mtk_stop(eth->netdev[i]);
	__set_bit(i, &restart);

That check was added by 06127504c282e3 ("net: ethernet: mtk_eth_soc: align
reset procedure to vendor sdk"), while the Fixes: tag points to the original
driver commit 656e705243fd.

On a tree without it, a reset with one MAC administratively down would make
mtk_stop() return early for that MAC but still set its restart bit.

mtk_open() would then attach its PHY, take a dma_refcnt reference and set
dma_user while IFF_UP is clear. The core does not call ndo_stop for a down
interface, so the reference would stay held.

A later ifup would call mtk_open() again on a MAC that already owns a
reference. It could then fail with the PHY still attached, or take a second
reference.

Those trees already mishandle this case, since the unguarded mtk_stop()
drops a reference the down MAC never held. Could the message also list
06127504c282e3, or say that older trees need the netif_running() check?

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 31f056ff75ee0..8880416632ec3 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -3718,6 +3718,7 @@ static int mtk_open(struct net_device *dev)
>  		refcount_inc(&eth->dma_refcnt);
>  	}
>  
> +	mac->dma_user = true;

[Severity: High]
This is a pre-existing issue, but what happens to the interface when
mtk_open() fails before reaching this point in the XDP path?

mtk_xdp_setup() in mtk_eth_soc.c restores only the program pointer:

	err = mtk_open(dev);
	if (err) {
		rcu_assign_pointer(eth->prog, old_prog);

		return err;
	}

dev_xdp_install() propagates the error without closing the device. The
netdev stays IFF_UP with its MAC stopped, its PHY disconnected and no DMA
reference. Another request to bring the interface up would not restart it,
because __dev_change_flags() only acts when IFF_UP changes.

mtk_pending_work() handles the same reopen failure by calling dev_close().

If this MAC was the last DMA user, mtk_tx_clean() has also freed the TX ring
and set ring->buf to NULL, without resetting next_free or free_count.

Can a redirected XDP frame then pass the checks in mtk_xdp_submit_frame()
and write through an address derived from the NULL ring->buf?

	txd = ring->next_free;
	...
	tx_buf = mtk_desc_to_tx_buf(ring, txd, soc->tx.desc_size);
	memset(tx_buf, 0, sizeof(*tx_buf));

This appears to be resolved later in the series. "net: ethernet:
mtk_eth_soc: update XDP without reopening the MAC" removes the stop/reopen,
and "net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership" adds
ownership checks to both TX paths.

>  	phylink_start(mac->phylink);
>  	netif_tx_start_all_queues(dev);
>  
> @@ -3768,6 +3769,13 @@ static int mtk_stop(struct net_device *dev)
>  	struct mtk_eth *eth = mac->hw;
>  	int i;
>  
> +	/* Recovery can close a MAC after a failed reopen. Removal
> +	 * can also stop a MAC that is already down.
> +	 */
> +	if (!mac->dma_user)
> +		return 0;
> +
> +	mac->dma_user = false;

[Severity: High]
Is this test and clear of dma_user safe when mtk_stop() is called from
mtk_remove()?

There is no lock here, so the guard depends on every caller holding RTNL.
At this commit, mtk_remove() in mtk_eth_soc.c does not take it, and the
netdevs are still registered:

	mtk_stop(eth->netdev[i]);
	mac = netdev_priv(eth->netdev[i]);
	phylink_disconnect_phy(mac->phylink);

If the driver is unbound during an ifdown or a frame engine reset, can both
callers see dma_user as true?

CPU1                                 CPU2
mtk_remove()                         mtk_pending_work() [RTNL held]
  mtk_stop()                           mtk_stop()
    reads dma_user == true               reads dma_user == true
    dma_user = false                     dma_user = false
    drops dma_refcnt                     drops dma_refcnt

That would underflow dma_refcnt, or stop DMA and NAPI while another MAC is
still active. The commit message says the guard covers "an interface already
stopped during driver removal".

The same unlocked calls also trip ASSERT_RTNL() in phylink_stop() and
phylink_disconnect_phy().

This appears to be resolved later in the series by "net: ethernet:
mtk_eth_soc: unregister MACs together on removal", which removes the direct
stop loop and stops the MACs through unregister_netdevice_many() under
rtnl_lock().

[Severity: High]
This isn't a bug introduced by this patch, but can the reset work still run
after mtk_remove() has stopped the MACs here?

The works are cancelled only at the end of mtk_cleanup() in mtk_eth_soc.c:

	mtk_sgmii_destroy(eth);
	mtk_unreg_dev(eth);
	mtk_free_dev(eth);
	cancel_work_sync(&eth->pending_work);
	cancel_delayed_work_sync(&eth->reset.monitor_work);

By then DMA is stopped, mtk_hw_deinit() has gated the clocks, NAPI is
deleted and the netdevs are freed.

If a reset is queued while the driver is unbound, mtk_pending_work() selects
MACs by netif_running() rather than by DMA ownership. Could it reopen a MAC
that mtk_remove() already stopped, or dereference a freed eth->netdev[i]?

The monitor work is also cancelled after pending_work. Can
mtk_hw_reset_monitor_work() requeue pending_work after it was cancelled, or
read frame engine registers with the clocks off?

This appears to be resolved later in the series by "net: ethernet:
mtk_eth_soc: drain reset work before teardown", which disables the monitor
work and then the reset work before any teardown.

>  	phylink_stop(mac->phylink);
>  
>  	netif_tx_disable(dev);

[Severity: High]
This is a pre-existing issue, but can the last-user path further down in
mtk_stop() free the DMA rings and RX buffers while the hardware is still
using them?

mtk_stop_dma() in mtk_eth_soc.c polls the busy bits a limited number of
times, then returns void with no error or log if they are still set:

	for (i = 0; i < 10; i++) {
		val = mtk_r32(eth, glo_cfg);
		if (val & (MTK_TX_DMA_BUSY | MTK_RX_DMA_BUSY)) {
			msleep(20);
			continue;
		}
		break;
	}

mtk_stop() then calls mtk_dma_free() unconditionally. That unmaps and frees
the scratch ring, the TX ring, the RX rings and the RX packet buffers.

In hang recovery the engine is already suspected to be stuck, and the memory
is freed before the frame engine is reset:

mtk_pending_work()
  mtk_stop()
    mtk_stop_dma()          <- poll can expire with a busy bit set
    mtk_dma_free()
  mtk_hw_init(eth, true)    <- engine is reset only here

If a stalled receive or descriptor write-back completes in that window, would
the device write into pages already returned to the kernel?

Should the buffers be kept until DMA is confirmed idle or the engine is held
in reset? The code looks unchanged at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104%40gmail.com

