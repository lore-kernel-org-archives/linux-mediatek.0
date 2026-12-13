Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F18606A32C
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 11:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nn5z1EAJ;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zTHv+3LU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ej/RD6BbLFX+vIdFh5W03VHXrvjV4Jtg/Vj3Q64zCww=; b=nn5z1EAJTea96u
	RBDoxeusozX+X0qTkPP+FO3DUv3ekpHiEYxy9iDnw3qEf52eGeZ+R6t3o5a9VFC/Utc+S3ohTn2vc
	hz/ixD6plSbP1fjlQB56gQX8peb55NDB5NQ/3YNKs19aymT5mEjupAnx/UmtAEgG696o5WYWB14tK
	unn5JQXAxDwDV6jBqz93R5v1DVmGnTxtz1vA11DABAB+BIkk0nqw6TenPwg4wxmvGUr6qmlTwy+kx
	P3CP59PJCr+0/lViaZ7KnitI6igLV8Tem9hx/9jQvPK+yPboMBb7ZD5YbXrdRTqqZNGoT/nJRIjVf
	VtesGyZo5fi/EulARsEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci7u-00000004mhG-04aG;
	Sun, 13 Dec 2026 11:52:26 +0000
Received: from mail-43103.protonmail.ch ([185.70.43.103])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci7r-00000004mfP-0XIy
	for linux-mediatek@lists.infradead.org;
	Sun, 13 Dec 2026 11:52:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797162739; x=1797421939;
	bh=Ej/RD6BbLFX+vIdFh5W03VHXrvjV4Jtg/Vj3Q64zCww=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=zTHv+3LUvvOSepcmkpDKuKbW3Xm7pCYijabPO6adjaWk3qsxnBsiOnTaBs0YMlw2q
	 HAuIABSmhjjWMOVTo3YMV5Q0xdLGVZGlY9A6N7HzFU5ILs84CZmiw35bBFtMWpWwfE
	 mxzTnZSbWm3CYJyo6OOgEjA1VMmrLnArTEHWi2igz2ard3utarpOHlLqX/l0gbM7aC
	 5CN3H399zbytQWOKK2xwzATuUHGMDD8zHOBlRBYQFDR4rbZhoLIXWU2zLF4VSutJMA
	 QU+NwkMcHkVZWyORr+m4G5tGslLaSa5/6dwUI+jICXOaogSZVekIr6ccJwwjv40a56
	 LL+AM7DBK601g==
Date: Sun, 13 Dec 2026 11:52:13 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 11/11] usb: typec: tcpci: Add MediaTek MT6375 driver
Message-ID: <N2RpiPqbcNrJKTTljHv8_9FgeisZFpuMkHlUr3RqG3VUpr1kes5V4nPeeYo5FbE_3V3I_14jsr_0lN2CtLhi1RSEjeBsmpqsIM1h5DIiPSs=@protonmail.com>
In-Reply-To: <20261213-aries-mt6375-v1-11-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com> <20261213-aries-mt6375-v1-11-ec9d2d66f980@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 5a2896280eb74e07cd5bbb19adf6c2b546b5d03c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_035223_322739_F23C63FA 
X-CRM114-Status: GOOD (  10.05  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 13th, 2026 at 10:38 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> Add a driver for the TCPCI compliant USB Type-C port controller of the
> MediaTek MT6375 SubPMIC, based on the MT6370 one, with the vendor
> register setup of the MediaTek downstream driver.
>=20
> It also implements the BC1.2 detection of TCPM with the detector of the
> MT6375, during which the USB2 PHY hands it the data lines.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

...

> +=09/*
> +=09 * Not "vbus": i2c-mt65xx looks up a "vbus" bus supply, and the regul=
ator
> +=09 * core also searches its child nodes, which would make the I2C bus w=
ait
> +=09 * for the regulator behind itself.
> +=09 */
> +=09priv->vbus =3D devm_regulator_get_optional(dev, "otg-vbus");
> +=09if (IS_ERR(priv->vbus)) {
> +=09=09if (PTR_ERR(priv->vbus) !=3D -ENODEV)
> +=09=09=09return dev_err_probe(dev, PTR_ERR(priv->vbus),
> +=09=09=09=09=09     "Failed to get the OTG regulator\n");
> +=09} else {
> +=09=09priv->tcpci_data.set_vbus =3D mt6375_tcpc_set_vbus;
> +=09}

This is i2c driver bug, not something you should work around here.

You can apply my patch [1] to fix this behavior.

[1] https://lore.kernel.org/linux-mediatek/20261121-6768-i2c-v1-1-98d51691f=
d8d@protonmail.com/

Best regards,
Roman

