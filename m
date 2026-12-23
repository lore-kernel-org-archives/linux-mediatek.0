Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9CE606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 08:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pNMwhbI8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke0LGURO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WcVMg09AiB0/kT9+GjmQu0buC/owc5Nh2MSnbGI7d8A=; b=pNMwhbI8h2lPkKDyJ9ecVCOuvM
	YHgsVwzq2FxBTgHSQ5Lqp5nK48v+3TDNH2a/R6m4X68JxwjjIu6NKCEiuH184g9OwUIjVdaXTlGZ2
	U5S0yx/PeBmA+mML6mfjcDktJeenFeqBNx3M+zGKiOwxcF36h5QOKLQzuCxjJnKHvlzY+ZqxNUKfw
	Xr0KIf7FwHTszcyl6Vw6YWoYtQSLsgmhLFEtOtzBELLWB5DoO83hTOjRz8ongQ/G1HN9y+EMNV15T
	j36QUhmoQj0gsk1ag+lb0GAFKRzMDHPJluSDC/kolqEb7ltSm4A8ELBfZ+Tdr893FXmY8WNJ72Qag
	LPgAyQYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHrY-0000000CovH-1RHi;
	Wed, 23 Dec 2026 08:38:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHrP-0000000CosK-3wvj;
	Wed, 23 Dec 2026 08:38:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0B45461D55;
	Wed, 23 Dec 2026 08:38:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125701F000D9;
	Wed, 23 Dec 2026 08:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015090;
	bh=WcVMg09AiB0/kT9+GjmQu0buC/owc5Nh2MSnbGI7d8A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ke0LGURO72qan9pS9UG1UVz5bFZ46wNLbc5GLfZrgEP2IdQYWM9htLRp4/QUH/Q0j
	 Fb7T+qDXS6mBTZESGPXWVWbUBc61ceBV8AJizeprLdkyEHiFkxOszg/cFYahU3935X
	 OOjle6lKBYJFLWiZbAloLcEsC1dMP1L3bTg04G6bL2QcLdLj9ooFOhtuFnU2XjOgR6
	 fgE3C2RmuUvyQk+9Lj9zh6AleuHUwtqbdSX1QT+QJHFN5tt1Y1pupaW+ElIcOsF8se
	 WBmxEP8I7Sr9YNm+XzySwoIZlxIdQy2RETHjdcWQ/xvrE6esqZ/qFHK7IImg5dx3tj
	 LRl+i6nbYRKsQ==
Date: Wed, 23 Dec 2026 09:38:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Bin Liu <bin.liu@mediatek.com>, 
	kyrie wu <kyrie.wu@mediatek.corp-partner.google.com>, Hans Verkuil <hverkuil@kernel.org>, 
	irui wang <irui.wang@mediatek.com>, Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v21 09/13] dt-bindings: mfd: syscon: Add MT8196 JPEG SMMU
 compatible
Message-ID: <20261223-calm-hereford-calf-e2a1c9@quoll>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
 <20261222074704.2813744-10-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222074704.2813744-10-kyrie.wu@mediatek.com>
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

On Tue, Dec 22, 2026 at 03:46:59PM +0800, Kyrie Wu wrote:
> Add the MT8196 JPEG SMMU configuration compatible to the common syscon
> binding. JPEG decoder and encoder cores use this shared register block
> to configure their SMMU stream IDs through its GUSER_ID fields.
> 
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> ---
>  Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
>  MAINTAINERS                                       | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
> index 80ff0e1ca..cd22af4d4 100644
> --- a/Documentation/devicetree/bindings/mfd/syscon.yaml
> +++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
> @@ -91,6 +91,7 @@ properties:
>                - mediatek,mt8135-pctl-a-syscfg
>                - mediatek,mt8135-pctl-b-syscfg
>                - mediatek,mt8173-pctl-a-syscfg
> +              - mediatek,mt8196-jpeg-smmu

smmu/iommu is not a syscon.

Best regards,
Krzysztof


