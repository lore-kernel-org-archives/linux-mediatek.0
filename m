Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCD0606A687
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 19:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=doA4q3EV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ7PPCOt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gY3M8jJHhTc3Cy6jjXj2MshGgIqIQF0urGI3jWB1z/Q=; b=doA4q3EV7M9KxO/zcCd3g6eiNv
	TSuh5vfAC8P6qnorfkBqAtB5C4KfiwMGTgYcw4Zm28YIHHdLrrTliXsNfoHeIYRVkF+cl0lfKQGys
	D/4SH/mYW7FBHx2iqKZFAXHzE4CYY0ynHpyB7tMZuNIyEgNGpcf7lXW5gfs/14alxnfMjBeAfb9sz
	r9lNvcGEF06pILh6n5n7lRcJrraQX50dLyo2Ike5a8h4mM1w/YF124tGZ3Y3rMImzHKhJ5T+jqZ3b
	1Z0W4oVf17DPAs9jJkVtVDY+disCEpoPxrf8qVcWLOG8BOIP0z+X5QqFoo71ThM2w/0oDO9bk4ies
	8g+dJKgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjAl-000000097PY-0w1B;
	Mon, 21 Dec 2026 19:35:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjAj-000000097PI-15NW;
	Mon, 21 Dec 2026 19:35:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB5524112A;
	Mon, 21 Dec 2026 19:35:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2581F000D9;
	Mon, 21 Dec 2026 19:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881748;
	bh=gY3M8jJHhTc3Cy6jjXj2MshGgIqIQF0urGI3jWB1z/Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SJ7PPCOte8PfQ55+H04rM/nWIOdt1OUlVsPpQFWo3KOSP18k96VlcBajS4G+qeA84
	 hGFN7tjgphyPjairzHH9H0Rmo3sd+me6RmncO91EaZgEJPZc3gVPt66rcszYbn2mJW
	 k68GhNUc/qCiCyIKrk0MmAjl4b4RlwD8FHYTr4FjZMfHkO+zMHunLH841aBc+ahFjX
	 Fd111SMYHY+YKM2Ic46tWLka0KRu/pTVV0J11CVVxfgEXb7LgrJcaUxshFTOoYOLdX
	 j3N9InPbF0Pr+glgnCFCXeNxHSEi5gC6MAh3Eh2L0uLYCo6sEUaDBQjNE+cIGUHX/H
	 3UZvDGPww9GRQ==
Date: Mon, 21 Dec 2026 19:35:43 +0000
From: Conor Dooley <conor@kernel.org>
To: bengris32@protonmail.ch
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Henry Yen <henry.yen@mediatek.com>,
	Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/5] dt-bindings: thermal: mediatek,thermal: Add MT6797
Message-ID: <20261221-stricken-overreact-042a6740ebd9@spud>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
 <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="qRUd6UlF5ayO2hpI"
Content-Disposition: inline
In-Reply-To: <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--qRUd6UlF5ayO2hpI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:13:37PM +0000, Ben Grisdale via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
>=20
> Add a compatible string for the mt6797 SoC.

Please note in your commit message why a fallback compatible is not
suitable, or use one.
pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/thermal/mediatek,thermal.y=
aml b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
> index 7bd0955e6d04..9f85d37d925a 100644
> --- a/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
> +++ b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
> @@ -24,6 +24,7 @@ properties:
>        - enum:
>            - mediatek,mt2701-thermal
>            - mediatek,mt2712-thermal
> +          - mediatek,mt6797-thermal
>            - mediatek,mt7622-thermal
>            - mediatek,mt7986-thermal
>            - mediatek,mt8173-thermal
>=20
> --=20
> 2.56.1
>=20
>=20

--qRUd6UlF5ayO2hpI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl/jwAKCRB4tDGHoIJi
0mcpAP909XI3ZtwTkJvfDdUSyKo1W56wbpvftMZdAFsr/NZDlQD+PFPZ01qrG9K2
TlkXyt/G1Fy5I7Tz6nF/kGYOvrxjFQ8=
=nLQS
-----END PGP SIGNATURE-----

--qRUd6UlF5ayO2hpI--

