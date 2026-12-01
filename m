Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E54606A329
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 06:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rSl+mzOg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkLPPUCa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2NiLNiDbb6GIT9FE/ASh9VIFDqRSAUDidd3oynvuPls=; b=rSl+mzOg+n2dr3RkXIjciC4CZR
	CQwNt4KABS5FPnsfa1MG9cATfcpiqLc2WQgKf26V7a39ylLXhwmDEJ7yeCYUewcQqXDnTgwaK8v+E
	oVw9PAGajgzup070Y8+i3+2q+AWoz0+9EOi5siJBJO3HJbA/s5TDJxPqJH5JUvZJ/Df0pel0QYKub
	pvhN5L5VRd1aJirPYfyb49XgUw7HMaEI2Ju/tTDEM0qj07e2py6pTjUFfORWv7s0E6yoPG0tsmvB4
	UF3yM5iw+zOJaOawQGld1ETbQesid9BguK3CxYWq+t0UjVFxFVD6kTAuT73Z1cGqM4xNIBjsQCvCp
	zVJCOg7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHmx-00000006qUC-0tXm;
	Tue, 01 Dec 2026 06:56:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHmv-00000006qTp-2a5I;
	Tue, 01 Dec 2026 06:56:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B825660126;
	Tue,  1 Dec 2026 06:56:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BDB71F00893;
	Tue,  1 Dec 2026 06:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796108188;
	bh=2NiLNiDbb6GIT9FE/ASh9VIFDqRSAUDidd3oynvuPls=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DkLPPUCay/fbp4+t0KTrF0NU5LHJmE7RPpBS1K+nAeA3Nl5WScmapmrNdt+RyMWsE
	 +1sWXyzSj6/Clu7dqAMuodxpUGiXwaFte64WjVCHVw39q6jlsNrx1oTMiPoP68xOO3
	 03fJtfeKS57DVMUnCAu6g7to8SExe7ssomsm8tiXQLuX0KpNP5hERzWuynQ9uCOzIa
	 ca2wHF183poBf3cYThsEqlHTS58GsBMzIXbpLFL6M3NlzbnvA1bTcn1j3gZk1wt83S
	 cx2py8RgrQVcWtFL7DmBArsdTAb7qNVhhbd0/ZxY7onCyAX7RTeRYhNGgu+aI+hDVS
	 fc64QzF22S9Ug==
Date: Tue, 1 Dec 2026 07:56:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	leilk.liu@mediatek.com, me@adomerle.pw, Roman Vivchar <rva333@protonmail.com>, 
	devicetree@vger.kernel.org, linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
Message-ID: <20261201-futuristic-complex-koel-37ee1e@quoll>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:05:42AM +0000, Ilia Snezhkov wrote:
> From: Arseniy Velikanov <me@adomerle.pw>
> 
> Add the SPI controller compatible for the MediaTek MT6789 SoC using
> mediatek,mt6893-spi as its fallback compatible, as MT6789 SPI is
> programming-model compatible with MT6893 and needs no driver change.
> 
> Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---
> Changes in v4:

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


