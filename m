Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A74606A32C
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 11:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F6gdmAij;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7mxeN4N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VFL2DajZx0//sUZj7Zm//+5EYfFTSLdCtBiLHYwGGRM=; b=F6gdmAijcEqT0h
	r5bp8dBEbdYJeAp2MDuh8zhxu+Tvju/b3eGj9D4iCBhRsG3DSVsTP8ViNavAPP/UTZRKZt5tgyyEO
	TPpk9IbPlfpErPPXt3XJ70wiUqm+ZTuvWuAqUcHVOj5gdHCDx2OGHp4Y0ges7T4N1QtQptIw4hPKv
	MoJ0va90IzeD8lpDeu3bMY3Fs1yttbd1VIKaW00YNZV4fcemHKFRCHDmecFWlx1a+c8clpfLfXtB0
	WR9ig8lUvIwf8QalnfA4pn/3HvGlefYY2mtTx6yy6/iCkHpllKyv/XI1i5duMIhH+SiNO2h5hJSdC
	gRlLVxCGbzGMORbGPrVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9qM-0000000GcCp-0IZ1;
	Thu, 17 Dec 2026 11:40:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9qA-0000000Gc3r-1Gkp;
	Thu, 17 Dec 2026 11:40:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC37A41FD1;
	Thu, 17 Dec 2026 11:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4571F01565;
	Thu, 17 Dec 2026 11:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507605;
	bh=VFL2DajZx0//sUZj7Zm//+5EYfFTSLdCtBiLHYwGGRM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=g7mxeN4Nj5N2RcheN6jiSo/neFWb4KlOHVao71ryLNMpqospYTFdpDSRZFeBfo8in
	 Jyscio3/K3hmSPgsXsFIED/cTVkooBtkzgb4TlOoAQbQTV3Fsi1QoLOpxpG9nm1IkR
	 D9uSPRNYfJEz/LVTPzUmNoGemvOHN1lSo7qr26RohvNPhNwY9BhguWP5P44rRj7qBh
	 uWYREwqIlyz6gZJXYkDBbW4svAtgs8CBG82FL0LTipq8a9lPJvrvf1pWxoYteT5f4i
	 XcIvRRh2v4F1KpHPCMsQXc5xvdheazIv15I97Xf4dBVpyIHHMxZcDufQrDvu90vCIb
	 /SUAgQnqmAhrA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7DEB5380A97D;
	Thu, 17 Dec 2026 11:40:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: ethernet: mtk_eth_soc: Free netdevs when
 mtk_add_mac() fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179750760411.2339117.14851385347463605250.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 11:40:04 +0000
References: <179696477524.2232737.1081229942572447236@gmail.com>
In-Reply-To: <179696477524.2232737.1081229942572447236@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 11 Dec 2026 04:52:55 +0000 you wrote:
> mtk_add_mac() allocates a net_device and returns -EPROBE_DEFER from
> of_get_ethdev_address() without freeing it, unlike its other error exits,
> which go through the free_netdev label. In addition, mtk_probe() jumps to
> err_deinit_hw when mtk_add_mac() fails, which is below err_free_dev, so
> the net_devices of MACs added by earlier loop iterations are never freed.
> This happens on every probe deferral, for example when the nvmem cell
> with the MAC address is not ready yet.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: ethernet: mtk_eth_soc: Free netdevs when mtk_add_mac() fails
    https://git.kernel.org/netdev/net-next/c/4b307e743f96

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



