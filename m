Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F083606A32D
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 15:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qURB+3fN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQVK/xJq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ggoHSLejfLKvy3SDiHurk6qbQyLdOjjNsU+6Rs57gII=; b=qURB+3fNDDgnwm4XRwJA0lLRuO
	hhsqKJG3sgSIgN72HA2RN2CnE1zqu0b0qWuOo2X8EE8TfHV7GM7K9Bg77OHUAiPR4Tcu6sNhevJ36
	27yvbNZKvO34VeuXPMP5Fvb85zCsSdPXhK6D/Cw6fviC7j2zq3uGyCAC4V4AASkDGSwjCnCsAbOUm
	U1H+tzwmk7V5W3VzSeVdZ/JihgSF7NyP3x1kjq6QZFqVq2dtsJe3nLUsUIhwJNke8fcFloqbwlvgl
	g4g5VgOf646MfIG5XrrAiOeG3d+kFlMQTeqDhVT2HuG5rsDL8qXyRRuWDp9weSFQ9AAX8w4FaBvm5
	3Yh6mRsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgFl-0000000FnPT-3opq;
	Thu, 10 Dec 2026 15:40:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgFk-0000000FnNf-1bFU;
	Thu, 10 Dec 2026 15:40:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6114362F06;
	Thu, 10 Dec 2026 15:40:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF6D1F00A04;
	Thu, 10 Dec 2026 15:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917215;
	bh=ggoHSLejfLKvy3SDiHurk6qbQyLdOjjNsU+6Rs57gII=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bQVK/xJqahiPyGpUr9HMy+rv651XFj5k+af0n3YNcBCAfKq78bmsNOQhL4WR2YnDE
	 Ev2C0dVdBdUfHV4LGkHekhrksaDsEFi0VpQmrtWZpTe6tkkI7M+1ntPyMtpq8IrVC5
	 FzRiiFBVZjlVe/opQ9Um1HYLyPSkhkHI/5hhHVEG9ZyfyxsVyQeZglQ0O1pXrinomD
	 C5cZaZXDN+uj/kGCztjM+rMLjle4zOq2aX+xxrj1UjjjoQ43GLVwi75A0/OcOgNmZh
	 zpx9uc+CXnT64p86zBeYPPg39ydTO3ymYeoKAggUG/vUoCQy9sicyQJT73yna+EwUu
	 BdMBIQ2Agdc6Q==
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Thu, 10 Dec 2026 15:40:13 +0000
Message-ID: <179691721395.3148.2873725317237593294@kernel.org>
In-Reply-To: <179665778498.1183099.8246812044237467973@gmail.com>
References: <179665778498.1183099.8246812044237467973@gmail.com>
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

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch now frees the net_devices of earlier MACs when a later
  mtk_add_mac() fails, for example on nvmem -EPROBE_DEFER.
- [High] The patch only unregisters the per-MAC netdevice notifiers when
  mtk_add_mac() fails.

--

net: ethernet: mtk_eth_soc: Free netdevs when mtk_add_mac() fails

This commit makes the -EPROBE_DEFER exit in mtk_add_mac() go through the
free_netdev label and clears eth->netdev[id] and eth->mac[id] there. It
also changes mtk_probe() to jump to err_unreg_netdev when mtk_add_mac()
fails. As a result, MACs added earlier have their notifiers unregistered
and their net_devices freed.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 6c8b039fad415..cfe75cfce5536 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -5294,7 +5296,7 @@ static int mtk_probe(struct platform_device *pdev)
>  		err = mtk_add_mac(eth, mac_np);
>  		if (err) {
>  			of_node_put(mac_np);
> -			goto err_deinit_hw;
> +			goto err_unreg_netdev;
>  		}
>  	}

[Severity: High]
Can the phylink instances of the earlier MACs still use their net_devices
after this path frees them?

Each successful mtk_add_mac() creates a phylink that points into the
net_device private area:

mtk_add_mac()
    phylink = phylink_create(&mac->phylink_config,
                             of_fwnode_handle(mac->of_node),
                             phy_mode, mac_ops);

phylink_create() stores pl->config = config and
pl->netdev = to_net_dev(config->dev). If the MAC node has an sfp phandle,
phylink_register_sfp()->sfp_bus_add_upstream() also registers pl as the
SFP bus upstream.

I couldn't find a phylink_destroy() call anywhere under
drivers/net/ethernet/mediatek/. Before this patch, the earlier net_devices
were leaked on this path, so the stale pl still pointed at valid memory.

Now take the case where MAC A is added and MAC B gets -EPROBE_DEFER from
of_get_ethdev_address():

mtk_probe()
  goto err_unreg_netdev
    mtk_unreg_dev()          /* only unregisters the notifier */
    mtk_free_dev()
      free_netdev(MAC A)     /* phylink_config freed, pl still live */

If the SFP cage binds after this, sfp_register_socket()->sfp_register_bus()
calls the upstream link_down and attach ops on the stale pl. Then
phylink_sfp_attach() does:

    pl->netdev->sfp_bus = bus;

That write lands in the freed net_device. If the cage is already
registered, the SFP state machine callbacks run asynchronously and would
also read pl->config and pl->netdev.

The commit message says the later cleanup steps on this path are no-ops,
but it doesn't mention phylink. Should each MAC's phylink be destroyed
with phylink_destroy(mac->phylink) before free_netdev()? That could go in
mtk_free_dev() or in the mtk_add_mac() unwind.

[ ... ]

> @@ -5397,7 +5399,6 @@ static int mtk_probe(struct platform_device *pdev)
>  	mtk_mdio_cleanup(eth);
>  err_free_dev:
>  	mtk_free_dev(eth);
> -err_deinit_hw:
>  	mtk_hw_deinit(eth);
>  err_wed_exit:
>  	mtk_wed_exit();

[Severity: High]
The commit message says the netdevice notifiers of earlier MACs are never
unregistered, even though their private area gets freed. Is the same
problem still reachable from the other gotos to err_free_dev in
mtk_probe()?

On MTK_QDMA SoCs, every MAC added by the loop has already done:

mtk_add_mac()
    register_netdevice_notifier(&mac->device_notifier);

These later failures jump straight to err_free_dev and skip
mtk_unreg_dev():

mtk_probe() {
    ...
		err = devm_request_irq(eth->dev, eth->irq[MTK_FE_IRQ_TX],
				       mtk_handle_irq_tx, 0,
				       dev_name(eth->dev), eth);
		if (err)
			goto err_free_dev;
    ...
	if (err)
		goto err_free_dev;

	/* No MT7628/88 support yet */
	if (!MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
		err = mtk_mdio_init(eth);
		if (err)
			goto err_free_dev;
	}
    ...
}

mtk_free_dev() then calls free_netdev() on each net_device while its
notifier_block is still on netdev_chain. The only
unregister_netdevice_notifier() call is in mtk_unreg_dev().

mtk_mdio_init() can return -EPROBE_DEFER from of_mdiobus_register(), for
example when a PHY reset GPIO or a reset controller isn't ready yet. So
this also looks reachable on an ordinary probe deferral. The next netdev
event or register_netdevice_notifier() call, including the one on
re-probe, would walk through the freed notifier_block.

mtk_unreg_dev() already skips unregister_netdev() for netdevs that are not
registered. Could these error paths also go through notifier
unregistration?

The mtk_mdio_init() failure case would need a label that skips
mtk_mdio_cleanup(), because mii_bus is allocated but not registered at
that point.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179665778498.1183099.8246812044237467973%40gmail.com

