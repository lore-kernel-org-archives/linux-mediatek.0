Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D322C606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 19:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tGY+bqgg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjPm0HgL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zTpPTpT1O6OXLcH+PosczbKWNPKwX13VabWNRXILFjo=; b=tGY+bqggS63FPMrw1UtOzH8p7q
	zgatJolAMMhAF6kvb/WTUalIdzqColkfcUUSgER4136JpyD6Oho/ELU/km0kxTJ9CL/uK5nka1wsd
	gLM/NbGnqaB3UhIv+6y+Sk8lx4Vuw9p1w92iBgf818eaEIuGSZ7dYx7gfwtKaFylTMQCoI1VAwum2
	L03m/QqJ0ic6u7HK//l4EvofzUfl/4OC6eV1o5LeXDjAMlZku1uuuS3VYd4WKhrvs3MN+IXMnLjzv
	1sgYJTixOX7T5RkZdvViFjd2mxXKzWzC0xRUAHI5H6u6okmqqxpYvUv4ySazIV1xvZp53Sp9JBuRi
	kW2YbfYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0RW-0000000A3le-2Nga;
	Tue, 08 Dec 2026 19:01:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0RS-0000000A3k7-40XM;
	Tue, 08 Dec 2026 19:01:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D2866150D;
	Tue,  8 Dec 2026 19:01:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25DD1F00A04;
	Tue,  8 Dec 2026 19:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756494;
	bh=zTpPTpT1O6OXLcH+PosczbKWNPKwX13VabWNRXILFjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hjPm0HgLNiWXSaQmMgL5kE/hiwASKTTvCtENRA0Tew66uKA69cmCsSk1oCkAB9FrC
	 WwGVtgT6HqHJ/HIiB2JaZx8zjm26P28fPhY9k/YvtEGVF9tbTG5OHrRXkifW2KBcYW
	 4fifoimgb6UJO0G8ATsVsb4ygHXpz6OjEOKhUpCrrjypyffSJVc4G7XgBmGbmldMgW
	 San24BdRI+QFYANnPFfSc7OF9scif/nNzLWF0afr7SxP0K7dsV9htv76K8z0CSAlJH
	 aUX0LlTYNUmKLtZK432IuR/Ij02OIHZ4wNgn8ueVRdO+4VoNTrRXLmcxC0a/CvRD1K
	 QxTeZg+8TjSvg==
Date: Tue, 8 Dec 2026 13:01:31 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	Andy Teng <andy.teng@mediatek.com>,
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	Sean Wang <sean.wang@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 3/4] dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Add
 EINT registers
Message-ID: <179675649156.1885547.818985435378787519.robh@kernel.org>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
 <20261202-mt6797-pinctrl-improvements-v1-3-86e87235fcb8@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-3-86e87235fcb8@protonmail.ch>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 16:47:01 +0000, Ben Grisdale wrote:
> The MT6797 pin controller has an external interrupt controller (EINT),
> like the other SoCs covered by this binding. Allow its register range to
> be described as an optional sixth reg entry.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  .../devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml          | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


