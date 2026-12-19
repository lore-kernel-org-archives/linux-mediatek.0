Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71010606A337
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 17:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RoojK92T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZDE8gDq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OYVE+wtKaXWmnnxZRF7S9C/s5EnE9ImtJqf51OOlAY4=; b=RoojK92TmYQEHS
	nM1XnD6d69hZbKOioe8HSt1ewE1NuclleSqZlynGYnmxh2veoyyQA3CQRFOjAAwYTrFSvcsCaJ7Dm
	CgG73UsdYfSvQmWqLUZ3YYyDnSVFsldJw2DQT71GMpS3xiGPzW6M3GIZvlcs1OXSTf82NVvHTBX1h
	gxO+rwU+Gw5T4axh3n2VpmyQtOGh0N5I7LHLdu7O972CXKjjghBgxHg1GtnWdKv1uoVpNjXZ3nQLw
	W8HRDkI4md98mpgdPzO4+CtWKw3XnVjjvrx6fbaeRzJIBXufKDhzpSoI4z9Vhzcd5adnK+UevE0fx
	nUc+ixNqX/jQlgZH9lfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xey6N-00000005AZK-0JWg;
	Sat, 19 Dec 2026 17:20:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xey6K-00000005AYu-2zjl;
	Sat, 19 Dec 2026 17:20:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C5E0660AAB;
	Sat, 19 Dec 2026 17:20:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799EE1F000D9;
	Sat, 19 Dec 2026 17:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700807;
	bh=OYVE+wtKaXWmnnxZRF7S9C/s5EnE9ImtJqf51OOlAY4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hZDE8gDqRHV9pjs/oSRLVBkSlrsa+up4kY8HxAcT2504LfQ3pbvto8OjUGRv9Isy3
	 5VMLfFPIOfuM/zTEvvGNNbvAsJ/4cqakKUXVVQljAY4ood6tRpexUQuy02fQ4Tk+bL
	 4GIA8MN3OtKTlLv85FhN/LYdSUiHDzEGbDO7KrS4Eq21zcBn3eT1pv51Tnp5ejZ//I
	 oiAOkdaEIQzB8LoumK6xOYoSlPa+gjcxGqCH3UatblXiYbTgujRLyfiD/KLxEvyshs
	 d2BuxCW24x3aOymJ8XR4ImHCDJHJX3TCy6xjbupX5f8iK/zfvq86Ir9m8xMuWnLChq
	 5nzYF8U4AebDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FCEF39D0C2F;
	Sat, 19 Dec 2026 17:20:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net 0/3] net: airoha: NPU/PPE IRQ, device-link,
 and stats lifetime fixes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179770080625.2405585.10797044199794714740.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:20:06 +0000
References: <20261211014852.2956651-1-yyh94306@gmail.com>
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
To: Yanghan Ye <yyh94306@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 17:48:49 -0800 you wrote:
> This 3-patch series fixes three bugs in the Airoha EN7581/AN7583 NPU
> and PPE offload path:
> 
> 1. Mask REG_IRQ_STATUS with NPU_IRQ_RX_MASK(q) in
>    airoha_npu_wlan_irq_status_get() so one WLAN RX ring handler does not
>    acknowledge the other ring's pending interrupt bit.
> 2. Switch offload consumer device links in airoha_npu_get() and
>    airoha_ppe_get_dev() to DL_FLAG_AUTOREMOVE_CONSUMER so consumer unbind
>    or probe failure tears down the managed dependency.
> 3. Release npu->stats with devm_iounmap() at the start of
>    airoha_npu_ppe_deinit() so Ethernet teardown/reprobe does not leave
>    orphaned mappings on npu->dev.
> 
> [...]

Here is the summary with links:
  - [net,1/3] net: airoha: npu: acknowledge only the requested WLAN RX IRQ
    https://git.kernel.org/netdev/net/c/7dd7820c6071
  - [net,2/3] net: airoha: autoremove offload provider device links on consumer unbind
    https://git.kernel.org/netdev/net/c/f3c90fdda1ea
  - [net,3/3] net: airoha: npu: release PPE statistics mapping on deinit
    https://git.kernel.org/netdev/net/c/2a4f53590464

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



