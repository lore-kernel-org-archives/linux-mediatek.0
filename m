Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BE9606A688
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 08:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fqpf85Es;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uy7DfjuJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xq8q+qWmLl4zbZxRzPFKen9spnoVI3nY1EJYdUpyg7E=; b=fqpf85EsmpyqL0zGibhQlWUfkE
	ANeISceFpmjN1Ewevmfuh0BN+SXNxB3lIPJ8eO7M7f+FiSY78KkTvvQoaew+Au5fi4oUQCgTXifix
	JUp7Az2w+hUrSPfe5zxFiyAuJ8C3wa/KmRXTA0R22x8Xc/UuTFZZd6wZEYKMzvpXsDCjh/jffrNwK
	zANx79er9Cs9mn3ghJO1JINKFAD09u2PqVMiQjp/8CFz3sP1xJQ2piCVdiP1EFzJ5pCdQCNPWa4lZ
	saOro1CaL22FOA1AZrhJ5e5ivrL5HJysOnh9d0LnDulTsTlq/QK3eacfeOXzQ+7ziMqxAi07yNSYr
	0Tqcz9Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjB7y-000000071zD-1Bph;
	Thu, 31 Dec 2026 08:03:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjB7w-000000071yk-2Zni;
	Thu, 31 Dec 2026 08:03:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8C879600B4;
	Thu, 31 Dec 2026 08:03:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FFE51F000DD;
	Thu, 31 Dec 2026 08:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798704191;
	bh=Xq8q+qWmLl4zbZxRzPFKen9spnoVI3nY1EJYdUpyg7E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uy7DfjuJLJSTAF9JrRvwJZbKPk5A3w891e/3q345E4Ez2w/PEaanamorVDoNr+Itp
	 fVlRHZ0/AsQUHNfJ5mjluQH/gqxll13GF8ceRh0V4sxzhRjznyRWPu7QmY2zb6Sa0C
	 bkxC2IhJcZ1xV6IgKjESUDFfrbUDmrqqEmZO7b3uETvoqzVizDkweK4cTG6BrJCYng
	 gep3ETsc5X/DMphifWvABHCMJh9gI2OvnW++dxyrpcQ8N+Wv6COkixNIUWUJcG1YtJ
	 d8CxT/L9+6Lc2+uoKxruiMhpKLWUhc9vZ6SoBEFrtDvF5KOHxP4mesJzytMivE5l+/
	 MGKvK7snRu+AA==
Date: Thu, 31 Dec 2026 09:03:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Gary Bisson <bisson.gary@gmail.com>
Cc: Trevor Wu <trevor.wu@mediatek.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>, 
	linux-mediatek@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Alexandre Mergnat <amergnat@baylibre.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/3] ASoC: dt-bindings: mediatek,mt8188-mt6359: add
 WM8962 sound card
Message-ID: <20261231-luminous-prawn-of-influence-9ec5a0@quoll>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
 <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230-mtkaudio-v2-1-ebe7539ac293@gmail.com>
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


On Wed, 30 Dec 2026 09:44:04 +0100, Gary Bisson wrote:
> Add the "mediatek,mt8188-wm8962" compatible for MT8188 family boards
> which use a Wolfson WM8962 codec over I2S, such as the Tungsten510 and
> Tungsten700 SMARC modules.
> 
> A separate compatible is needed as the machine driver has to expose a
> different set of card controls for this codec.
> 
> Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
> ---
>  Documentation/devicetree/bindings/sound/mediatek,mt8188-mt6359.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





