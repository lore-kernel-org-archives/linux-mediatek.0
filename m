Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCF0606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 03:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KslfaBle;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuGb4+B2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uoJzqQ16lABwyBCy4JkMoH7ZuiEAy55PQd62zrxWwH8=; b=KslfaBleAGAQrf
	toKlMSRbqbZcGUe/gXcZvs03bKrSMHy1bapfbVxAAYJ2/qXsfFrt1xYqsCCpbdY2e8Mrco3Vo12jS
	WeYmq9jN4hxY00j0Z86wbickQPFeFiVsQJOJXy6lKT20ZpuTSllVkMN0aDNCFQc+U8WaHq5qFqeNx
	7Nhz8x9h6JthYApJ7dO32WIReHM4UVlyaUTlna1AiP3syJAkgDDPkjljwOEFg5BFF16I1+Z3tXfMO
	e2JTOM7v/ad6mHhLKHruPzeF33J1+o1ek5yQ4rwC2L6BDqnz3xaQVeiUVN0hm1FpUW4bimadxRaHi
	pp6h828EpY5W9L9eit1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPH1-00000004WhA-40Wu;
	Mon, 07 Dec 2026 03:20:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPGy-00000004WgH-1SmE;
	Mon, 07 Dec 2026 03:20:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C00E641933;
	Mon,  7 Dec 2026 03:20:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0ED41F0093B;
	Mon,  7 Dec 2026 03:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613615;
	bh=uoJzqQ16lABwyBCy4JkMoH7ZuiEAy55PQd62zrxWwH8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZuGb4+B2tZv/wojGNfzQT8ircDVW5ExwgMeG9dtQBhOUsfn0eh2DfJLX5Inxb01SZ
	 gCUTbUrnhL3nrnbfnaJXHm5EyZuOjS9HLcVkQBwfMY0hIshFkFOZw+oxAiOZvYBSWS
	 VRmsH/maSjPSUyqrA1fBknKK/99MrInXc8fJY4BZckEGgrcCc2984A+1Jb1h05y7ig
	 E6cWbiBH7QbwB5JNjPzFiQ1+3Enht1LYMrZevemL1MHWr1EgJ+gB6QJpWzS6Pf6LoP
	 8LvWDE4f+I1V2gGureJxpdMl2cUpXLvBDmk2LAL69392QttQTn74yddkga8S85KeYe
	 Syl0Jftp+bLFg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A173808236;
	Mon,  7 Dec 2026 03:20:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: airoha: deinit PPE on offload setup failures
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179661361414.3364559.9010169531029230054.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 03:20:14 +0000
References: <20261130074419.98169-1-zhiqizhangg@gmail.com>
In-Reply-To: <20261130074419.98169-1-zhiqizhangg@gmail.com>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: lorenzo@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 netdev@vger.kernel.org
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

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 15:44:19 +0800 you wrote:
> airoha_ppe_offload_setup() calls the NPU PPE init callback before
> waiting for the firmware-side configuration and before initializing flow
> stats.
> 
> When either later step fails, the error path only drops the NPU
> reference. That leaves the PPE side initialized even though setup did
> not complete, while the normal teardown path calls ppe_deinit().
> 
> [...]

Here is the summary with links:
  - [net] net: airoha: deinit PPE on offload setup failures
    https://git.kernel.org/netdev/net-next/c/89f37b2eb090

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



