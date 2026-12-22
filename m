Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5268B606A33B
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 10:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dPvTjwoC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUWbUuvH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3WmWGhw+lxchCreVWTUV3xxft25lWhwPgRmCjHb5akg=; b=dPvTjwoC/bpQ/eVeHDktCrcsTD
	xs0B3Ftv/4szw68dm3EhOsMNAZt+/dTHYnStAWALO52PuJmwocHXWDP8IGe5dNu+qa7RXN2uWQwrs
	LUnJy8S4LrssMCojcjlmBplExMOOR3+dicnZmI1BcZ/Y8oHLV1efk9uaq9PRt/jN3nUkiozO6NOhN
	660jVDuxuP3Jr1VhLypwCigfH+87l6+02n71vuAuSd9HxRR9TkMWCx0xu+HPUaUbctLv2abT7+G3V
	KzW92BxT4eaJaE3dkX63ewiI19UPxSHb5Hej+GWFuAFMEZjH8qZOjt52aKXbFv70Yfe1XMEXlsBp3
	Y2F1uSNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwfp-0000000AKbn-08Q5;
	Tue, 22 Dec 2026 10:00:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwfm-0000000AKbU-3mBc;
	Tue, 22 Dec 2026 10:00:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 395694135F;
	Tue, 22 Dec 2026 10:00:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0C91F000D9;
	Tue, 22 Dec 2026 10:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933646;
	bh=3WmWGhw+lxchCreVWTUV3xxft25lWhwPgRmCjHb5akg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZUWbUuvHnMxVfg6hjRtOUoxLjuHMX0s55zzutqVO7qcd4VXdkiSddisLzRC2Yd0Xq
	 ylEZeLthmm9PHcochoTsv/96YhZOkupzlg7lPMVjbnOf+z319zs0POt+Yo9ixVFdu8
	 U3TQXtmejxAIABxA1Rd4bdCQOGOR/WlkhdAQyQYw5xYd5FLnTICBRaWxAmZc1gUINS
	 eJG3C6Azq2Z7626uvGtOFogiv+J1b4/G2U5lpZjWCf59lsG7PjjT8h132P776c7SBy
	 sEQZF5si6r5hoKtAENPWdasrTI/MFLM78xGqZExE+R70d1sgYAYjUtl8jdlERu+FfI
	 zMoccCyzrKDPg==
Date: Tue, 22 Dec 2026 11:00:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: mfd: mediatek,mt8195-scpsys: Add
 mediatek,mt6797-scpsys
Message-ID: <20261222-spirited-flying-boa-56e8a0@quoll>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
 <20261213-mt6797-power-domains-v1-2-2bb5854f6ed2@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-mt6797-power-domains-v1-2-2bb5854f6ed2@protonmail.ch>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 03:26:10PM +0000, Ben Grisdale wrote:
> Move MT6797 SCPSYS to the new power domain controller binding, where
> it is a syscon with the power controller as a child node. Add its
> compatible there and drop it from the mediatek,mt2701-scpsys binding,
> so that it is only described by one schema.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  .../devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml |  1 +
>  .../bindings/power/mediatek,mt2701-scpsys.yaml          | 17 -----------------
>  2 files changed, 1 insertion(+), 17 deletions(-)
>

Feedback from Sashiko looks reasonable and I do not see it being
responded to. Dropping from DT Patchwork.

Best regards,
Krzysztof


