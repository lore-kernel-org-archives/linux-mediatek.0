Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A95606A32D
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 13:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XmykqbBV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGmemYoE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UEyKPEgDjlOvMAYq6RiZnsFFHMTLAODcUe8UO9EihJU=; b=XmykqbBVVPaojG
	kiWRoAZvK5X5ngvXc0hZVuqa2lh78tE39x932KqJwS+vnacxRH5mcB68aCtNzoy5DanWDjkO3NgbG
	s3Lgj/HDq2t/PeQXTAAfriY831qjT1Aqs3e/P/tN9bKnoosQMZyN+5Ten3YNNeEExR3Is+Bcj8WNx
	A+OeJkI1lKnP0ka40VpjqhcQixgAvsBgqj4QoIq67wgzQ/U2iUqaA6WwycIEZTSYPdc8axpTiSSyq
	JRf5uLkbpWsVxL9HVG2mXNB8+PJhesuNWrGr9Qmk1MFH+zIqynPzgrg1Mvse6ThKHSsIl0xl5Ixbg
	FUkYQ1YuJo8vF/DIC0CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk2E-0000000BYK4-3M3k;
	Wed, 02 Dec 2026 13:06:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk2D-0000000BYJj-3wco;
	Wed, 02 Dec 2026 13:06:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 16B256189C;
	Wed,  2 Dec 2026 13:06:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957E51F000C1;
	Wed,  2 Dec 2026 13:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216768;
	bh=UEyKPEgDjlOvMAYq6RiZnsFFHMTLAODcUe8UO9EihJU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TGmemYoEzYeAEB3rO2SQ9uGLqdfDVPnQbhRgQ6MXm9mMcpeQ6T0FxaPAH8aUS4cxZ
	 3tBSSKeTsI5WDpa+Xcf+pkk5auXNy84wN/kClLXu+CfDt+05bS8WTdxRMRiV7TGzCT
	 AmroLVwc/7Dnhydd3Ntdz7mekSNfHE4jRGAiz6ZCp5Zpzv5h2zc1H58jmQwdQY0oIG
	 Ln5S9dG2DOfVC9ufJd1NiAOKoQE5xL95QqmtkrqZhL5pxOa42Vae7kO1ZneorTV/fP
	 ah/NBCeuvHq4kcGy9xBclhWJQ0uzARhA0YAlLhhv3YgicE3FpkoJb0kiug2LEYs5ZC
	 wtpuOrWX6Qneg==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yong Wu <yong.wu@mediatek.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Congcong Yao <congcong.yao@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Friday Yang <friday.yang@mediatek.com>
In-Reply-To: <20261120-8188-smi-clamp-reset-v13-0-9a9516e81c1d@mediatek.com>
References: <20261120-8188-smi-clamp-reset-v13-0-9a9516e81c1d@mediatek.com>
Subject: Re: [PATCH v13 0/2] Add SMI reset and clamp for MediaTek MT8188
 SoC
Message-Id: <179621676170.50395.646601626137246003.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:06:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 20 Nov 2026 11:24:54 +0800, Congcong Yao wrote:
> Add SMI reset and clamp for MediaTek MT8188 SoC
> 
> Based on: linux-next (adcad7f4e633, 2026-11-19)
> 
> On the MediaTek MT8188 SoC platform, we encountered power-off failures
> and SMI bus hang issues during camera stress tests. The issue arises
> because bus glitches are sometimes produced when MTCMOS powers on or
> off. While this is fairly normal, the software must handle these
> glitches to avoid mistaking them for transaction signals. What's
> more, this issue emerged only after the initial upstreaming of SMI
> driver.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: memory: mediatek: Add SMI reset and clamp for MT8188
      https://git.kernel.org/krzk/linux-mem-ctrl/c/a9d30b4148a912d1591eeb961fccca8e4a8ea357
[2/2] memory: mtk-smi: mt8188: Add SMI reset and clamp
      https://git.kernel.org/krzk/linux-mem-ctrl/c/09a983166b91ae39abc733703b0bcd68802bf1b7

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>


