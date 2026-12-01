Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9F2606A327
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 14:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmSjrIFa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIkj6iRU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mv5PNgozSI90W92/AvjglSE/ep43bUNXy+lOUSAI7wI=; b=DmSjrIFaEE/E1uZjs19rczgKD0
	R+En1HzvRcLiveISRYr+H6r7bCh+826elviNUF1/HWDeqtsJGfLoTIwekYPcTdJHzBQTKY9ujdjrp
	xbfxgeeUE+1PQdsOf9R8R5hTCrUOUmrKXEPiq16VzP26TCPxsYn+fY4+2abpFILyMyKiVcDOvvVej
	eSm5QPdmnqAROcte+qlxCrkTzFNwd9ScfRK2+yet1swRzB4o46+TPcNlu33DiIdPUEg0AmSBoF/dT
	tpvR3ov08645hqtwZwZdaM20MjGnquzMSMiPMlH5KZff9wbOlghaUmaqYoSwhMjrzbJjwSiXFfo1X
	88AXFuDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOTK-00000008Lgp-3HOF;
	Tue, 01 Dec 2026 14:04:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOTJ-00000008LgH-074q;
	Tue, 01 Dec 2026 14:04:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6438740607;
	Tue,  1 Dec 2026 14:04:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496781F000C1;
	Tue,  1 Dec 2026 14:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133880;
	bh=Mv5PNgozSI90W92/AvjglSE/ep43bUNXy+lOUSAI7wI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WIkj6iRUVO/1yN5a4fQUc/xTDYji4U/Fp4g2TidjMjgS1pyE0CQUlHVv6APp+LkvX
	 G4JuL18xn5HOx+h0zoxMzZaNMBoY1vOV4QhDMsepq0P2Eak6t6G+N96M1flA+iT6jE
	 Z9zyFVMN20NW9IB8DdaVYk2Vk+DJbrCoxA6iqJ3wvhU0CF3yATTUxoxfIGQQdlUf+L
	 8Bd11XIBLlZYp2C/T2GDO6hSYdQXOFyMitqYGwGKSTb3liunvHK7HX/ERLrQgVEtDw
	 nZbghV/L52KKGVFCHFtcLbXslO/Z1+oJ6xy0zlBOm3cz7sjljyvE6G09n7ojA+8OTL
	 07XEPZ7B0UrUQ==
Date: Tue, 1 Dec 2026 15:04:36 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Stefan Roese <sr@denx.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, lei.dong@airoha.com, 
	Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH v3 3/3] i2c: mt7621: add support for Airoha AN7589
Message-ID: <aw7RHNwER6VvW7Is@zenone.zhora.eu>
References: <20261116175343.344425-1-john@phrozen.org>
 <20261116175343.344425-4-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116175343.344425-4-john@phrozen.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi John,

>  static void mtk_i2c_init(struct mtk_i2c *i2c)
>  {
> -	i2c->clk_div = clk_get_rate(i2c->clk) / i2c->bus_freq - 1;
> -	if (i2c->clk_div < 99)
> -		i2c->clk_div = 99;
> -	if (i2c->clk_div > SM0CTL0_CLK_DIV_MAX)
> -		i2c->clk_div = SM0CTL0_CLK_DIV_MAX;
> +	unsigned long rate = clk_get_rate(i2c->clk);

Please do not do important assignments during declaration. I
would defensively check for !rate, it's a possibility and we
should check for it.

> +	u32 bus_freq = i2c->bus_freq;
> +
> +	if (i2c->soc->ext_clk_div) {
> +		bus_freq = min(bus_freq, I2C_MAX_FAST_MODE_PLUS_FREQ);
> +		i2c->clk_div = min(rate / bus_freq - 1,
> +				   FIELD_MAX(SM0CTL2_CLK_DIV_EXT));

DIV_ROUND_UP_ULL()?

Andi

> +	} else {
> +		i2c->clk_div = clamp(rate / bus_freq - 1, 99,
> +				     SM0CTL0_CLK_DIV_MAX);
> +	}

