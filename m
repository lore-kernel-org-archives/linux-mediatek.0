Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECFD606A332
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 06:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=azZkQ1E9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcXxBAP5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TvNLA+QRSfPzNsgrny5PgercFwUDLTdHIkmo/vjSRRA=; b=azZkQ1E9FbwhXqS8y62jC3D++L
	zANwSo/c7TONKZp2ibidzMDycVaQ/tzYX6jrb0QHYl3CkWS6hXjAkL8D3B4XK7A5OkMwO3YU/I4i5
	sVP4fOOVWCDt+miljTEb2f1m6Z6Z7Mu0mN7aPBM5QvBC3WeGpa51h4rlvf9Tz3eMxgy7nH7IuuOqH
	CDJlvDwoMDdO2svBxXHTOVpNnH5qaVqcq0RRMpBqjiepbBzXBINyw67OmycnplCMuzblvx0kWStOl
	sn0IgsZnHiHUbYF/yVeGaObCoX6vtBxHaYGf2s7dQtIUf/d+TZjf8s0ig7GGCN5VQg5/ZEoboeStj
	s3lscJ2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRsf-00000001Oe9-1iNA;
	Fri, 18 Dec 2026 06:55:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRrg-00000001OSN-00Zq;
	Fri, 18 Dec 2026 06:54:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 03D3D43008;
	Fri, 18 Dec 2026 06:54:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD191F000D9;
	Fri, 18 Dec 2026 06:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576890;
	bh=TvNLA+QRSfPzNsgrny5PgercFwUDLTdHIkmo/vjSRRA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lcXxBAP51PiyDbm84cb1zzelDTgQl0sEkuLNSC0ELmN/9n8H7kc7V7NbM12B5h3v/
	 jDum0dr3M8wQbiNmFS6VzpO+RlDCWqV2uWXrD6SFG4ZoDazv6bDUjUFeFMgDzAcSrN
	 aDLGrEH1vNvTMz3OR9hoQ8u8rtFGh2paJAbI/zkGgwAbdlOv6+8WUhu2q8OiCAFtsM
	 HJ63aaRLohnGp7nvIpBBBpvYaEEdvamvMvtsKY9tfFXPmBDkdjmOr6dDif9U8jaux5
	 uA3HaD3XB+gGbAn0NmHsg2z0Vj7zkCAna2xiMeN2c0Gjn/onFnhl3xNZ+rmN0jicnx
	 tCaPsVIjm3CrA==
Date: Fri, 18 Dec 2026 07:54:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-mediatek@lists.infradead.org, 
	Chen-Yu Tsai <wenst@chromium.org>, linux-kernel@vger.kernel.org, 
	Philipp Zabel <p.zabel@pengutronix.de>, Mark Brown <broonie@kernel.org>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Stephan Gerhold <stephan@gerhold.net>, Rob Herring <robh@kernel.org>, 
	bui duc phuc <phucduc.bui@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, devicetree@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, David Heidelberg <david@ixit.cz>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Takashi Iwai <tiwai@suse.com>, 
	linux-arm-kernel@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Shane Chien <shane.chien@mediatek.com>, 
	phone-devel@vger.kernel.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 06/16] ASoC: dt-bindings: Add MediaTek MT6338
Message-ID: <20261218-boisterous-wondrous-kraken-3a5c1c@quoll>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-6-d756b6ec56c3@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-aries-audio-v3-6-d756b6ec56c3@yahoo.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 17 Dec 2026 02:30:15 +0530, Venkat Yadlapati wrote:
> Add the MT6338 audio codec found on MT6983 (Dimensity 9000) boards. It
> is controlled over I2C, and returns its analog microphone inputs to the
> AFE of the SoC over MTKAIF.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../devicetree/bindings/sound/mediatek,mt6338.yaml | 61 ++++++++++++++++++++++
>  1 file changed, 61 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





