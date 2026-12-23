Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CE7606A338
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 08:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZMrDKooC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqzKxcpZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H3Vduk4NuTr4wVo8MRAV9fp9UiLFT3qvHsrdixmbXNE=; b=ZMrDKooC5EPrZjqUfFEwbxRRMo
	x3c4k0IoTPJ9HFVXiXros8eTrYptd/rbMZkd9vBAQUzxj9NO5fyke2wj+tA+HjSmwK3yitnHO1xCg
	zj449vCyhN7WZT1PIttpGMfhaAcL06psJmq2foHTEgKUpQbT342/+KOoZy6R8LIBZ8/tzHj4Spm/x
	eFHcblgesS6pTEqlMxNeUlb1IyBVd+ttwv/kcrSoguXyJZ9GOz5/ZdXCPpfpGRH3xOktioLJNTrkv
	p9cxldNFFOSbuXWAotgC+VUvnKYVGzE4Q38v+zKXClAbCk75ohpDEmFHVu1yIkZ2Q9I/pEeFw6zOr
	XfLmdyXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHtH-0000000Cp82-35Ks;
	Wed, 23 Dec 2026 08:40:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHtF-0000000Cp7J-2yen;
	Wed, 23 Dec 2026 08:40:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 16FCE61DC4;
	Wed, 23 Dec 2026 08:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231A71F000DA;
	Wed, 23 Dec 2026 08:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015204;
	bh=H3Vduk4NuTr4wVo8MRAV9fp9UiLFT3qvHsrdixmbXNE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RqzKxcpZdL024en012nKuhbijr0D0P9PFVkflrq3//DtmW1gn4ovaHuL95+s74oAJ
	 AUiRlNb4ecdioe1/jDefjN/12RUJay9mvTOTWzOq6tTkzuQYLLDYrI1cjIBmDfH/Nc
	 G6XYDYuolmnDXZxbO7oO4CB7bLk5QtkTkjWj6JwNIYgh+SPmvCEq5EiGfENbl1M4yY
	 h77G+TbPTExb/WnT//QxqvfedJyLThhmuGACPQocL+7h1wx8M2L97tQQXnWpv88irx
	 CeTcuItLjR36HeFgYVHNAre0qpdafJCGI+AA04TrgZiuyfCMOKqv9LB9mgD7F87s+M
	 EuJTOJ0Mo80/Q==
Date: Wed, 23 Dec 2026 09:40:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Tiffany Lin <tiffany.lin@mediatek.com>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Hans Verkuil <hverkuil@xs4all.nl>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, Nathan Hebert <nhebert@chromium.org>, 
	Arnd Bergmann <arnd@arndb.de>, Irui Wang <irui.wang@mediatek.com>, 
	George Sun <george.sun@mediatek.com>, linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Neil Armstrong <neil.armstrong@linaro.org>, 
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>, Yilong Zhou <yilong.zhou@mediatek.com>
Subject: Re: [PATCH v14 01/10] dt-bindings: media: mediatek: decoder: Add
 MT8189 mediatek,vcodec-decoder
Message-ID: <20261223-cocky-indefinable-pronghorn-a2463b@quoll>
References: <20261220091337.2622229-1-kyrie.wu@mediatek.com>
 <20261220091337.2622229-2-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220091337.2622229-2-kyrie.wu@mediatek.com>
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

On Sun, Dec 20, 2026 at 05:13:28PM +0800, Kyrie Wu wrote:
> Add compatible for video decoder on MT8189 platform. Compared with
> former ICs, the MT8189 decoder use iommu to instead of smmu, and
> use scp architecture, the frequency is only 406MHZ, and cannot reach
> more than 700MHZ. It uses two clocks named soc-vdec and vdec. At the
> same time, the decoder supports the vp9 decoding protocol for the first
> time in single IC.
> 
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
> ---
>  .../bindings/media/mediatek,vcodec-subdev-decoder.yaml   | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml b/Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml
> index 90722552d..2fdffce82 100644
> --- a/Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml
> +++ b/Documentation/devicetree/bindings/media/mediatek,vcodec-subdev-decoder.yaml
> @@ -76,6 +76,7 @@ properties:
>        - mediatek,mt8192-vcodec-dec
>        - mediatek,mt8186-vcodec-dec
>        - mediatek,mt8188-vcodec-dec
> +      - mediatek,mt8189-vcodec-dec
>        - mediatek,mt8195-vcodec-dec
>        - mediatek,mt8196-vcodec-dec
>  
> @@ -138,7 +139,7 @@ patternProperties:
>            Refer to bindings/iommu/mediatek,iommu.yaml.
>  
>        clocks:
> -        minItems: 4
> +        minItems: 2
>          maxItems: 5
>  
>        clock-names:
> @@ -163,6 +164,11 @@ patternProperties:
>                - const: lat
>                - const: top
>  
> +          - description: MT8189 clocks
> +            items:
> +              - const: soc-vdec
> +              - const: vdec

This should be finally fixed and properly constrained per device in
allOf:if:then.

Best regards,
Krzysztof


