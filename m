Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7741660A2612
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 10:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ITAmsnBG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzxkYVL9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3di0qnMahxBeVpSDnmGSOW+MDLarjJKH4mdJcGQtkGk=; b=ITAmsnBGKLzglvfsZWdn+6TlBe
	zqBJrP96teXdduwJUw8E4UHOIwTPkVdS2WuZOorDsUTLwLSwMQlOuk05PB0I8QRjJBjuS0mTUqwT7
	XSn7y/kLzbRqd1D7/SB3s9k7Bwr2G7Y3GVZeTmsoLG9uZ6/vlvsjcU18Rfo73VDaYRudCQqfmJ/w3
	WVvv1IsyD1TZ9RpNvX6mHqbP9Xu0TAfJ8megRnVIoghfdICe4PC5b0+89pJrBekOwzK8BDp0kD0OH
	dysuRf0li7LZOQCAq+RKFrS6brn70Guyt2HXuJFkPZbSeF59MEL2ClP2MZA2NDyhBeaQaQsFylZ6s
	kCnsm0pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxXu-0000000AS8v-0r7Y;
	Tue, 22 Dec 2026 10:56:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxXs-0000000AS7f-2CPR;
	Tue, 22 Dec 2026 10:56:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25F5140A1A;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C88F1F000D9;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=3di0qnMahxBeVpSDnmGSOW+MDLarjJKH4mdJcGQtkGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EzxkYVL9VtCHYoOtMj9r0fLGa35yHWh6M2J2MOS2PqVHwjQP6I5LY1OVaW0a7S0t6
	 Z81wl/oN8sXmSw3MWpeTVHqPoB3eEfc1FGQ6hsLhnHdCY7RoC1SsoWvFeijWZmgqgj
	 15DUNrwmi8P7UPqBNqKTetPT6N/sSpRyGMDmJKNx+/SsWaA8AjzXovXvUftXFsdljz
	 ofLiEqX16TexVZHq9VCaBfsgO2YUkPluG3PbdRCpCAu/VZTUjflekbkFQYDfVgjsvj
	 VlASE6qk+6pH7MjiYaWmyD2mkKpNQhP//0+VEvFNV8205MoFkCppwvi8PIAzgwt/N6
	 GUeSjq+4cg8Eg==
Date: Tue, 22 Dec 2026 11:56:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Rob Herring <robh@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Lee Jones <lee@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
	Matthias Brugger <mbrugger@suse.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: mfd: mediatek,mt8195-scpsys: add mt6768
Message-ID: <20261222-cryptic-flashy-sawfly-edfda0@quoll>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>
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


On Wed, 16 Dec 2026 22:31:12 +0200, Roman Vivchar wrote:
> Add a compatible string for the mt6768 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





