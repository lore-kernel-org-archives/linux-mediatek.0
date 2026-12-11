Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E64D606A329
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 22:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0O3x3Cz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUyf6Nb7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vMNBQ+koBIF1f4vZg/868u/0EodNo29wzuVvmR+CSG0=; b=L0O3x3CzPXSWIp
	2tqaeKOmcg52qoJQAXnOrdHHL0sB9Tsg2HaJgoyBb6WxIr0ppBkc/J4t81K4y5ByL3jCPnQF6ueV1
	5aKkX/gvgZdoUyCyFM5SCi/qdhpES7Ir9AyNFR9OVrn/j1T5vg/sI6XB/MlNP8y9diKhRmt6dBPKi
	I9n5zBU7meRJaLOO2S3bo2z3RjlqIz7pXL+CwHc9M/v7sDUyzIYjS175rnztrMRHroUKyw5j5iPC/
	v/t9SOXoBqmm6aE4AownvXrCkSp0bNPV4eFxHavXIKnXJ2Jc7QFP3aPkGZb0m5bhonc9X5EJv3AV+
	LRkkWii73nRNeMBaEqew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Hq-0000000275A-3asd;
	Fri, 11 Dec 2026 22:40:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Hj-0000000271G-1zv6;
	Fri, 11 Dec 2026 22:40:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E5B2361EE7;
	Fri, 11 Dec 2026 22:40:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64B11F01565;
	Fri, 11 Dec 2026 22:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028814;
	bh=vMNBQ+koBIF1f4vZg/868u/0EodNo29wzuVvmR+CSG0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZUyf6Nb72pkph4C+RL4ysYpj/W+dJHcj+yq/T46OuNfkp3S4q5fQ+LCjDb402rsyx
	 4q74rBI0+O4PAqttyMxwSQ4NLBH/EYNXm4JJFO/h85P45W3bWpfq38y0SFvd1ArjcH
	 hH51b6ZKjbdwL6Vtab44mLmH1Mt7id4JN7NlMtDaDtrGuTarYyPR0KHvebGrrJcb48
	 sFaTxHC2bFsr9kytjpRAmJIwCDmxjJoGJuJWjtAnFw3wcIKDsLeaE3gpLxv15gwVbo
	 Kg1jkJUSVIe0HRL9EREWZLU659Bzyz+IJOVep0pjMccjKcjJGuyKN9hOEFnJGC//vB
	 zgyTqSQ0o/rWA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BC03808236;
	Fri, 11 Dec 2026 22:40:14 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with
 mtk_wed_free_rx_buffer
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179702881315.989612.10854481786496298022.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:40:13 +0000
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
In-Reply-To: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 sujuan.chen@mediatek.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, sashiko-bot@kernel.org,
 stable@vger.kernel.org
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

On Tue, 08 Dec 2026 21:25:21 +0800 you wrote:
> mtk_wed_free_rx_buffer and mtk_wed_hwrro_free_buffer leave
> rx_buf_ring.desc, hw_rro.desc and hw_rro.pages set.
> 
> On v3 hardware, this would lead to double free because
> mtk_wed_hwrro_free_buffer is called twice and the NULL checks are
> bypassed.
> 
> [...]

Here is the summary with links:
  - [net,v3] net: ethernet: mtk_wed: fix double free with mtk_wed_free_rx_buffer
    https://git.kernel.org/netdev/net-next/c/5d669861e77e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



