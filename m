Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894B7606A69E
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 14:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=108G+s7z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzrrhV2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:Message-Id:
	References:In-Reply-To:To:Cc:From:MIME-Version:Content-Transfer-Encoding:
	Content-Type:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pjO4BUuD/6JhMBM9EHDjJ5/m9o6X5zAn6kNpnNLnQk4=; b=108G+s7zZif+Pu7qAuEZU/M9Lw
	tMOhxV/mC6QC6ufwnDOphzmvmrmvXj69RkmaNAzfgt5me2B1BGg8Roh7hTUiWPnJBo+aLF5xxbrqI
	IO1CWEyVJtfEGKJq4xNa/jaFP3Kt691VGYoSOFllcsEarQl4rqOkVeslSvNje1EBZwT9PRqjZCoFd
	4Sf5xrWmk94lZ4kvDjbqkH/CcJlVKATg64sspqnKfy+6x2x2zJytWwle5tcbcj1W5CrRXnIE5i/7+
	dYrzwD7UJe1X94JyXjdgB/4e8okkWxUQWdJYqLSsnJd1l1z6+9rfQIcYoPWGKLwSwweTLhgjoIt7j
	2VSDVaMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6nv-00000007mts-1Aso;
	Mon, 14 Dec 2026 14:13:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6nt-00000007mtL-3HDW;
	Mon, 14 Dec 2026 14:13:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 881A7421F8;
	Mon, 14 Dec 2026 14:13:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE7E1F01564;
	Mon, 14 Dec 2026 14:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257605;
	bh=pjO4BUuD/6JhMBM9EHDjJ5/m9o6X5zAn6kNpnNLnQk4=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=VzrrhV2C30q5tuSLF9sz/U7TqN2LLDJhMQu9t66BLMxbbZIHKq8Z2ErYi7tbF30+t
	 wbr2dsrzydpn2RTbsjQgoJi+84ILyEA33MRFGQFR6XBiR+0aJJvpwfeoHgPWUrUPJz
	 PZ4FXmLWIl34h5gYXJZJXS/ZJWetcgSFkNe9ScDJoYN36QIJ/h4XFmBR7wivxCpa47
	 aTPXpzJ1rkt7vTlG6r7IBJrTep6ErayDd4pCTmLsMy/joNLfza+cBNnGGRUG31PGe+
	 8TuZZCS9LXF4ZcssBfpUbymDoDHAcZ6D5gxH3y9E+9BHlZv2i9NTXORdnP8MY3Fj73
	 Y3MxBD7a6V78g==
Date: Mon, 14 Dec 2026 08:13:23 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: linux-pm@vger.kernel.org, =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 phone-devel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Sebastian Reichel <sre@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 linux-iio@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>, 
 linux-usb@vger.kernel.org, Lee Jones <lee@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, linux-kernel@vger.kernel.org, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>
Message-Id: <179725750951.3772266.17820698587945122517.robh@kernel.org>
Subject: Re: [PATCH v2 04/12] dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 22:20:55 +0530, Venkat Yadlapati wrote:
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

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/sound/ti,tas2557.example.dtb: audio-codec@4c (ti,tas2557): reset-gpios: [[4294967295,77,1],[4294967295,78,1]] has more than 1 item
	from schema $id: http://devicetree.org/schemas/gpio/gpio-consumer-common.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.


