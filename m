Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F28B606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pknxDSM0;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aLivRbA8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QJlrKk2VlTw8Ua+HTK8+hbaW35AzF0MRs9QfCEJSIHU=; b=pknxDSM0kAv6Xn
	/7fOrs5TNYJKUqhdUEh5T3PpFuAZ5/ijE5pQIsfyMPF9C26JPMgW02UD4CnHPqYs8mtg/ZoXbDY4Q
	CrgbFmJ3VsDVswez6Tk2ketsz1t3MfjdULpziIY4XW8FaAZ6gJPh/Ark/cIhoPV1aMsNL654ToLmL
	PP3Z0xnzR9yVjEoyAZcpHAT+hoPIMzMiveH5mVPVcvwGKUmHB6Ako7dT2gTaLaIQ1JiLbgR2jn9Uh
	rvU7/pVe0EQDUuPYqcgj9XvFD0CfnYLa+a7KNeFoan5Frnbw09TZkdmv3dhSM0Yc8jijGiGjOViJ2
	WKmeg5ujwtKyZTzLbC6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcGo-00000007y4v-1WGx;
	Mon, 21 Dec 2026 12:13:38 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcFD-00000007xT5-3K0I;
	Mon, 21 Dec 2026 12:12:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855118;
	bh=d56POGOIf2eMr3qrGRXmLYbGvD7Py2P7fQvrTI6kRVU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aLivRbA87f7ahJl0X59ZtHVPr2d0M7JiQX6Fb+HFJHRQN1FUStp/J4N+tUjlM2ot5
	 ADMGTduPQt6kW57UhtC7po93FpZLPDDuQEt5XwAYGlk7DzwR7tqOMqz9MPZmQ0RvMk
	 D3t4QCUmivpyoyoK7Td2nn4gcxDN0f9Pmteau0zapX/Uo5AYumX5PC1iWLtFsT2TbI
	 fIae0vEXIFp7BuRh0e6GVcagEqaE9/jkC1KJftBDO6KG+d/7j/NMZqTCywfbX/PXvi
	 LoL+viF0BA/vqjS/ILzALf8gx3Dr+3UaPG6B1hMnZ2AkYNMRXcPVONrmSgJ5uhBWnw
	 FmF/svDZFNujA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 44E7E17E1277;
	Mon, 21 Dec 2026 13:11:57 +0100 (CET)
Message-ID: <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com>
Date: Mon, 21 Dec 2026 13:11:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/8] arm64: mediatek: initial support for mt6768
To: rva333@protonmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_041200_133294_03D0BA23 
X-CRM114-Status: GOOD (  14.31  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> This series adds basic support for the MediaTek mt6768 SoC and Xiaomi
> Redmi Note 9 smartphone (codenamed "merlin").
> 
> The mt6768 is a 64-bit SoC featuring six Cortex-A55 and two Cortex-A75
> cores, typically paired with LPDDR4X memory and found in low to mid range
> phones.
> 
> This series requires custom TF-A and U-Boot forks, because the device
> shipped with broken PSCI implementation and bootloader that pollutes dtb.
> TF-A: https://github.com/mt6768-mainline/arm-trusted-firmware
> U-Boot: https://github.com/mt6768-mainline/u-boot

Define broken?

Is it as broken as literally all MediaTek SoCs from that era?

There must be a way to get this booted with the stock bootloader... perhaps
remove the PSCI support from the DT for now, so that you can upstream it at
least with basic serial?

Also, how much does the bootloader pollute the devicetree?

Cheers,
Angelo

> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
> Roman Vivchar (8):
>        dt-bindings: arm: mediatek: add mt6768
>        dt-bindings: serial: mediatek,uart: add mt6768
>        dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
>        dt-bindings: timer: mediatek,timer: add mt6768
>        dt-bindings: interrupt-controller: mediatek,mt6577-sysirq: add mt6768
>        watchdog: mediatek: add mt6768
>        arm64: dts: mediatek: add initial mt6768 support
>        arm64: dts: mediatek: mt6768: add Xiaomi Redmi Note 9 support
> 
>   .../devicetree/bindings/arm/mediatek.yaml          |   4 +
>   .../mediatek,mt6577-sysirq.yaml                    |   1 +
>   .../devicetree/bindings/serial/mediatek,uart.yaml  |   1 +
>   .../devicetree/bindings/timer/mediatek,timer.yaml  |   1 +
>   .../bindings/watchdog/mediatek,mtk-wdt.yaml        |   1 +
>   arch/arm64/boot/dts/mediatek/Makefile              |   1 +
>   .../boot/dts/mediatek/mt6768-xiaomi-merlin.dts     |  42 +++
>   arch/arm64/boot/dts/mediatek/mt6768.dtsi           | 418 +++++++++++++++++++++
>   drivers/watchdog/mtk_wdt.c                         |  22 ++
>   include/dt-bindings/reset/mediatek,mt6768-wdt.h    |  19 +
>   10 files changed, 510 insertions(+)
> ---
> base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
> change-id: 20261126-6768-init-452b4db23703
> 
> Best regards,
> --
> Roman Vivchar <rva333@protonmail.com>


