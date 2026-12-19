Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE55A606A331
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 10:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=td3ae2q9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP2+Hiao
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S0Bkpc13/Vk0SdeAUdt53EId82E0weVJQMJ4dfzg7mc=; b=td3ae2q9zujeJy
	+cKwh+8e47odEs3r6ayxmVqjbru8vxaJuRR6VJaiZGXQUhS/E0p7sRp+1eMcFcKBjKQ3OQGqJGYSL
	JBDTrT9KyrgYK6xyWan11FVZFpoB89GGJmQAD8il3H1YFQuyU7azIy9w+0BeLPRCHm49ZTvVL5w1F
	uE96y1GiBpT8DIMKkI1ErO3gyDnNg75U7482T3J0UiE+m0wLwc51ih+ce9Mj55619bG7uWS1Gq1P+
	xQKpBiSUIGv2MmV4l3bzppSWFTrhvAM3wbbf0/wPTnsJWSwdF44CKsR0VL15NGTPKE3qQEm6w2t7Q
	nEfkLJdvx/xHptVUtAHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerOD-00000004ZXt-1mOU;
	Sat, 19 Dec 2026 10:10:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerOB-00000004ZXe-3S5A;
	Sat, 19 Dec 2026 10:10:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1919C40C33;
	Sat, 19 Dec 2026 10:10:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE11E1F000D9;
	Sat, 19 Dec 2026 10:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797675007;
	bh=S0Bkpc13/Vk0SdeAUdt53EId82E0weVJQMJ4dfzg7mc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oP2+HiaoJU+iFQOxuPWiCiB5OEOHdbQ/3S7pkJx8dlmTp5fb5Z8NrjCfLhlcHr7jt
	 mBrJXRIFlIdEXWMr8sxVYAGLJLSMRkfzIs8YhMqY/KUm1BCrWqVTbDCey/DPWz4a/Q
	 3fP8FPY58XTJYXuaAxxu+2mSUxtu9ggr4kp1qPFzcF71IckZkhnv3CPzQLeN0eSZLn
	 n3q/e53NjJzfn/Xcv+s04k807y9fjy8L7wuhYjkhIPWLA3gNY+N5YQ08CtGCN9s9Hv
	 FNOfhDDjkG6nSO4uq/SAajqlfmbKab/n3afZ11PMr5n1+h3djLcak9cN2ebMxTNObN
	 CDvnZBRFWuQpQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E20D13930B20;
	Sat, 19 Dec 2026 10:10:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] net: phy: mediatek: add LED polarity support for
 MT7988
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179767500551.2248921.3858803677768247393.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 10:10:05 +0000
References: <gf65re3MhJh6eIAiPTwnrURhbPOcakgfN3eBmqb6I6zzulF2Efjj8xQzbnjpy3HJhUfjCn_16eE5vI6Sp0S8x-L9JsvXACyQdm2F5d0oUjY=@proton.me>
In-Reply-To: <gf65re3MhJh6eIAiPTwnrURhbPOcakgfN3eBmqb6I6zzulF2Efjj8xQzbnjpy3HJhUfjCn_16eE5vI6Sp0S8x-L9JsvXACyQdm2F5d0oUjY=@proton.me>
To: John <therealgraysky@proton.me>
Cc: netdev@vger.kernel.org, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux-kernel@vger.kernel.org,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 12 Dec 2026 16:07:42 +0000 you wrote:
> From: John Audia <therealgraysky@proton.me>
> The MT7988 built-in GbE PHY driver sets each LED's polarity at probe
> time: LED0 from the bootstrap value of its pin and LED1 from a fixed
> mask. Boards whose LED wiring doesn't match end up with LEDs lit while
> the link is down, e.g. when a strap level is set by a resistor rather
> than by the LED on that pin. The generic DT "active-low" and
> "active-high" properties can't correct this, because the driver has
> no .led_polarity_set and of_phy_led() then fails the PHY probe.
> 
> [...]

Here is the summary with links:
  - [net-next] net: phy: mediatek: add LED polarity support for MT7988
    https://git.kernel.org/netdev/net-next/c/2948500d2b3f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



