Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992B7606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 19:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bWzmE4S2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wf7wFlTe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQ/W9KE3I6aNdPr94WEUKTN0rirvAN4+B6S7Hxg5DpQ=; b=bWzmE4S2Y+DMpYDgzgJRDlmDYI
	JxFsDsRSbheRfSh8UMgYon8ndciCQ9t03WV2IzvBp+Ur73vj0g0xQICWTznne4gr5+sOGKK5Hc4CJ
	HrpnQpN1NikwL9PfICTIz9glKRit+DoWTD504jC3wyQnDTYbfdMN4hOWU5vtKsCQBewnjLAT+HFkB
	5FSF3SK9H1labtUhUvYkqU8mtLXkrtFwEiesJpwqM8frjVVaBGB+0+iuyK7lxE1d6N5TzFDfiLUee
	nRYDKmPfHhXpdSHBeqB1W7DQt/YUdNv8SNhNHF/V4BIRbMSietmwdBdU7JW+sUr2rtKfOaXdP7Fuc
	YOXsAjyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0QP-0000000A3XX-1Nty;
	Tue, 08 Dec 2026 19:00:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0QF-0000000A3Wd-2WAn;
	Tue, 08 Dec 2026 19:00:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B087403D4;
	Tue,  8 Dec 2026 19:00:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796B81F0092B;
	Tue,  8 Dec 2026 19:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756419;
	bh=zQ/W9KE3I6aNdPr94WEUKTN0rirvAN4+B6S7Hxg5DpQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wf7wFlTe7pOpId8NLVlRlFKU7sEKW17vbq+/RQ/g28WhrRxBau6d9GzN0CFErC6CL
	 k10dV7B+ofl2sIA/A3ooGavMyqT0AvHBqdwa1xhUdq+F7bBYHaor52O7iPaAqp5zi0
	 oS3cqfRhbGYX9yJQYaABtQLqUKWFJDAU8ZsYiam2I3YZdolEV1tVsQeSbMcYhkilQ/
	 3LvO+jVdIPXLlL2pGYDXOzso77v4dIN3S/+dG1VL2Zva9/evnAO6CzLB9cPTpgfUbz
	 A7Eih4bQA6jYatOJyLRIKV7+lw/VQyeG57aIUIIDIaPpiqGmsOvfSKv/WpYPE1xlUz
	 R54IjoyDP26Nw==
Date: Tue, 8 Dec 2026 19:00:13 +0000
From: Conor Dooley <conor@kernel.org>
To: dormancygrace@gmail.com
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add the
 MT7620 frame engine
Message-ID: <20261208-ankle-evacuate-9c03c9379d2b@spud>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6lR7K5k6UU+XxE8T"
Content-Disposition: inline
In-Reply-To: <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--6lR7K5k6UU+XxE8T
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 03:46:07PM +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
>=20
> The MT7620A/N frame engine has a single internal MAC in front of the
> integrated switch, one FE clock, one FE reset and one interrupt. It has
> no ethsys syscon, and its MDIO bus belongs to the switch.
>=20
> Add the compatible and describe these resources. The single clock and
> the single reset are allowed for MT7620 only. The constraints for the
> other compatibles are unchanged, and they still require
> mediatek,ethsys.
>=20
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  .../devicetree/bindings/net/mediatek,net.yaml      | 49 ++++++++++++++++=
++++--
>  1 file changed, 46 insertions(+), 3 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Do=
cumentation/devicetree/bindings/net/mediatek,net.yaml
> index 6bbd83c6aaf7..ef8e98f3e914 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -19,6 +19,7 @@ properties:
>      enum:
>        - mediatek,mt2701-eth
>        - mediatek,mt7623-eth
> +      - mediatek,mt7620-eth
>        - mediatek,mt7621-eth
>        - mediatek,mt7622-eth
>        - mediatek,mt7629-eth
> @@ -31,11 +32,11 @@ properties:
>      maxItems: 1
> =20
>    clocks:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 24
> =20
>    clock-names:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 24
> =20
>    interrupts:
> @@ -58,9 +59,11 @@ properties:
>      maxItems: 1
> =20
>    resets:
> +    minItems: 1
>      maxItems: 3
> =20
>    reset-names:
> +    minItems: 1
>      items:
>        - const: fe
>        - const: gmac
> @@ -137,6 +140,47 @@ properties:
> =20
>  allOf:
>    - $ref: ethernet-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt7620-eth
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          items:
> +            - const: fe
> +        resets:
> +          maxItems: 1


> +        reset-names:
> +          items:
> +            - const: fe

Instead just set maxItems: 1 here, since the first entry is "fe".
Looks okay otherwise.

pw-bot: changes-requested

Thanks,
Conor.

> +        interrupts:
> +          maxItems: 1
> +        mediatek,ethsys: false
> +        mediatek,wed: false
> +        mediatek,wed-pcie: false
> +        mdio-bus: false
> +        sram: false
> +        mac@1: false
> +        mac@2: false
> +      required:
> +        - resets
> +        - reset-names
> +        - mac@0
> +    else:
> +      properties:
> +        clocks:
> +          minItems: 2
> +        clock-names:
> +          minItems: 2
> +        resets:
> +          minItems: 3
> +        reset-names:
> +          minItems: 3
> +      required:
> +        - mediatek,ethsys
>    - if:
>        properties:
>          compatible:
> @@ -473,7 +517,6 @@ required:
>    - interrupts
>    - clocks
>    - clock-names
> -  - mediatek,ethsys
> =20
>  unevaluatedProperties: false
> =20
>=20
> --=20
> 2.53.0
>=20
>=20

--6lR7K5k6UU+XxE8T
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhTvQAKCRB4tDGHoIJi
0iwVAQDsXsOlPX2rIbekFOq8Wt/J13fwWz9LcDmXAyCFy+1cywEA9GVeBHZk9wFT
FlBv8IvlFFrydUXDxQhIm3dcOgeNdgQ=
=/QoZ
-----END PGP SIGNATURE-----

--6lR7K5k6UU+XxE8T--

