Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7A6606A338
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 17:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VLOM1yXM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdPJl9aM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t0mB+xZn1QovRJITDInLvsy42QVtQvw7BiS/flU+OnU=; b=VLOM1yXMiBg3lrEIVxbAHLeJ/R
	ZPHOQiWYnsioP5xkoteCTKoZXyhOYjqNPQIwq1RtA/t/PulgW7c9zfFokf3rQaVRKIdEs6xvb6DWY
	ukhQOa8LCWCTS6+dW4smi+oweMSO7vmrmTMgM6n9PzAVYNCAtC2cFlFKRHoZ1p5f0esC5D1xVLWJq
	NPVkT2C22lAeW4GweVwFq2oGgDwvcu3kikTZE2mH8dZmb9BahUXQQgt5qMyBsBYroGzc5+ntUSFS+
	4GtRXnN6Exl9cou2QGYz2j14kABUrnbCbfQlgZNXyXJDJ8w66JaP9FmhyNm0UJjd0SgHMc4MteJAk
	XbF17i5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xachd-00000006iwQ-3WW0;
	Mon, 07 Dec 2026 17:40:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xachb-00000006ivK-2qQ7;
	Mon, 07 Dec 2026 17:40:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ED5B9618E8;
	Mon,  7 Dec 2026 17:40:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778411F00A04;
	Mon,  7 Dec 2026 17:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665238;
	bh=t0mB+xZn1QovRJITDInLvsy42QVtQvw7BiS/flU+OnU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LdPJl9aMszij52di4qVeWpUy9Z9WyX4wdnTqvFYQTdFtajAnrX/2ze93UX7fVZfMp
	 V0fiAcYqyQSVvu561wJ9QkcQ6yBPyz8ZH9nUXGnxlbNPtdtOQagLIrjQikNJu8Jyzq
	 3p9nmF6Ar1kT0IYhJ/JY+KsQ5uH3cXcG6c5asQgS3e8yw0ECxs9TmnPFt/Ke0+Q/rd
	 h7CT3E54heiS95B5bu0O0G1aYJEjRwBmnFXFDFnuT6+zsFqNAMH9hnrTolTMhrwgpQ
	 aDBV6YrExDYmFrikBqQdZyH8572zpt5OS3fgqGLLgxFrums1vKFcZU9BSXzhfg5ZrE
	 gPpH8i0Dnn/Lg==
Date: Mon, 7 Dec 2026 11:40:36 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: linux-kernel@vger.kernel.org,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org,
	Radu Rendec <radu@rendec.net>, Jiri Slaby <jirislaby@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, linux-serial@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/8] dt-bindings: arm: mediatek: add mt6768
Message-ID: <179666523641.1402227.3317132354234137048.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-1-abc364a2447e@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-6768-init-v1-1-abc364a2447e@protonmail.com>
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


On Thu, 26 Nov 2026 14:39:54 +0200, Roman Vivchar wrote:
> Add Xiaomi Redmi Note 9 smartphone based on the MediaTek mt6768 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


