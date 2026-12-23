Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE885606A33B
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 08:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=idFboWFK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWQnfq0h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UD5pqsG4Tj3mQ+XhGes0MqXV7+bSdMoVq7x+vGVnfIY=; b=idFboWFK1XtJXozGubhtjjbXkC
	s/3gsiOSs8NIOJyOiaILeKGIrVYaw6U0K5gdG1l6PtgbZgl5H2ZJ5pcWaKNmG8wEBGbiojjblcTK9
	5fJIppEUQ6dEryHf8Vb3AuEDFYpQu83DUQw6P+69b8fRl4WABXO5XirXqAI3xqEuCsuTMBtnX+G9t
	JMmk7cTAjZ5cjf6fr++YgQoEXfEU2vYuVXZVWc/WoeOWfWgG+7+0I9Z1WVvDINVSfNjqJc3MYfrlW
	wzoglYlDqjKoMxWq4TOwr7Q2YvmOFQw9dEGYi//fjD8E+edutkkHRTm+gT3QfAvOQ2kEYc8m8Oeeb
	JhRvOFnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHpk-0000000CoP2-0mgw;
	Wed, 23 Dec 2026 08:36:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHpi-0000000CoOW-2tKv;
	Wed, 23 Dec 2026 08:36:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18B8B435F8;
	Wed, 23 Dec 2026 08:36:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6719D1F000D9;
	Wed, 23 Dec 2026 08:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014986;
	bh=UD5pqsG4Tj3mQ+XhGes0MqXV7+bSdMoVq7x+vGVnfIY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jWQnfq0h6+vEUgG59IJuOiBp+YdojxxP1QGAhSjm4qqkwzoe4x6diTqoeI368prCl
	 LvsXO72Z1kCxuzj5X5JKVVxKd3T0ikPUQXI1hI1PRzxAimDGxJJxpIVPumHGaT0UvE
	 pixwIfXnfslOAavTuDrsCsclgcmdw1HMZ8xh3VmIXwszqnPGrcWVOsErmtiFt9bGMv
	 1Kg/+4VEhuDWlu+wpIZZJd4wVsw9fyXrjtj56mgdvREy574wUZrfHT8/EnDrwxKj63
	 z+rCyhlEz6hpkBMCZGko6qZMMnvOwG6KDbJlzPxpGdN+4noevnVZSbzEnlAsBjKZCI
	 Gp069iowGcgEA==
Date: Wed, 23 Dec 2026 09:36:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Sam Shih <sam.shih@mediatek.com>
Subject: Re: [PATCH] dt-bindings: watchdog: add MT7629 TOPRGU resets
Message-ID: <20261223-tremendous-oyster-of-chivalry-e0c00d@quoll>
References: <6b1007058337bd9b7a8fb49567b6db6396472343.1798005764.git.ryder.lee@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <6b1007058337bd9b7a8fb49567b6db6396472343.1798005764.git.ryder.lee@mediatek.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:07:15PM -0800, Ryder Lee wrote:
> Add the software reset lines of the MT7629 TOPRGU (watchdog), including
> the connsys (WiFi) and connsys MCU resets.
> 
> Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
> ---
>  include/dt-bindings/reset/mt7629-resets.h | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/include/dt-bindings/reset/mt7629-resets.h b/include/dt-bindings/reset/mt7629-resets.h
> index 6bb85734f68d..828919eee298 100644
> --- a/include/dt-bindings/reset/mt7629-resets.h
> +++ b/include/dt-bindings/reset/mt7629-resets.h
> @@ -53,6 +53,15 @@
>  #define MT7629_PCIE0_USER_RST			30
>  #define MT7629_PCIE0_PIPE_RST			31
>  
> +/* TOPRGU resets */
> +#define MT7629_TOPRGU_INFRA_SW_RST		0
> +#define MT7629_TOPRGU_ETHDMA_SW_RST		1

There are no users of this.

> +#define MT7629_TOPRGU_DDRPHY_SW_RST		6
> +#define MT7629_TOPRGU_INFRA_AO_SW_RST		8
> +#define MT7629_TOPRGU_CONN_SW_RST		9
> +#define MT7629_TOPRGU_APMIXED_SW_RST		10

And you have holes.

I don't understand also why are you duplicating existing work. You must
be working on some old code. It's wasting our time.

Best regards,
Krzysztof


