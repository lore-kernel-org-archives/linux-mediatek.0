Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFAC606A32F
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 01:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G3yza/3b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEvbI6a8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VX+nqSkkFY73ZX9VODmAIld8t7HP3J6lVRNMRlAWZJE=; b=G3yza/3bRwrE4J
	G5TmxZR4EFG9kqS5JaAYJR0MXHRUsjGk+GaYmnSkYo9HF2xLjhG+NX7S1rJVUl35z11AhFJH98quJ
	qrUU9Sk8+Bjai8HM5qtP7+Vdq3gLU1HD1zTPM62Qqy5WytF0nmHy07WU4+NwdaoG8hHMSZxjUvgg3
	n7wusV3L6R4AitdzdZVwJSDMOl+e5OqzgROHctwHBdmy1okbyoARF2+X2q/QE3C9gND3yt/lH0OV0
	Oi3jKvnYvHXrr5OgGXXUDz+eg9VQ2IquSUCs2Qqi4c+X/RvG2+1FdrTcYosonYbouDusBCeNAOJdb
	61bvpNpSL+tJA68o9GQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0dR-0000000FW0W-2qBL;
	Thu, 17 Dec 2026 01:50:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0dG-0000000FVxM-0nCm;
	Thu, 17 Dec 2026 01:50:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDB77612B1;
	Thu, 17 Dec 2026 01:50:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18711F01564;
	Thu, 17 Dec 2026 01:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472208;
	bh=VX+nqSkkFY73ZX9VODmAIld8t7HP3J6lVRNMRlAWZJE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SEvbI6a863S3r7aNZxMUnTAsiN27OYYJIdoMqqg5CfYceeS9AFqm7Qs5vmkJrInmX
	 z+eqFcJZuIta6vjSM/UXqVJROWUXzgWcamFZTnx0cKK4s9uIKrNuEtEgDFapx//lxK
	 EQHZyWXPAGT94DP4gLZvWnNposEqbezGt5/j6aG3ej+uR/mhyr6yhYIDG59rNQkyS7
	 ECnZ/ZqGlIguKQVfyFfxcjXEK8c5zSgIn2kROAQE8SqB9QXePzlVN5BsuJfVAdOEpd
	 Z7veZ8qYA8QkffcmgFOVBSEU1ASxJZVRWxdn7metjTtvrtL78K3nQ2zr6FiiYY1BDH
	 HZCBqRIdO6xEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A3B3808236;
	Thu, 17 Dec 2026 01:50:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next 00/13] net: ethernet: mtk_eth_soc: add support
 for
 RT3883 and related SoCs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179747220714.2053709.18144025672235692283.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 01:50:07 +0000
References: <20261205172152.3142989-1-hjf3108@gmail.com>
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dormancygrace@gmail.com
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

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 01:21:39 +0800 you wrote:
> Adds support for RT3883 and related families to mtk_eth_soc. It is
> similar enough to MT7628 that it can be added alongside the branches for
> MT7628.
> 
> Tested on ASUS RT-N56U, RT3662F, an RT3883 family chip.
> 
> Not tested on the other chips added in the patch series, those patches
> are RFT. If there are no testers for this,
> I will remove it in later revisions.
> 
> [...]

Here is the summary with links:
  - [net-next,01/13] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
    https://git.kernel.org/netdev/net-next/c/cbfa75455e9b
  - [net-next,02/13] net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the register map
    (no matching commit)
  - [net-next,03/13] net: ethernet: mtk_eth_soc: add a per-SoC TX done interrupt mask
    (no matching commit)
  - [net-next,04/13] net: ethernet: mtk_eth_soc: complete PDMA TX on the right MAC
    (no matching commit)
  - [net-next,05/13] dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
    (no matching commit)
  - [net-next,06/13] dt-bindings: net: mediatek,net: add ralink,rt3883-eth
    (no matching commit)
  - [net-next,07/13] net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
    (no matching commit)
  - [net-next,08/13] net: ethernet: mtk_eth_soc: add RT3883 support
    (no matching commit)
  - [net-next,09/13] net: ethernet: mtk_eth_soc: allow building for RT5350
    (no matching commit)
  - [net-next,10/13] dt-bindings: net: mediatek,net: add ralink,rt2880-eth
    (no matching commit)
  - [net-next,11/13] net: ethernet: mtk_eth_soc: add RT2880 support
    (no matching commit)
  - [net-next,12/13] dt-bindings: net: mediatek,net: add ralink,rt3050-eth
    (no matching commit)
  - [net-next,13/13] net: ethernet: mtk_eth_soc: add RT305x support
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



