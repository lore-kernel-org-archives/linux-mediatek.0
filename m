Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8778606A335
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 15:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4G2BeIzT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/4kjAA2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LwCKu9CjKoO0+arvAuRhk6Ueds2rosRoBNRnprfKyUg=; b=4G2BeIzTagzEdx
	bjStb55la5fek112m/uCAoKhV+eiZJ1sNSjDhZBqM7x0jl/j109cQ/6iC3sYMyPROmjRIb1GuIO7E
	CjpjlRwfToNznGr4s0q5nDgGezW2JPJoBo0EEZEAWkyrnYJkRlR1llcLaKUaHQH6GsnOIm1/sedJO
	AduYdIsdxvQw7oU3wTEBWE2Ke0RJZjJnAlfHO7iLq2uK+VutHlbRgCgAQKh6k7opfWU92sJXikkrT
	kn7VhF00NwVS4G9Z3vZCNDX/Vw91HmM07pHwq5YZdYanMPZ1VoPWcxFoymkkrBWsOepXQc1ZiXgP+
	vgD5FRUaNv/CAJ85x1NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIZp-00000006QQS-1kMS;
	Sun, 20 Dec 2026 15:11:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIZo-00000006QPr-1QnM;
	Sun, 20 Dec 2026 15:11:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BE4D60CBF;
	Sun, 20 Dec 2026 15:11:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7AB1F000D9;
	Sun, 20 Dec 2026 15:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779515;
	bh=LwCKu9CjKoO0+arvAuRhk6Ueds2rosRoBNRnprfKyUg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=G/4kjAA2p+o3Opa+soTor3IJ6q1a1fVngUXxFcayJ4F8a9ykz7V2ujPHtRfupPAM0
	 lClz8iMqcn3xss7n251pW70T1IF/Kb9BJg7M7lPncdDrs/O8/XyFLd4azYwvV823FD
	 PEUbDeticIThuH9TntK1Q+aR2r+7FbyZJqFAjVsG4lTeuIieCM0MAmHDgcn1FIq1fU
	 LXT9KfarlswYyMphivpDI7BtCGygVfYcSA8+2okc+78zE4IlNmY/exbbfV8pQ4Qtwu
	 +hLWtFoeOqyGPD791RYpgvx+0K0jb5vXGyUaI47Xn8rJy67B1apUj444UApCtWqIG+
	 A5w1qMRacaqvg==
Date: Sun, 20 Dec 2026 15:11:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, Zhiyong Tao
 <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 1/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add
 support for calibration
Message-ID: <20261220151144.64c99dd0@jic23-hlaptop>
In-Reply-To: <20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
	<20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 17:04:57 +0200
Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
> 
> Document nvmem-cells property that provides calibration data on SoCs
> compatible with the mt6765 auxadc.

If you end up doing a v2 for other reasons, mention the move of
additionalProperties to expected location just before examples.

> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> [rva333: drop nvmem-cell-names, add nvmem-cells bounds, reword commit]
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml       | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
> index 750e1e837fb8..7ca7a8cdce51 100644
> --- a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
> @@ -60,7 +60,10 @@ properties:
>    "#io-channel-cells":
>      const: 1
>  
> -additionalProperties: false
> +  nvmem-cells:
> +    maxItems: 1
> +    description:
> +      Phandle to the NVMEM cell containing the AUXADC calibration data.
>  
>  required:
>    - compatible
> @@ -69,6 +72,19 @@ required:
>    - clock-names
>    - "#io-channel-cells"
>  
> +allOf:
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              const: mediatek,mt6765-auxadc
> +    then:
> +      properties:
> +        nvmem-cells: false
> +
> +additionalProperties: false
> +
>  examples:
>    - |
>      #include <dt-bindings/clock/mt8183-clk.h>
> 


