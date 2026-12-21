Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96E0606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 11:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FZScde5j;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Oubox8is
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/L+nIjg2pobH8Ps9cZLOu2wcsOxCB55Oq8HEiH4Kixw=; b=FZScde5jmMD4uf
	WRM5qrIp4kh1xkhPVWP3OGifUS+Kz1AmclofHIzWjKsc/dK2+69lCrWQRx4LBSn5flH6dj2uLnyF0
	uZBgnEXS6v438pLDPNdnrn72cUU7sViwC5KSRcDXR6JUabjDC1byg19P9eg0Fg0GRAZfoONCxFy4s
	o5LxFq0F6+pE/b6s6lxi2cFIXqyfen1hf0Waf4b1jhWoqZ7QuUMIQb+iXzB/WDpy9bryzzWUBHsAW
	8H4tLpZtOUPJj832pArwtzpzDSm7I78Nc5fOZMD0mRwsJDkwCTXHYw3pvLg+N2GIxARByoTOgQ67V
	aMUJZ/i0U71Ck2Pym/UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbPy-00000007od8-1f3g;
	Mon, 21 Dec 2026 11:19:02 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbPj-00000007oY4-3rfQ;
	Mon, 21 Dec 2026 11:18:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797851925;
	bh=5OUqATtSb5sGC4IOhc8ODpgQa2HfYWF/uVVJcH8qdmU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Oubox8isyHiox55aEphG53dC91zCuWeIPJJlkxmxm1NVwpNUcVlpRvotLf8lB7WMY
	 rz6wPltczI/TjAHU2/G4l4jKaAK/mnRoCJkRxWVN6TazeB0ejoiTP29Ht4kh6XT36g
	 2XoWadhQkBJG3WI+r+zjlIBc3MR6/p7fQDLCYYSugnJhHTUV/in3Temb6G/MJqIn+b
	 +pewp0CFfUbpiY/K6mdm/z0vYadryBiHiAwHOAvYRUnWmyMhvflEN1N+byKA9mVwgP
	 GUYLE0ejcfPQ1lsC1yMHyAw/gYRGKWr/kVzDxSTHz1J0BfexqN5fTDhUMxmbQ/9Kf7
	 3IT2+Mdm38dXw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1B53217E0E6F;
	Mon, 21 Dec 2026 12:18:45 +0100 (CET)
Message-ID: <5a862955-f9a3-494f-ae3d-dc9f8f9d41da@collabora.com>
Date: Mon, 21 Dec 2026 12:18:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] iio: adc: mt6577_auxadc: modernize driver, add efuse
 calibration and mt6768
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_031848_140121_E506A9D8 
X-CRM114-Status: GOOD (  13.10  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 16:04, Roman Vivchar via B4 Relay wrote:
> This patch series refactors mt6577 auxadc driver to use modern kernel
> APIs like devm_* and guard(). It also adds calibration for mt6765-compatible
> AuxADCs for better results. While thermal driver already has calibration,
> it applies only to SoC-wide thermal. MediaTek boards routinely have
> external board NTCs connected to this ADC. This change helps to provide
> better thermal reporting on such boards.
> 
> Tested on Xiaomi Redmi Note 9 and Realme C3.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

The entire series is

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Thanks!

> ---
> Ben Grisdale (2):
>        dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add support for calibration
>        iio: adc: mt6577_auxadc: Add efuse calibration support
> 
> Roman Vivchar (2):
>        dt-bindings: iio: adc: mediatek,mt2701-auxadc: add mt6768
>        iio: adc: mt6577_auxadc: convert driver to modern APIs
> 
>   .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml   |  22 ++++-
>   drivers/iio/adc/mt6577_auxadc.c                    | 110 +++++++++++++++------
>   2 files changed, 103 insertions(+), 29 deletions(-)
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261217-6768-adc-fe52a201a959
> 
> Best regards,
> --
> Roman Vivchar <rva333@protonmail.com>


