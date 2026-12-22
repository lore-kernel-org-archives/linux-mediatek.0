Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8816E606A333
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 10:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aoKHm7Ps;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHK6LxEX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WDImnI8wevtj1jPqDI/ckgR1RGuN8e86nFFEmqw+rZI=; b=aoKHm7Ps2dAySaWbw+vmVBFq7e
	OBMC5sU7Mj2QV7UD1/yRdZnz9CINk1ZL/2NU58QAq1atv794XLSc2+5glpmPzZFNgJf+naiBveh6y
	LhkE2T4pXLEV3M4DsODjDoH/ojXQSacecQPW3JW6UvKuqlo67GdUDFXmEzfCV9Wckm1l6uRApfJPL
	pYllZQFtPjanNFXKxs/bPUYVtoiamg65Q/m1GFx8I9/GJ6f/IwlHGStiVcu6pYj0AfRjzqHaeY1Qe
	xpoR4ejOYmfGjR66ZV8fZTXX1uVG2CF1oZ+ZkzGIlCrumHpnHPqHFqBaB5fLNtQRPO25+3jFrzxbt
	d9PhT3QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxY5-0000000ASDg-1AYN;
	Tue, 22 Dec 2026 10:56:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxXs-0000000AS7q-3Fmg;
	Tue, 22 Dec 2026 10:56:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 634F7451B5;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE72D1F000DD;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=WDImnI8wevtj1jPqDI/ckgR1RGuN8e86nFFEmqw+rZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RHK6LxEXiLnCA0FlampuMrUL3RmLGFLWPQsSzrs1vnuG+0LOKUE1cVAUtl4oUxVVG
	 VJXU2nE3aWLs1GIYtzK/X9lCLckxj9DoOo7C0iP6ddINPOwGOAif1vZoSd26g1dVej
	 NIjszoAfdsic9xMNMDsraLtSb/T8j0VIrmeQdMbDa9CDvZcn+83udvM9j3s/IoqTNJ
	 fZv/xVo6+TKm7WFKQuHEcKEp2vTO4J8l3t3clGEwik/cxYAgsV71+Lfu6scbs3e9cd
	 yDf7RuQaNhLPTeJGtEUfnP2v/TZ43P3ZBz/gVODbzk46jB0K+L6ZbDdnirpGZTI5IT
	 fpPdNC2KieZVA==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Thomas Gleixner <tglx@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>
Subject: Re: [PATCH 1/6] dt-bindings: arm: mediatek: add Motorola Moto Pad
 2026 (sycamore)
Message-ID: <20261222-unnatural-exceptional-mustang-cc098b@quoll>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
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


On Fri, 18 Dec 2026 00:02:07 -0500, Haipeng Lin wrote:
> Add devicetree binding for the Motorola Moto Pad 2026 (XT2575),
> a MediaTek MT6835 tablet manufactured by Lenovo under the codename
> "sycamore".
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





