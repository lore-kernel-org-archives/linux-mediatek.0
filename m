Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E94F606A325
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 09:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vOQBNiMG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3T+pm0U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LrYnkFkKhmyJQ+asJG2el+BwgquRze5wGPo4pOIG8wE=; b=vOQBNiMGaiuZ1z
	Puxue2+YH7mgiFDcpkhdJu9y676hS9QSXmbfhspQaPVuXEPn1sFFeCY8lZmL/9WGP1ZUEGR2PLLCr
	pi6MLrZ1JoP5BrpIJJOf6+54u/WRYKItdA7iVOzQu7Z/k7NvVJZHUZAcNW0y6F6UDNCJ2Z0kyIzqy
	2e6/0871oDGqB/HHCcI2HzJAU37ZXGbJqarNHSNIz8fkRBIl9jjq/yKqTWlYXuOOL21DtjkOigX11
	2TSmznBdRXw4m6WJi6Pq45DMIXKP/I2c+74SVRXqo8PLtS9QAvPt2j6m994ePcTDXQnCza694c+ek
	isnmqAeJuI9814CgY2EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJsG-000000079ab-3uV1;
	Tue, 01 Dec 2026 09:10:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJsF-000000079Zc-1XJu;
	Tue, 01 Dec 2026 09:10:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5474560E78;
	Tue,  1 Dec 2026 09:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033DC1F00893;
	Tue,  1 Dec 2026 09:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116206;
	bh=LrYnkFkKhmyJQ+asJG2el+BwgquRze5wGPo4pOIG8wE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=b3T+pm0U85rg6zbCB7IfnQwib77dbDDSsmd2LzUcuHNmZrodsQzsVVKkU/nrvcBod
	 ZXx8oZvJwmwSH51nzFgcUMURdp0R3prqAibY2IAQZEUskYQlJVeSEPTbQystQUHd6z
	 QvYBt19BTrqNbsNVNyI8MFjFqmO/RYzw5wu9gg1LnivpAINLZO5OxVDTkbflELPDer
	 VjUW5vCs0BLg42JW4BRx36ZXVQYQ9Tk4G/sYROtPOPHl971X00h/ceOoaFB6+R6+DI
	 sBwtDVVawkIv6f9sx40tFoemlrPoFdYjIjB6qnolLLj1eJDcu0iYrdV13i+0BAxsRc
	 kR2SjER5sRWXw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB97338068C0;
	Tue,  1 Dec 2026 09:10:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: dsa: nxp,sja1105: Properly
 apply ports up to 11th port
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179611620475.128433.13077092628742204551.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 09:10:04 +0000
References: <20261122160907.200727-3-krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261122160907.200727-3-krzysztof.kozlowski@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: hauke@hauke-m.de, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, woojung.huh@microchip.com,
 UNGLinuxDriver@microchip.com, jensemil.schulzostergaard@microchip.com,
 ansuelsmth@gmail.com, arinc.unal@arinc9.com, Landen.Chao@mediatek.com,
 dqfext@gmail.com, sean.wang@mediatek.com, daniel@makrotopia.org,
 marex@denx.de, john@phrozen.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 22 Nov 2026 17:09:08 +0100 you wrote:
> nxp,sja1110 devices have up to 11 ports in DTS (highest port@a), so the
> pattern was missing applying schema to the last one.  Fix this by
> dropping the unit address from the pattern completely and adding proper
> constrain on the 'reg' property, so child nodes beyond port@a will be
> properly flagged as incorrect.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] dt-bindings: net: dsa: nxp,sja1105: Properly apply ports up to 11th port
    https://git.kernel.org/netdev/net-next/c/82ad65aa0a66
  - [net-next,2/2] dt-bindings: net: dsa: Flag unexpected ethernet ports
    https://git.kernel.org/netdev/net-next/c/2164c096a98e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



