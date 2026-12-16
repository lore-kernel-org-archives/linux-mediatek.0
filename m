Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E9F606A32D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 13:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a5OhX2x4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6byxTFB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xa+JeJ4bihuS+47hi6kTxIBoaUilquAjwFRmosXm1Dk=; b=a5OhX2x4eH2B7VCRn6VRzrqxdF
	0XY7DjGHcNl0aW1dSNnm/ko0Y1YY4IbiQHTiaiqKGeJU0xKcpDxsQE5nYK3Ao7Fj/gQRLZd2jdUtk
	pvxcsC2rV0L071smYzv7jqtdbsRH8fqTlIv6MsZQLbNALlTXzmQZWX5S7Jr2bThjXVbCWydgrHUII
	4q/DnwjOz3/McKWn9QuOmQ8FSkAxIFNTK3LZSQRQZMq3X8Jl25vg3WbA1EFpCBiIzAoMa50VvbCGD
	n9IS3CBn91CkR7cPmFIXgv1dZywfayk4Wsa/zkHpCYC2cK4+/q7hx4y7rsz03OgHETC0B7JcDq7st
	W2jjpOOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdorh-0000000Dph8-1SEq;
	Wed, 16 Dec 2026 13:16:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdorf-0000000Dpgm-3W5i;
	Wed, 16 Dec 2026 13:16:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 801D643F12;
	Wed, 16 Dec 2026 13:16:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D93601F00936;
	Wed, 16 Dec 2026 13:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426975;
	bh=xa+JeJ4bihuS+47hi6kTxIBoaUilquAjwFRmosXm1Dk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6byxTFB8sAIEIm160L0H44syNvhN+w+B9jUYvI6P8XU2mV7nPmjtd36fgHGjH5X5
	 h7i+3kUB1hsurWrChSoLlMo9KmothLw9Iw/rVlu9JTk19mCwbg6nN/0HNavzpsUKje
	 8x6kWeqVvqseL5TeTBDG8fDE+BAedKw6/4VKxTjEc8Q9Fh38Y0sO/5uN5VqIF/jkB8
	 R2irAcTxDYn3ftdAhNmiKvrOwtrLuJfAES8N9ZV63aqxJuqPC2iAKv6bIeSiGpMJxT
	 mmGpyFvVXhB4H/7u+ZwEp55ij3TuTAjH58O7lhdgaN+l1TyZ9SnztKdkAbRJ6y/4n7
	 EJNfJrHVnoz/w==
Date: Wed, 16 Dec 2026 14:16:13 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock
 and OPP property
Message-ID: <ayKPHdcx9i9Vc-PT@lore-desk>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-2-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="dyKp46Al8h+Hv+YI"
Content-Disposition: inline
In-Reply-To: <20261216063717.1771359-2-ansuelsmth@gmail.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--dyKp46Al8h+Hv+YI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Permit to attach the NPU clock and OPP table to the NPU node to permit
> scaling it with the 3 state of idle, nominal and turbo mode.
>=20
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml=
 b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b424..da47bb58ecfa 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> @@ -23,6 +23,9 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  clocks:
> +    maxItems: 1
> +
>    interrupts:
>      items:
>        - description: mbox host irq line
> @@ -64,6 +67,8 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
> =20
> +  operating-points-v2: true
> +
>  required:
>    - compatible
>    - reg
> --=20
> 2.55.0
>=20

--dyKp46Al8h+Hv+YI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayKPHQAKCRA6cBh0uS2t
rPu5AQCHzfsGIqr539E5SdH9S0Tid5VcpuwgrN07TA3it+NLggD/b5e+I06JUfiK
Q+t9O5m+giQ6PzJ+n/SFFgO0j/D7qA0=
=r5DE
-----END PGP SIGNATURE-----

--dyKp46Al8h+Hv+YI--

