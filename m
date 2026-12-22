Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2BF606A338
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 20:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sBpZh3ok;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ku360Qkj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7LpK0giJY76PPEr6A4s/Tec3Ua6PtNXfDvfZGhbIrlQ=; b=sBpZh3ok/0ckNf
	wVLYTcpV5T18HqHryeYTMqzxkhV8sjZq3QBhpa/QrcPWVeYo/VAgK6t+ih/GlHJ38gcIBfQ5dWtSE
	YT+RtkacIkNy4LpbEYutysPme+v5fImFcRuub6T/vA4xv+U3m3moUZ7dHDSmTeSbS3TQgbuNq+Ndp
	gVUaMgeojA7npMLE4FAhBiJfoxr7U+77WBCy6QZksk7sdmFt2kzHcKdPTbeZfwJI0kUTeDLqj7RzO
	OYaAdCQ1Ql5Y8k7AuHINE+rp4F9X185AKO1cX2P6jwBdmiY23McOKZ7eV0T6c0EF9zZJUkMFPJodJ
	m/aARbpS2urMpWE6Bs8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg61q-0000000BPrx-3u4a;
	Tue, 22 Dec 2026 20:00:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg61o-0000000BPqV-0eXv;
	Tue, 22 Dec 2026 20:00:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97BFB61F1D;
	Tue, 22 Dec 2026 20:00:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 398961F000DD;
	Tue, 22 Dec 2026 20:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969607;
	bh=7LpK0giJY76PPEr6A4s/Tec3Ua6PtNXfDvfZGhbIrlQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ku360QkjSi4O4nW/BjCc1rCHjK1ZaRiepMHyKYn6PKaMds/2ZKRBjShtWZEtjGJU8
	 IAwpGqbGE4ukH+IKnKR+mI828yD9wzfVMFmrvVV11F18GU19E3GqekZcNu7NNFnWvO
	 G0nBCuUsihi65sqXau2HlZUqH2Bt71xcV0Gt/H6S9CIGunL1/ALvp9ScMCvabwnlYZ
	 1fS8FBgWW2jFuiprdya9HUdGSyKqvPQ/qIOsdheZzY1ZkZZuo7tRw42VIFsHeUVu+g
	 ayGQDLKxrt+hic8WuuiwCgj5mh+6e2JNSQ6BXepCR8BrYkY/5JmhUH2qVYTphLH45s
	 zTJCLql8euEeA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 263C5380823D;
	Tue, 22 Dec 2026 20:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179796960576.1176163.3628500829197101805.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 20:00:05 +0000
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
In-Reply-To: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
To: Joseph Telaak <joseph@telaak.dev>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org, neil.armstrong@linaro.org, khilman@baylibre.com,
 rafal@milecki.pl, olteanv@gmail.com, claudiu.manoil@nxp.com,
 wei.fang@nxp.com, xiaoning.wang@nxp.com, s.hauer@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, heiko@sntech.de, dlan@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 parthiban.veerasooran@microchip.com, inochiama@gmail.com,
 jbrunet@baylibre.com, martin.blumenstingl@googlemail.com,
 bcm-kernel-feedback-list@broadcom.com, frank.li@nxp.com,
 shenwei.wang@nxp.com, kernel@pengutronix.de, festevam@gmail.com,
 troy.mitchell@linux.spacemit.com, mripard@kernel.org, f.fainelli@gmail.com,
 nicolas.ferre@microchip.com, claudiu.beznea@microchip.com,
 paul@crapouillou.net, gerhard@engleder-embedded.com,
 ratbert@faraday-tech.com, shawnguo@kernel.org, linux-imx@nxp.com,
 marcin.s.wojtas@gmail.com, lorenzo@kernel.org, nbd@nbd.name,
 o.rempel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org,
 david.wu@rock-chips.com, wangruikang@iscas.ac.cn,
 christophe.roullier@foss.st.com, wahrenst@gmx.net, alchark@flipper.net,
 michal.gorlas@9elements.com, marcello.bauer@9elements.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-amlogic@lists.infradead.org,
 imx@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-mediatek@lists.infradead.org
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

On Tue, 08 Dec 2026 22:47:17 -0500 you wrote:
> From: Joseph Telaak <joseph@telaak.dev>
> 
> ethernet-controller.yaml defines nvmem-cells and nvmem-cell-names for a
> single mac-address cell, and every Ethernet binding includes it. A
> device with a cell of its own, such as the factory calibration of the
> RGMII delay lines on the Siflower SF19A2890 GMAC, cannot add it: the
> common schema rejects any other name, and loosening it would let every
> binding that does not narrow the properties accept any cell.
> 
> [...]

Here is the summary with links:
  - [net-next] dt-bindings: net: Move nvmem-cells into the bindings that use them
    https://git.kernel.org/netdev/net/c/ac2d0345734b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



