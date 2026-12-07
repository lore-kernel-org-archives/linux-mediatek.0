Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8284F606A686
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 17:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=miZ8+OhC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBZz84kp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xNzrrYEFS/3Ao1GQpF4EZIq1LaytqHEammu2DXnnfMs=; b=miZ8+OhCTfHSXxg3P385+5718J
	2HPOstqoB1oxUfyHTRAHwfDksHwLmD5h/RwZO8l6c1KaauyYm681SfczRJzj4fxgb2Cczb2Qgwd7n
	2Tr3JZrstpBTCU9ptQD0cVljmcreEDR+bH6dXrM4kV4tE/LCr2sMnOs4n3kesiUSBIFIwFuQhrJIn
	z+aouIIODwVVJ8M302qW5+SpIa5uFQLTwX0CnJ0WCwfQZz3vtO9iLvqjt2zP2mtQpnds9sNddbJwy
	DxcOzETQw++d6C9XvEeHxTcFvboOL8DDfa4zN7cEYgz4QRPtURN/FLVv8vIUNM0r/7o+UjG1w+t0Z
	thx/UfPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaci9-00000006j8x-16Uf;
	Mon, 07 Dec 2026 17:41:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaci6-00000006j6p-1Wm7;
	Mon, 07 Dec 2026 17:41:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18BBA43D89;
	Mon,  7 Dec 2026 17:41:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35D91F00936;
	Mon,  7 Dec 2026 17:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665270;
	bh=xNzrrYEFS/3Ao1GQpF4EZIq1LaytqHEammu2DXnnfMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TBZz84kphYkOHBdbabZM12ws0PdddUV8dTJhYF61kPA3iPQbR+AyN7Ai8e30Gi+BH
	 Pr9AeedGeXy/QpGC1CIKG7pezcyKIkZT7dz0YPhWgyELowp6B0H8fzJNPohwrm2I3x
	 275bBGiMzL4swSED0QDMjdyvmYwBKUGGjr0ikmS4QfO9/LXHg65sFtck6B3YTVj+cd
	 aYTaXtGNFXA7D9NsXBPsiLeAqVGgEcEXYZ27R/Ig9/B+tmR+foYG/qVHrkMpRxVSLn
	 wXLyRHR6ovAVG8aXyCAA1WpvnyZLrU7cDqn7OALfB7ocZONGrr5hT2jwxmY+dEoOYe
	 S1J5NLEt768rw==
Date: Mon, 7 Dec 2026 11:41:07 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-serial@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-watchdog@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-kernel@lists.infradead.org,
	Thomas Gleixner <tglx@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 3/8] dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
Message-ID: <179666526762.1403197.16372919451205989306.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 14:39:56 +0200, Roman Vivchar wrote:
> Add a compatible string for the MT6768 watchdog and a binding header
> with its reset IDs.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../bindings/watchdog/mediatek,mtk-wdt.yaml           |  1 +
>  include/dt-bindings/reset/mediatek,mt6768-wdt.h       | 19 +++++++++++++++++++
>  2 files changed, 20 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


