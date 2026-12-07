Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC24606D9AF
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 12:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T6TDFYRT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5qQYCbP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p4dmyV/Ysvbf5O0m2ILH6CqVGAjT+/8WY1veQiGSiyQ=; b=T6TDFYRTIA+Man
	YfHk3HLV0rWNiS2t4okewnrMxLvMqqTPevAdQNP518P83vLI6JAOLL/kZUE7BRPafywpT1e2FaJ45
	QS60Vpoozv0UTG2lpV3iQSJDb5ssBWUPi3maOmjVFO0lTs6b2nncSduA4KacJoBPxJNw8nmgBp9Wo
	xqI1IvoTb6mLMMfnO8ALVzuncP0XMKj6iqTJpWKVpxRGyEN0OWctdxuEcVoKKIzQBSMSFg489itEL
	0CUSDUUUES6tv0pjT1Frr80bOyi0qe3ll6EV1d4NE0N0W7Cy9M+LXxbTT6Q23w7qM/JjO685IHEMG
	WjC1/dQrsoWBqntjtPIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXO4-00000005UPp-2hfH;
	Mon, 07 Dec 2026 12:00:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXO3-00000005UOz-039m;
	Mon, 07 Dec 2026 12:00:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2BD4561DE0;
	Mon,  7 Dec 2026 12:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD65F1F0093B;
	Mon,  7 Dec 2026 12:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644805;
	bh=p4dmyV/Ysvbf5O0m2ILH6CqVGAjT+/8WY1veQiGSiyQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=n5qQYCbPe3NJzyJ2crUcVRZ053jJGKmmCsTA4IKrL8Upul6wj37YeNxmL0Ijs+aI7
	 K1qa8Ix6I5vgBojlWiB5C6bl0lfDLg4MbDmOgZRyF3MDKytY5ewYs6mRHukTDSDhKQ
	 VdnA2dthRVN+ltYpClnw+Yhc9YFAgueotuz3bkhE0K2cR3Fu9hgQhuqGDbQMdY6SvI
	 rTnLvWzuYdGLhDVxt2GpVU5Ixuw1yQTec0LFkFaF/rVw9UK8duvtW5Z/f7V9r7wXam
	 qgzE72kDneNJAKveJjqdP/z14PU1vJmY9dJhqSV6pW1N9eNkQ85LIST5X+iJF3ByP3
	 mr3kQ7IpUtQpA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B00DB3808236;
	Mon,  7 Dec 2026 12:00:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: reset dma_addr for every
 RX
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179664480440.3607172.4068995503520904431.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 12:00:04 +0000
References: <patch-d7f0fb2678768cc97f1e9fb7ff0a27b5@loljews.com>
In-Reply-To: <patch-d7f0fb2678768cc97f1e9fb7ff0a27b5@loljews.com>
To: Sandeep Haemoon <sandeeph@loljews.com>
Cc: netdev@vger.kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel@makrotopia.org, eugene@fiftyone-percent.net,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 01 Dec 2026 01:16:10 +0200 you wrote:
> mtk_poll_rx() keeps one dma_addr_t across the whole poll loop and only
> refreshes it when a replacement buffer was mapped for the descriptor
> being processed.  The paths that jump straight to release_desc (no
> netdev for the source port, MTK_RESETTING set, or a refill allocation
> failure) re-arm the descriptor with the buffer it still holds.  The
> address written back must therefore come from the descriptor's own
> rxd2, and the release path relies on dma_addr being DMA_MAPPING_ERROR
> to select those bits.
> 
> [...]

Here is the summary with links:
  - [net] net: ethernet: mtk_eth_soc: reset dma_addr for every RX
    https://git.kernel.org/netdev/net/c/62a62abea315

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



