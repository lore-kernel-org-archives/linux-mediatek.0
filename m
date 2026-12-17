Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0535D606A332
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 11:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rxy+fSMF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUdrriQG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zP7dpl5irFNeuKrQXPS0biMr7c1I1Ndq2YpbRd+xXV8=; b=rxy+fSMFjdu7JXofHvPbxPZCui
	Kr0l0vgmKeWWoeO8fr2i9i8o430LvOHwMkIQRbUgafxa0o9RuER/V6+vHuRSAfsvaPKZKs//Z0dQ2
	r1h96Xc3kmB69wOq65B4MltskU5gq6sm5ErLyUZcIg5tK12bWTHz+XxYojaR01NVxuVEcyfmC6VhT
	STuh/EDu6hzuIYQXRhJ5KPx4sZuPWZ+zEnQGNRNYZJMa6D2y0qQ52NHSrceKshEDgk0029imlqxr7
	IJfw06mLXOxvSutZ+D1dXqROPJu0Gfl98A/+CcYUwkLJuZ1tnqU9Zcbmm+FZaXdtA/3KBeRfMXK1y
	yMDeKQIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9u3-0000000GdJ0-2uWp;
	Thu, 17 Dec 2026 11:44:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9u2-0000000GdIR-07oY;
	Thu, 17 Dec 2026 11:44:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AACFE407C6;
	Thu, 17 Dec 2026 11:44:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28E91F01564;
	Thu, 17 Dec 2026 11:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507845;
	bh=zP7dpl5irFNeuKrQXPS0biMr7c1I1Ndq2YpbRd+xXV8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PUdrriQG/xEXDr51Wgqe13kAH6fj6QRP2HYnva/03XDGewIzBXHdmWlKHEtoC5qS4
	 C+Srfo+Up4VT4JnMo/Ej0+q/OBEzR3LSaTKtnQxyXfxBwCKhvogNdrTnbrbjCE0NT7
	 BMZ3jIaLZyARrntcWNZKH5bYMeS5wSFLuSrydGLsB82SD4/lFmai4AS44gZXLMgou7
	 CDDuRvv9BD48d5znHhwBIlrrU+qaHJGHHFmB5mEq75axotC5pJUOOh12Jn4buXBBZJ
	 nkSh/UJGqZByPzyoR65G3Eiv9FDSstoUHyTYXj9akJaXRB1jpC+hXdrK05HaBYe9yr
	 vplSssi5U5yWw==
Date: Thu, 17 Dec 2026 11:44:00 +0000
From: Simon Horman <horms@kernel.org>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Daniel Golle <daniel@makrotopia.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net v2] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
Message-ID: <20261217114400.GR192805@horms.kernel.org>
References: <179696477524.2232737.1081229942572447236@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179696477524.2232737.1081229942572447236@gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 04:52:55AM +0000, Alex Guo wrote:
> mtk_add_mac() allocates a net_device and returns -EPROBE_DEFER from
> of_get_ethdev_address() without freeing it, unlike its other error exits,
> which go through the free_netdev label. In addition, mtk_probe() jumps to
> err_deinit_hw when mtk_add_mac() fails, which is below err_free_dev, so
> the net_devices of MACs added by earlier loop iterations are never freed.
> This happens on every probe deferral, for example when the nvmem cell
> with the MAC address is not ready yet.
> 
> Freeing those net_devices is not enough on its own:
> 
> - Each MAC registers a netdevice notifier embedded in its private area,
>   but only mtk_unreg_dev() unregisters it. The other probe failures that
>   jump to err_free_dev (IRQ requests, mtk_mdio_init(), which can also
>   return -EPROBE_DEFER) skip mtk_unreg_dev(), so mtk_free_dev() frees
>   net_devices whose notifier is still on the netdev chain.
> - Each MAC has a phylink that points into its net_device and may be
>   registered as the upstream of an SFP bus, but the driver never calls
>   phylink_destroy(). Once the net_device is freed, a later SFP event
>   would write to the freed memory through the stale phylink.
> 
> Make the -EPROBE_DEFER exit use the free_netdev label, and clear
> eth->netdev[id] and eth->mac[id] there so that the device is not freed a
> second time. Move the notifier unregistration from mtk_unreg_dev() into
> mtk_free_dev() and destroy the phylink there, so that every path that
> frees the net_devices, including mtk_remove() through mtk_cleanup(),
> does both first. In mtk_probe(), jump to err_free_dev when mtk_add_mac()
> fails.
> 
> Fixes: 1d6d537dc55d ("net: ethernet: mtk_eth_soc: handle probe deferral")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
> 
>     Changes in v2:
>     - Destroy each MAC's phylink before freeing its net_device; v1 started
>       freeing the earlier net_devices while their phylink, possibly bound
>       to an SFP bus, stayed alive (Sashiko review).
>     - Unregister the netdevice notifiers in mtk_free_dev(), so the other
>       probe failures that jump to err_free_dev also drop them (Sashiko
>       review). mtk_add_mac() failures now jump to err_free_dev instead of
>       err_unreg_netdev.
>     - v1: https://lore.kernel.org/r/179665778498.1183099.8246812044237467973@gmail.com

Reviewed-by: Simon Horman <horms@kernel.org>


