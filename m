Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60370606A321
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 06:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XOlT8keZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+OzUhRy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PuQtufhGUjLsqe98fl4ewGmTjZnlrfc4IQuk25Dq93I=; b=XOlT8keZjlVKrZ
	IXtrH43r6ldiUuQkMj24eY4ovz5wW9tl74qXy4nY4gtF8a2vjJrMtYNiYFuAYHAYh+xd1BwM88LWu
	+6PZXOcs8lYv8ZWBfs7+8XE8Wwx0pCulUR8rnSN2Yh5xZVFMzNGq3QQVIjOFioEnjk4pyO2oG0+yy
	p1hUUY1s9+GMhmS4gNFOP4W5UNfKuxW2IzK9A3aVxlxkBo2GpmQB+OI8CDFT77DRnqkLA0EjyavAV
	lkb5N8hHvCQ5vOVFYOU5bPfnV0JeFVYe2k4co5+3oT+p8XWtYM3s7u51Mun7fcxg5lOtJMZp+KDkJ
	FORGFHcdimnxRmlHTjvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5CX-0000000FsLy-0Phb;
	Thu, 17 Dec 2026 06:42:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5CV-0000000FsLd-2BAm;
	Thu, 17 Dec 2026 06:42:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1CBF435B8;
	Thu, 17 Dec 2026 06:42:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40EF1F00936;
	Thu, 17 Dec 2026 06:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489770;
	bh=PuQtufhGUjLsqe98fl4ewGmTjZnlrfc4IQuk25Dq93I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=d+OzUhRyRkEr+HQhtq4xCUNhX6JIzOvevwweuBF2J6YUCcbrpsb6Wq1P+6UMe7VS7
	 Ed2AsYmfeNgofCIVAQYZYTdEgjLouXlKKRX02lo0lcexbSSlAP2WTyZxyzPIN53l2c
	 epAc/r5l0CZcC0U1PKTHhGJoXj+5AyLypbPkEyevxe6DX0dwMMRhIrYxnQt2M/5Q0y
	 OHWH8xwJQJJJjNZWx9TxNqjOhZnrPQdVyLW7WISgAm8uX+XI1nCWSoUAYNlhDgVeIJ
	 t5R9QpiAZdvqolS7WDcfgkAVToX2xtbxVR5/ZkbjaX0Gd0g/+lUd1vpRkeYYw6amOS
	 MovyPia+KEAlw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/4] dt-bindings: clock: mediatek: Add MT6983 clock
 controllers
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Eugen Hristev <ehristev@kernel.org>, 
 Chun-Jie Chen <chun-jie.chen@mediatek.com>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 phone-devel@vger.kernel.org, Roman Vivchar <rva333@protonmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261217-aries-clk-v2-1-812507bed2a1@yahoo.com>
References: <20261217-aries-clk-v2-0-812507bed2a1@yahoo.com>
 <20261217-aries-clk-v2-1-812507bed2a1@yahoo.com>
Date: Thu, 17 Dec 2026 07:42:47 +0100
Message-Id: <179748976721.16237.14142335855575691752.b4-reply@b4>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 01:05 +0530, Venkat Yadlapati wrote:
> Document the clock controllers of the MediaTek MT6983 (Dimensity 9000):
> 
>  - apmixedsys, topckgen, vlpckgen, infracfg_ao and pericfg_ao provide
>    the PLLs, the muxes and the infrastructure and peripheral gates, like
>    on MT8186;
>  - the three imp_iic_wrap blocks gate the I2C controllers, and the two
>    ufscfg blocks hold the UFS host controller gates and resets. The
>    gates are not described by the MediaTek kernel, so only the resets
>    get indices for now;
>  - audsys gates the audio front end;
>  - camsys, the two vdecsys and the two vencsys blocks gate the camera,
>    video decoder and video encoder subsystems. They are only accessible
>    while their power domain is on, so they get their own binding, which
>    requires one.
> 
> Add one clock index header per block, a reset index header for
> infracfg_ao and one for the ufscfg blocks. The display subsystems
> (dispsys0 and dispsys1), whose clocks are registered by the mmsys driver
> like on the other MediaTek SoCs, get a clock index header too; their
> mmsys compatibles come with the display series.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

<form letter>
This is an automated instruction, just in case, because many review
tags are being ignored. If you know the process, just skip it entirely
(please do not feel offended by me posting it here - no bad intentions
intended, no patronizing, I just want to avoid wasted efforts). If you
do not know the process, here is a short explanation:

Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here ('b4 trailers -u ...').
However, there's no need to repost patches *only* to add the tags. The
upstream maintainer will do that for tags received on the version they
apply.

https://elixir.bootlin.com/linux/v6.15/source/Documentation/process/submitting-patches.rst#L591
</form letter>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

