Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A74606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y83Q7gdT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLsALi/v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AMvWEwGzZLhWab+8eW8WUSNHaA4m4xFM/aDtI6UU6bE=; b=Y83Q7gdTt18xNm
	RCXU9N4nEqrDmHdu8NtBBjkWOujl4s0km6Oidd+tF55SAAPtBFmpBr0vvwoH4QxXakyMP6qyCkn7S
	1/OgqsusUdM/P7b45bEDkvWv11sEIxxbFYyB0w8wFjoJj9WU/T+K8cNDHwW43KtH6itbJaAuyNAD1
	MBrE0ZdZZPrvsQy4sZqjOU8VE5vlgP1Jo/hqrKqdfj7RgQw+65zTQkkJyEeRZmN7cbHIp/6AGuNYS
	ZU6KJ4NNy9lEOB4/2YGVPagOfqlxoGbAa3xuDG/97XtzaXHnH4V9Ft2fJx1gJjD1+qIEFyDHnlXvd
	LEt0DyoWJTWnOKJiIWjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNQ-00000006IPG-29Rt;
	Wed, 30 Dec 2026 19:30:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNH-00000006ILe-1aXc;
	Wed, 30 Dec 2026 19:30:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DADDA4130F;
	Wed, 30 Dec 2026 19:30:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7771F000E7;
	Wed, 30 Dec 2026 19:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659014;
	bh=AMvWEwGzZLhWab+8eW8WUSNHaA4m4xFM/aDtI6UU6bE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cLsALi/veDS7xDY09ARh2B7XzwTAShNjW/j3BC1cQVcpZSAK1LSZhLkLrOvKmyEAU
	 vRTS0EP5k96kf1YPcjUD6h9UMGwD5OndLqcUSdby1upYNV4w8yQf+nX1g7aMzQgRCa
	 RZIrqnDJR8heVMPPOrt6LsatPTosDCWskxmwyscGpu7zbQJQ5ydBmiRBxoKAkbWKFn
	 wRXy3Ko+CVWHNrdRQuDA5+r/m/8ibbAG82nq0TaK3aSMRIM2pzwEnXO5xdbkNXVJz9
	 hqmtIJCgunrYmCc5XhgGml6Wlf8U7z0/uUVDVmhuRgOlR2jBLcdfqO4aLjfq6DvGqI
	 LjK7i9F7LydUA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C88380820F;
	Wed, 30 Dec 2026 19:30:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: look up offloaded flows
 under RCU
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179865901328.3646847.8454592563497058398.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:13 +0000
References: <20261225-mt7620-rcu-net-1225-v1-1-a97796ac6030@gmail.com>
In-Reply-To: <20261225-mt7620-rcu-net-1225-v1-1-a97796ac6030@gmail.com>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 pablo@netfilter.org, ilya.lipnitskiy@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 17:39:19 +0000 you wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> mtk_flow_offload_replace(), mtk_flow_offload_destroy() and
> mtk_flow_offload_stats() call rhashtable_lookup() without holding the
> RCU read lock. With PROVE_RCU the first offloaded flow reports:
> 
>   WARNING: suspicious RCU usage
>   include/linux/rhashtable.h:638 suspicious rcu_dereference_check() usage!
>    lockdep_rcu_suspicious
>    mtk_flow_offload_replace
>    mtk_flow_offload_cmd
> 
> [...]

Here is the summary with links:
  - [net] net: ethernet: mtk_eth_soc: look up offloaded flows under RCU
    https://git.kernel.org/netdev/net/c/8d65f0e52a8f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



