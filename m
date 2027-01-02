Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9593E606A68E
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WiR/y8cT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL2gCeGy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X0BWPst6UcP3nxbyM4lciNmR/fu//RwLcwQrWoGZjrA=; b=WiR/y8cTGgO0Gr3aELGAAt5HBh
	H/1Rv5S36mTxuXVydsod6Hv9rXXqwMYNQNdnECWfqe20mE5TCW5HWbxEJ+rBBxx7GjxZpncdrm7gm
	mxBT2DusQ76Cd3kVAXBOxU3AXNLxc+KA1R7dLJtqGRfR/w2RKu79wDBScUIfwoMXzUrVmRCF8OSSd
	I1tSeB2YzSP5H9DXiaNn8jUQeppf85Z7I6oEYidegsH083oT5gzevn2wHVcAZ96c9vdP1I8ODlLaw
	7Rqb1Uc61eyqa6vwsEL7I5XmMzfrPx38xiWVfzz0QVBgoW/kMhtYvH0p0x4UCcplhZ5Pwm+8fZy3L
	lmWAqS1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw1v-00000002LFg-1FrE;
	Sat, 02 Jan 2027 10:08:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw1u-00000002LEv-1kp9;
	Sat, 02 Jan 2027 10:08:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 84667601D5;
	Sat,  2 Jan 2027 10:08:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E6B41F000C4;
	Sat,  2 Jan 2027 10:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884485;
	bh=X0BWPst6UcP3nxbyM4lciNmR/fu//RwLcwQrWoGZjrA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZL2gCeGy8blly6mYG4RMJ9T4OMMe7cxKbZo+nR+VkC8sAVszQhTcl3cyWh+R1gkix
	 IV98Ef7LCfXbXAOkHA9w2ziF8gC+MINPlbtDh8iYpnA1uCk2mheBuTqyJ6ZivT/W1L
	 H8XKGfPxuyc1H3N6LDPFf087/Jc4AABDhPNFqt3q0DR8vyMVR49WJA8xnYvrBYNsux
	 S7630XyOxkBOp4SY/0D3SFA9ZCfn95c5XZudIcW/DYSDlllLfSwasUGMSKqOAYQj1C
	 ad0YfRWRXt4j/db3YgTg8oWcBlFzGL2f5qc/k/csbV+LdlM3czqo7v+IWmRHfORY+I
	 0ISvLCWngTgbg==
Date: Sat, 2 Jan 2027 11:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/6] dt-bindings: arm: mediatek: Add Volla Phone Plinius
Message-ID: <20270102-gentle-vivacious-bobcat-e4ef16@quoll>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
 <20261231-mt6878-initial-v1-1-6f23e4566dd1@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6878-initial-v1-1-6f23e4566dd1@erikinkinen.fi>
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

On Fri, Jan 01, 2027 at 01:55:44AM +0200, Erik Inkinen wrote:
> The Volla Phone Plinius and the Gigaset GS6 share the same ODM design.
> List both models before the MT6878 SoC compatible.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
> index 26f096587631..0c9735b092b7 100644
> --- a/Documentation/devicetree/bindings/arm/mediatek.yaml
> +++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
> @@ -72,6 +72,10 @@ properties:
>                - archermind,mt6797-x20-dev
>                - mediatek,mt6797-evb
>            - const: mediatek,mt6797
> +      - items:
> +          - const: volla,ansuz

Why is this sent separately from the other gigaset work from the same
time?

Best regards,
Krzysztof


