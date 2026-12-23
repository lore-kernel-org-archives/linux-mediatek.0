Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3F8606A683
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 12:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sBRMO+0A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8pKtMPr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/GK9O/qu0ECOQSlZBWKXZR7auPQb2mm9SdpV9AShCiQ=; b=sBRMO+0AtbWq39EnyoXRLLfmjn
	DJzc6320Ldw89hLYwPpG296wybaTgpx/rzsrY0vowAeYrbCUspZzvcCpZhJ8/Z5J187DwFfnBfeLM
	+7vEfqmnhjqji105R5EzHRnh97qwa812KGA+hbBpAmyhytvNLKz0gZ7AwYaiDCm6gTZgplOXLbIxr
	axw2UG5/6ee0WzE8L2iSLDBJHjWG7WOQYDzdLaX6XVnZ1bfJpkrMqM5qUy38WzfSC03b7v8MUb75C
	wV/EQB/ilXBH8EbvWlE7zOFMHbtP3Ukw6KY2AmQizQRui30pBGDEkA6MLuFjxOpaDYlRBFeXoSGhs
	d1E5VEow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLt4-0000000DOdg-0FJV;
	Wed, 23 Dec 2026 12:56:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLsx-0000000DOb4-3uTw;
	Wed, 23 Dec 2026 12:56:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB03344434;
	Wed, 23 Dec 2026 12:56:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6F31F000D9;
	Wed, 23 Dec 2026 12:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030563;
	bh=/GK9O/qu0ECOQSlZBWKXZR7auPQb2mm9SdpV9AShCiQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e8pKtMPrv95yzhLg4PIyIHKIDgmGKWp1Zn59PkQbR7sXutl+ZU2UANUnjZ9m/CjpQ
	 GDxx987YOM2ejq3kNFfIOXdkcPwNGqcjBRVyqzLWM2ZcgkwrE0tDbQfDiPEXK7TVbx
	 lDL1MUAftM8RtKhVeWbXHP7gIuvRg1FuZE4R2DfpNpI18yk3PLFUQnhxaj/8E4f/uo
	 3B2lYcsClVZrFsau7Rf1rb24Qfzgsdso34itomei/nCav4A9oChXVp6YKm4elUAtd/
	 m8pdKUr/zxpLRTGU6+lSsqxxaVLkw7F21XaEJIvYhJkywLPbUsX01eYzKCoWmFcWtz
	 BJgOzbgaORl8Q==
Subject: Re: [PATCH net v2 4/8] net: ethernet: mtk_eth_soc: drain reset work
 before teardown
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
Date: Wed, 23 Dec 2026 12:56:01 +0000
Message-ID: <179803056163.179043.4269114486611088120@kernel.org>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-4-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-4-0723d5df86db@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The fix depends on the permanent-disable semantics of
  disable_delayed_work_sync() and disable_work_sync(), called in the new…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a use-
  after-free on probe failure.

--

net: ethernet: mtk_eth_soc: drain reset work before teardown

This patch adds mtk_stop_reset_work(), which disables and drains the DMA
monitor delayed work and the pending_work reset worker. The helper is
called before mtk_unreg_dev() in mtk_remove() and in the mtk_probe()
failure path. The old cancel calls are removed from mtk_cleanup().

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 71d1e05d4bc55..455235ce3c83e 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -4529,6 +4529,15 @@ static int mtk_free_dev(struct mtk_eth *eth)
>  	return 0;
>  }
>  
> +static void mtk_stop_reset_work(struct mtk_eth *eth)
> +{
> +	/* The monitor rearms itself and the TX watchdog can still queue
> +	 * a reset. Drain both before taking RTNL, which the reset needs.
> +	 */
> +	disable_delayed_work_sync(&eth->reset.monitor_work);
> +	disable_work_sync(&eth->pending_work);

[Severity: Low]
This isn't a bug in this tree, but should the commit message say that the
fix depends on disable_delayed_work_sync() and disable_work_sync()
disabling the work permanently?

These helpers first appeared in v6.10. The Fixes: tag points at
7c78b4ad9bbd from 2016, so stable will try to apply this to 5.10, 5.15,
6.1 and 6.6. None of those trees have these APIs.

Replacing them with cancel_*_sync() in a backport would not be
equivalent. In mtk_remove() the netdevs stay registered and running
between mtk_stop_reset_work() and the mtk_stop() loop. In that window the
TX watchdog can still queue the worker again:

mtk_tx_timeout() {
    ...
	schedule_work(&eth->pending_work);
}

Only the disabled state turns that call into a no-op. After a plain
cancel_work_sync(), mtk_pending_work() could be queued again. It could
then run after mtk_hw_deinit() has gated the clocks, or after
mtk_free_dev() has freed the netdevs.

Patch 2 of the series ("net: ethernet: mtk_eth_soc: track DMA ownership
per MAC") has explicit stable backport notes, and this patch has none.
Could a similar note be added here? Without one, a stable or OpenWrt
backporter has no way to tell that a cancel-based backport leaves the
race open.

> +}
> +
>  static int mtk_unreg_dev(struct mtk_eth *eth)
>  {
>  	int i;

[ ... ]

> @@ -5407,13 +5414,9 @@ static int mtk_probe(struct platform_device *pdev)
>  	return 0;
>  
>  err_unreg_netdev:
> +	mtk_stop_reset_work(eth);
>  	mtk_unreg_dev(eth);
>  err_deinit_ppe:
> -	/* A netdev opened while probe was still registering can have queued
> -	 * the frame-engine reset worker, which takes rtnl and drives the
> -	 * hardware; cancel it before anything below is torn down.
> -	 */
> -	cancel_work_sync(&eth->pending_work);
>  	if (eth->dummy_dev) {
>  		netif_napi_del(&eth->tx_napi);
>  		netif_napi_del(&eth->rx_napi);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Can
the probe error paths that skip err_unreg_netdev leave a freed
notifier_block linked on the global netdev notifier chain?

On QDMA SoCs (MT7621/7622/7623/7981/7986/7988), mtk_add_mac() registers a
notifier that lives inside netdev_priv():

mtk_add_mac() {
    ...
	if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA)) {
		mac->device_notifier.notifier_call = mtk_device_event;
		register_netdevice_notifier(&mac->device_notifier);
	}
    ...
}

The only matching unregister_netdevice_notifier() call is in
mtk_unreg_dev(). mtk_probe() reaches mtk_unreg_dev() only through the
err_unreg_netdev label.

Several failures after the mtk_add_mac() loop jump past that label:

  - devm_request_irq() failures go to err_free_dev.
  - mtk_mdio_init() failure goes to err_free_dev. This includes
    -EPROBE_DEFER from of_mdiobus_register().
  - mtk_ppe_init() and mtk_eth_offload_init() failures go to
    err_deinit_ppe.

All of these end in:

mtk_probe()->mtk_free_dev()->free_netdev(eth->netdev[i])

The netdevs were never registered, so their private area is freed right
away while mac->device_notifier is still on the chain.

The next call_netdevice_notifiers() anywhere in the system would then
read nb->priority, nb->next and nb->notifier_call from freed memory. The
same applies to the register_netdevice_notifier() walk when the device
is probed again after a deferral.

There is a related case when mtk_add_mac() fails for a later MAC. That
path does goto err_deinit_hw and skips mtk_free_dev(). Would the netdevs
of the earlier MACs then leak, with their notifiers still registered and
mac->hw pointing at the devm-freed eth?

These probe error labels are unchanged at the end of the series, so the
problem is still there after the whole series is applied.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db%40gmail.com

