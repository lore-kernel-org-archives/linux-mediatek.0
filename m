Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDC6606A33C
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OohHU8G/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8W20tRn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ofsMr33oJ/4QxHd7bByYV0XAG6SbbjPFX/lNXEX/c5Q=; b=OohHU8G/jMkgsPm0j9HBOUf0Jl
	xMm0G1ceKdwzgstp7ZyDgNLjaZqpF7Oo3ZDZMSoJqHEi/LEQ5yc6WSAdgJIKnJmoEfEt2Nb7Dp2WZ
	VBaBdDKSSCA3MxEm0bNVxOHhuFdQ/iBVOcWCL50X12jJddRzJu9HuaK15zPVLtPsYe1n+SMG6D2m3
	juh0JeosjEI6VfYbOGPYKT3e3fqi40MZXtf9aY0wK6+ULXDylXcMqsMg0z47DEloaQr4QEukB8e1Z
	EUYpYkfwEV9BKGbnQwmVKLaoOU6dexcZlombfIoQyrThZYGpcQ0ee/a0fUO/3DKjxOPAgGzqzjo2I
	PamFGtfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTGu-00000001ari-0OiJ;
	Fri, 18 Dec 2026 08:25:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTGs-00000001aqq-18EH;
	Fri, 18 Dec 2026 08:24:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7BA5C61241;
	Fri, 18 Dec 2026 08:24:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087241F000D9;
	Fri, 18 Dec 2026 08:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582297;
	bh=ofsMr33oJ/4QxHd7bByYV0XAG6SbbjPFX/lNXEX/c5Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n8W20tRnWO9274gDTkzkPtUp8Tfw6BzcTvndUYtyx0cUfKfSXvi5dg1dZM6iGls2l
	 umPi9usB1BpGcLENqPkWd3jGgDDI52eM5S0VmZNKFHwfuocGe++bMgzydgPRUgecaX
	 ksKh2QzjgYbiqmqkhyLcwv7fe37RnPiRLgbOGVdobsPTQCH7BlFn3IpT/dHf9+TIhu
	 yGaxuLrQ6pJ/9dd2JNo6JXzjW4+YFjIl1EFwXnqOdW6fCUcgorw5DMjANbIz9+Pwjp
	 h5tXHh1+mtC8Y3N5AhzMHy89kuanocVJss0X9KcWPl/TIu9Toq7IjQyw11uQ+ExSyV
	 BoHi+cPgzQG5Q==
Date: Fri, 18 Dec 2026 09:24:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 04/12] dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
Message-ID: <20261218-taupe-chimera-of-recreation-d858ae@quoll>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 10:20:55PM +0530, Venkat Yadlapati wrote:
> The MediaTek MT6375 is an I2C power management IC for single cell
> battery devices, with a battery charger, a fuel gauge, a USB Type-C port
> controller and an ADC, found e.g. on the OnePlus Pad (MT6983).
> 
> Add its binding, with the ADC described inline as it has no properties
> of its own, and the header with the ADC channel numbers.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../devicetree/bindings/mfd/mediatek,mt6375.yaml   | 148 +++++++++++++++++++++
>  include/dt-bindings/iio/adc/mediatek,mt6375-adc.h  |  25 ++++
>  2 files changed, 173 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
> new file mode 100644
> index 000000000000..fe35df90ac02
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
> @@ -0,0 +1,148 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mfd/mediatek,mt6375.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: MediaTek MT6375 SubPMIC
> +
> +maintainers:
> +  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> +
> +description:
> +  The MT6375 is an I2C power management IC for single cell battery devices,
> +  with a switching battery charger and its USB OTG boost, a coulomb counter
> +  fuel gauge, a USB Type-C and Power Delivery port controller with BC1.2
> +  charger detection, and an ADC monitoring the system.
> +
> +properties:
> +  compatible:
> +    const: mediatek,mt6375
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  "#interrupt-cells":
> +    const: 1

Why do you need to represent internal device routing - like ADC channels
and interrupts in DT? We don't do this for I2C devices.


> +
> +  wakeup-source: true
> +
> +  adc:
> +    type: object
> +    additionalProperties: false
> +    description:
> +      ADC monitoring the battery, charger input, system and USB Type-C
> +      voltages and currents, and the battery and die temperatures. The
> +      channel numbers are in dt-bindings/iio/adc/mediatek,mt6375-adc.h.
> +
> +    properties:
> +      compatible:
> +        const: mediatek,mt6375-adc
> +
> +      "#io-channel-cells":
> +        const: 1

No resources here, so this should be folded into the parent node.

> +
> +    required:
> +      - compatible
> +      - "#io-channel-cells"
> +
> +  charger:
> +    type: object
> +    $ref: /schemas/power/supply/mediatek,mt6375-charger.yaml#
> +
> +  gauge:

fuel-gauge

> +    type: object
> +    $ref: /schemas/power/supply/mediatek,mt6375-gauge.yaml#
> +
> +  tcpc:
> +    type: object
> +    $ref: /schemas/usb/mediatek,mt6375-tcpc.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-controller
> +  - "#interrupt-cells"

Best regards,
Krzysztof


