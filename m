Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7DD606A32F
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 09:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2tLyIOrf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9YeTGnB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E0YUc/0YI5vmGz5Bhj3R0wk9V7ndcAaAG8bGq4N+M4M=; b=2tLyIOrf5be7OpI9sHQ3AVx+ya
	gR81L+NNHzmqJCsh4pBW0e2yIfGeBc/4xD+eyJe76bVBnCx/o6qkHchKyrRli8DQW7OnfppPAI+gD
	TFe6b0tm1Oe4bBd1ZWghRCDNWTtLPMecgywBo579sRAG3noLditsowRL1D6MeIimIarNlABlGMrKJ
	7Y+l5zydDvgSjqrEIDprtD0/03noRO8B2dTb7GyYwiWpRlKlVzZ145FBnTEVpMIx8/Ui0sQr2eYk5
	KJBWeoaxPlif6za3HhT5Ij0h3uJOaMhPrd4EcRpSQVBD2tceTHnYJNHXcw5xkgs0nww56t5MlVq8C
	MEc/mMBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaTA-0000000EMRh-2ONL;
	Thu, 10 Dec 2026 09:29:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaT9-0000000EMQy-1jcD;
	Thu, 10 Dec 2026 09:29:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4055060E44;
	Thu, 10 Dec 2026 09:29:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142E31F00936;
	Thu, 10 Dec 2026 09:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894982;
	bh=E0YUc/0YI5vmGz5Bhj3R0wk9V7ndcAaAG8bGq4N+M4M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q9YeTGnBnWIK/4Kr1K5J6DrCllO6sQjy+m12MdbBZdnT4MFfQ3cPWo3L0n4On8KKf
	 5+FkloonJfMwdHaGZec44i87Hnwau5LjA8ZoYC8ZaUk8afMVe2nUz95c2CjYXfdk/v
	 6TujNrlQX4gJdcAJz28EMLMdwXcYeBCFETBgGpj2vhkwYsSZi1T1IkgIIvfrak5F8A
	 bzomdG1LzvmtgCPQhaCsFqSLfqmQHz30uKUj08A0iG42kMMBFQZAmzGmPn9m8xKYkS
	 +mwsxwk4AkgE1qnyT439/oXZLz2aWeFsi+BrViBS9iKUdLnq5ltITP4vprr04TL0eO
	 8Vvc0J9dnBy6g==
Date: Thu, 10 Dec 2026 10:29:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] dt-bindings: thermal: mediatek,thermal: Add MT6797
Message-ID: <20261210-snobbish-whale-of-fragrance-4f1b3d@quoll>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
 <20261203-mt6797-thermal-support-v1-3-19595fe11814@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203-mt6797-thermal-support-v1-3-19595fe11814@protonmail.ch>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:03:26PM +0000, Ben Grisdale wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the mt6797 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


