Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6625D606A692
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZOAirXuP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=am9iLLHK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=acxNCqdpEgZFu1jp2T3LyH4ewEXdPUc9ewANeSZTlK4=; b=ZOAirXuPl9g+zoIgPErO3+kso9
	gbKkIl6VRES1uGMSdQwj8mR/pWZ+RhqimZ7NxQ556a73cGNBbl5haIuyBkPyhfq/MI5zZP3MiJcJv
	nSoImbRqFg5kNfmTrWyaYtNMOVTn/fwtblONUrZ5Br3HcbnwvnUsYvowawMc9+SY58c6IKQP0Wnyv
	bpSJJ7qU/c7zCVw6cxVP/JOLzgzICVzI35UZR5Ly8ytTSN0CJ2aPBX/RMUsMPZhHnQsyyDx6IsVB+
	5FGS94tdVWZZIRSZWMx0RjZiiF0DHC0mu36fWBxrz6fJOJ34KKadsG3/ZyJjKLdN1cjb5tExsS42s
	sNRxnJ6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvvP-00000002KMC-0EmI;
	Sat, 02 Jan 2027 10:01:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvvN-00000002KKs-1FEF;
	Sat, 02 Jan 2027 10:01:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1478A43D9C;
	Sat,  2 Jan 2027 10:01:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEEDE1F000D1;
	Sat,  2 Jan 2027 10:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884081;
	bh=acxNCqdpEgZFu1jp2T3LyH4ewEXdPUc9ewANeSZTlK4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=am9iLLHKU7hWTH52KWap0GYSnhf/nFtiEfZxrjkNFcSek7m9pOESJ8CobOYCipABn
	 Fodf1jFjxb/RNNonodIJEJunugCJmLTowwtELIuQtGYZysmEt9COGKZOTgb0S0xADf
	 wGqdHmFrpe1HYXbt05mXDHpdu/cQ7198jZlyKL4DyPGNUrAdfZVrO5yoWk+sJy876J
	 fqYJyBKpAjSTu2mXRb7a5RB5Qw/yEg6J69WiZLYJAPK/G4KTdtcu6mevUgySUouxXM
	 q0RZfHbCRUcGWQ2RHY4YcCDxsH3plH2DUFYdalOqanaGn6+BX7TfoZCfnk78s0C4s/
	 VSmILKKXqTYGQ==
Date: Sat, 2 Jan 2027 11:01:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>
Subject: Re: [PATCH 06/10] dt-bindings: timer: mediatek: Add MT6763 system
 timer
Message-ID: <20270102-expensive-able-scallop-bf4bca@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>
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


On Fri, 01 Jan 2027 01:45:58 +0200, Erik Inkinen wrote:
> The 13 MHz system timer on MT6763 uses the same register layout as
> MT6765. Document the SoC-specific compatible with the MT6765 fallback.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
> 
> The MediaTek timer binding uses both -timer (MT8183) and -systimer
> (MT8365) for system timers. I used the more common -timer suffix for
> the MT6763 system timer at 0x10017000.
> 
> MT6763 also has a general-purpose timer at 0x10008000. On MT6795,
> -timer identifies the general-purpose timer and -systimer identifies
> the system timer. Would you prefer that convention here?
> 
>  Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





