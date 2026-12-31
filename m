Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BD7606A683
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 10:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ksj4FVej;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aG07srGs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/B6v1BmGJUQgIzIDR+YaJiLAM9iJJ5aDLXG/iSjKDrU=; b=ksj4FVejiBcYgZzBqWoTEJskEv
	uu8WtAKj+DxYD3VZEtHcDg09cq29cZB9jTH4ktZ+GNhcOz1lCFLbJS3wjZIPbOOF2CR6VgnEBK8hN
	PC+hlECuLVVlQMQaUoHKS7Vs91QpfspiX9vp1aWC5LBRqnedGMoxiKVriHugNgGGUnajv7uxP9K4k
	mzTy4GGDkuHMMFG3r7K3GV6rrYOT5y5elyol0r6/xaRNLQcdlKUlPAD8r5HZmCl4Y4llyL3KQ35Ww
	EmOx3rrWJeFxHoQ9qYiS3pHKMXlZm2QR+35Db2ego+ZdtF+8fErKfuT58/YGRNUc9j0DB0PPFn/Ce
	QDXZ9ALw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDJT-00000007CeP-1OMH;
	Thu, 31 Dec 2026 10:23:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjDJS-00000007Ce2-12gs;
	Thu, 31 Dec 2026 10:23:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A0F260DFF;
	Thu, 31 Dec 2026 10:23:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CC71F000DA;
	Thu, 31 Dec 2026 10:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798712593;
	bh=/B6v1BmGJUQgIzIDR+YaJiLAM9iJJ5aDLXG/iSjKDrU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aG07srGswGi5h3EvFllyul8owLTH8ZFOODb98O4OtYzHPMpcxGgDV0g26Mxdc1wSo
	 y2TEaM1sG0WvSPPOx+SlCLUS5u83np0VgiYzwaOPj2xy+nufXtUEYg/tcJKlJdrbqY
	 2P615/gjoAANvCdIvyNCBQwC1nYKYbH2CVKn5TtDruYPaXa+PWRkewtU4Dw2161vIn
	 M8RH2E45fstXr4ITaHDmJ3VaaKrjTvO745Rt03QurV6f9KpgqdULkj4+e2vqF+S6qp
	 7IEuR9ruP7YTfbFHDi0Svve2CerpsIY2zQmftB5kIsgWX8GhodCosrshHRnwikimx1
	 fZWv+cvLgz+pA==
Date: Thu, 31 Dec 2026 11:23:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, ChiYuan Huang <cy_huang@richtek.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, ChiaEn Wu <chiaen_wu@richtek.com>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/2] mfd: mt6370: Register the indicator only when
 described
Message-ID: <20261231-fanatic-chowchow-of-perfection-de5ded@quoll>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
 <ac4f5ac471bff33a6f91b9b4ac86dd1ff454a8a9.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ac4f5ac471bff33a6f91b9b4ac86dd1ff454a8a9.1798619643.git.erik.inkinen@erikinkinen.fi>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 10:44:39AM +0200, Erik Inkinen wrote:
> The MFD core still creates a platform device when it cannot find a
> matching child node. On the Volla Phone and Volla Phone X, which have
> no indicator LEDs, this causes the MT6370 RGB driver to probe with
> zero LED outputs and fail with -EINVAL at boot.
> 
> Register the indicator separately when an available child matches
> "mediatek,mt6370-indicator". Keep the independent flashlight in the
> common cell array so the camera flash remains available on both phones.
> 
> Fixes: b2adf788e603 ("mfd: mt6370: Add MediaTek MT6370 support")
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  drivers/mfd/mt6370.c | 25 +++++++++++++++++++------
>  1 file changed, 19 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/mfd/mt6370.c b/drivers/mfd/mt6370.c
> index a7e5808b98ab..1f14d29d6323 100644
> --- a/drivers/mfd/mt6370.c
> +++ b/drivers/mfd/mt6370.c
> @@ -12,6 +12,7 @@
>  #include <linux/kernel.h>
>  #include <linux/mfd/core.h>
>  #include <linux/module.h>
> +#include <linux/of.h>
>  #include <linux/regmap.h>
>  
>  #include "mt6370.h"
> @@ -137,13 +138,14 @@ static const struct mfd_cell mt6370_devices[] = {
>  		    NULL, NULL, 0, 0, "mediatek,mt6370-charger"),
>  	MFD_CELL_OF("mt6370-flashlight",
>  		    NULL, NULL, 0, 0, "mediatek,mt6370-flashlight"),
> -	MFD_CELL_OF("mt6370-indicator",
> -		    NULL, NULL, 0, 0, "mediatek,mt6370-indicator"),

This looks wrong, you should create all platform devices for entire
device. If your LED driver fails for some reason, that needs fixing, not
MFD.

Best regards,
Krzysztof


