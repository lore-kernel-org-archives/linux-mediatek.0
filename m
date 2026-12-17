Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB47B606A32E
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 01:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2j0WFBEq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOFwm9SF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dcVs/CiyeqQT59o85UmrpqZBfsNH3sw0BdkszcGYxn0=; b=2j0WFBEqERLXQJ
	sVj+ZNcBQmnRtF62IaAoJbOs3MB+qDar+qKog2UVyr/8zwxbynDXx0tN/FM6S8xjEYXsurCaEMvQt
	VRMgRnr5JWYLyg5Ogr41X72obF3lOXAPcDcnhaSQGWSgfDULoif9YzwurRIaQL77QrmN0O/K5jsSs
	cXZYCw26hAo1Ub1Aao5PDfx+MHLHKi9D3NAZNc3rtBCwPFH5TTstN3aOedpwlYWVNyWrVBoXZNC0i
	DBaTYi40mRm4i6Wr1aToC2Yb2ZmeB6hrb5EVG09xm7rXIOc2oy27hbTLhTrRqRRzpn5VU06e4XQJQ
	eJUrk1H8NNi+aZytmjKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0dF-0000000FVxR-2VuJ;
	Thu, 17 Dec 2026 01:50:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0dD-0000000FVxD-3g3S;
	Thu, 17 Dec 2026 01:50:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47A6C417D6;
	Thu, 17 Dec 2026 01:50:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B041F00936;
	Thu, 17 Dec 2026 01:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472207;
	bh=dcVs/CiyeqQT59o85UmrpqZBfsNH3sw0BdkszcGYxn0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=JOFwm9SFM1LUPavD9NWaNgsVNsTtJhwfyXKyWL66hNiBkYxrofQPv6WCPpdImaAqy
	 gF42MUpCWdviN/wtAoFHxc5Kcla21JC/vC9yWmlcM3LYf94i/SEkwEPIlLnFh3i36F
	 Jy73A5DDUIc4uxEQdu2KAI1NpWSLK0efVOZ6jzNSiCyDNsnZBEImWLnnn3uzBiubju
	 e+lwJukR4WZeW0vtejX1rSeeI3OvZTyd8I+PTeC9haFB1xp+dnPapMqN/H9YvAX8So
	 5UPeFCjk0OVWr0Z1Ey7dg2SnjTuj7ZfYku6h6yK1X/CK0ya36AoU967aZZ9xE8ad5P
	 /+pREWl/TzcBA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA4A3808236;
	Thu, 17 Dec 2026 01:50:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2 0/3] net: ethernet: mtk_eth_soc: fix PDMA transmit
 DMA bookkeeping
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179747220590.2053709.9737703938156724603.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 01:50:05 +0000
References: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
In-Reply-To: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: netdev@vger.kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, sr@denx.de,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, hjf3108@gmail.com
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

On Wed, 09 Dec 2026 15:31:29 +0000 you wrote:
> PDMA packs two buffers in one TX descriptor and completes descriptors
> one at a time. Keep the skb until its last descriptor completes, match
> each unmap with its original mapping and clear the saved lengths on
> completion. The mapping-error unwind in the first patch is shared with
> QDMA.
> 
> The third patch resets the software TX completion index when allocating
> a PDMA ring. This lets the poll loop reclaim buffers from slot zero
> after the interface is reopened.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/3] net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
    https://git.kernel.org/netdev/net-next/c/26141876f3e1
  - [net,v2,2/3] net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice
    https://git.kernel.org/netdev/net-next/c/7da4b10260b8
  - [net,v2,3/3] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
    https://git.kernel.org/netdev/net-next/c/cbfa75455e9b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



