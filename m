Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF31F606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 20:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dI0CeUkz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6yek8V1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wCLQKy7n5UubIEyWD1Q0b4vaCdo3+ViQSgrd88Hz3Ho=; b=dI0CeUkzVvf5Jhypo18Cb3WnLY
	9Xlnmn703h04zpjmN+T5x3rfV4XOSjQbIft7wLjfJ/knjI/8c6ZQvRi3HXk5RCzBJMO5bzhXK1YaW
	cW/aspSgNM8+AyYRDQvhHMMIw31Qr9cQxFwUi+N60nC97t/LmZ+lEv6a0sJXfMgvhlAKlAFQdqa2E
	MaEBOdf4ff02P7o5fnvCGfihY/py35n2+M39Big86oVzxusp+SulW/BXLW5aO/T0qqWTum0ha1Kqd
	EckJU+3T5rKf7oYdehKTKJskhXIu7jStnUE2QG6YkbDU1ZRF+pbPIRwG/CmezTPuQCjKMdPUAwWrI
	FZnaI9PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeI01-00000000Lxe-1djD;
	Thu, 17 Dec 2026 20:22:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHzz-00000000Lx3-3Iut;
	Thu, 17 Dec 2026 20:22:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CDE842A09;
	Thu, 17 Dec 2026 20:22:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD6A1F000D9;
	Thu, 17 Dec 2026 20:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538966;
	bh=wCLQKy7n5UubIEyWD1Q0b4vaCdo3+ViQSgrd88Hz3Ho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6yek8V1wq+tFxz0sAm06EsY2NRUvM9SgeDFLZV5AGrfkc7WV2kAQdmB49n6E1Q17
	 rI1rlIroaiCqg1+LxuFzM2S7FlyENthsduXRUQjFqzR3zq4YPRBrE5jEosz8k+Id25
	 oXfHjowyjmgHNNY9AB9UrHxwzeHC4eriCDH22qarVgMzBn3+YhaX0DA0R6dXKkLTAa
	 Bak3CFH//Ek52ntIHIu1SI01WeoZVtzTFOlnH5ptOQCmzo20/kYm+MXq6pkbuZh1HV
	 H/NpiWS0rxTiP/3FbgvqP/9Z0Eu6NKoTuNwp7jiUL8vKpgxNKXusjfCxLtEi0aGbmv
	 UcaHlmoaCaPuA==
Date: Thu, 17 Dec 2026 20:22:41 +0000
From: Conor Dooley <conor@kernel.org>
To: jimmie.lin@gmail.com
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
Message-ID: <20261217-hardener-dividers-f9c7bbbc6af7@spud>
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
 <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5JiFyNWAwJzbzw2n"
Content-Disposition: inline
In-Reply-To: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--5JiFyNWAwJzbzw2n
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:20:20AM -0500, Haipeng Lin via B4 Relay wrote:
> +
> +    pio: pinctrl@10005000 {

nit: drop the label.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> +        compatible =3D "mediatek,mt6835-pinctrl";
> +        reg =3D <0x10005000 0x1000>,
> +              <0x11b10000 0x1000>,
> +              <0x11c40000 0x1000>,
> +              <0x11d10000 0x1000>,
> +              <0x11d30000 0x1000>,
> +              <0x11d40000 0x1000>,
> +              <0x11e30000 0x1000>,
> +              <0x11eb0000 0x1000>,
> +              <0x11ec0000 0x1000>,
> +              <0x11e60000 0x1000>,
> +              <0x11ee0000 0x1000>,
> +              <0x11de0000 0x1000>,
> +              <0x1c01e000 0x1000>;
> +        reg-names =3D "base", "lm", "rb", "bl", "bm", "br", "lt", "rm", =
"rt",
> +                    "eint-w", "eint-e", "eint-s", "eint-c";
> +        gpio-controller;
> +        #gpio-cells =3D <2>;
> +        gpio-ranges =3D <&pio 0 0 213>;
> +        interrupt-controller;
> +        interrupts =3D <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH 0>;
> +        #interrupt-cells =3D <2>;
> +
> +        i2c1-pins {
> +            pins-bus {
> +                pinmux =3D <PINMUX_GPIO129__FUNC_SCL1>,
> +                         <PINMUX_GPIO130__FUNC_SDA1>;
> +                bias-pull-up;
> +            };
> +        };
> +    };
>=20
> --=20
> 2.56.1
>=20
>=20

--5JiFyNWAwJzbzw2n
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayREkQAKCRB4tDGHoIJi
0gpkAP9gtWlI/RUqkXHsgdh4ndmTm1NBEx/DYkoHGj2cuG1nvwEAmamDBxZhtQhr
kq5/1O3hlWEMK7cbVBZqpTzMbJMF1g4=
=+DCL
-----END PGP SIGNATURE-----

--5JiFyNWAwJzbzw2n--

