Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E258606A32F
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 10:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AUaN8vGc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bo3l2FLH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JGDUsiEsXnJi4c9FS9G83evHhtPCD5OSQR+cPJ3DhCE=; b=AUaN8vGceduzGrqznimk+Iuw4K
	RvXlVCRs21KuFkw5r6seHgI836i5eUoacspOk+Gvd8sLUP8lvg5tdKh3N0NNBI93fbAwlExilAUx5
	J7q03Jou3h8D58cxXMfnEBNkKgW+6Eyw5wLMC7cZEryaBB1j75HHyHjsL00lY+mkqFas3y9Jv3BZ8
	/OWK0sLbFPo3S1WevJy3FtBu5PwuHzN9tagJi9fIizgk4iaXaGdwjj8WG9za5lf6eqQOc2gz4Yodk
	UdnzxzP1WswZXXHYqJLnzXtQ9hbXe4t2OgnJR/ojr5W8E+13/+ghyoH4Os/vaL1/q9Njxod9Rb3zD
	iZ8Jqj/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xersc-00000004bj5-3rJP;
	Sat, 19 Dec 2026 10:41:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xersa-00000004biz-3dTd
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 10:41:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BFD4448C1;
	Sat, 19 Dec 2026 10:41:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44971F000D9;
	Sat, 19 Dec 2026 10:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676891;
	bh=JGDUsiEsXnJi4c9FS9G83evHhtPCD5OSQR+cPJ3DhCE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bo3l2FLHlKglUss7YY8WmUs0nzox1WaGcGGGzk5VtsF3lY8CzMntLlz3k/fVqu28v
	 yAnGParxh4ExPczk77QmH4nd31Q4jnsTe1lM5DfG+qyxasXj3uv7TwHgqlIWB5aELQ
	 CGcDPXXv3s7vCx3HVANUllL9gZNY6h6PO607+9WskfWRqqHvBNqKQo6xtyVmoZJQtt
	 PHOKi4Ii2G7feo9RS5teIBulS8hfH32InrzzZB2p6CK0WULQFEV69CjHk8T/75g2RU
	 6cW6gKlKSA6Epya/RZPYvw06OBGIiwSeHxd+sMmj4C71wxch9odOhfJ5p9JkO89eXY
	 Ruo8mbSTEKF8Q==
Date: Sat, 19 Dec 2026 11:41:28 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Felix Fietkau <nbd@nbd.name>, linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Shayne Chen <shayne.chen@mediatek.com>
Subject: Re: [PATCH 1/2] wifi: mt76: mt7915: fix division by zero in TWT setup
Message-ID: <ayZfWORhmjbd9ECo@lore-desk>
References: <20261218205245.4102121-1-ryder.lee@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Nvrgbp1v7PCRtaAq"
Content-Disposition: inline
In-Reply-To: <20261218205245.4102121-1-ryder.lee@mediatek.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Nvrgbp1v7PCRtaAq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The TWT interval is a u64 but is used as the u32 divisor of
> div_u64_rem(). A station can pick a mantissa and exponent that truncate
> it to 0. Reject intervals that do not fit in 32 bits.
>=20
> Fixes: 3782b69d03e7 ("mt76: mt7915: introduce mt7915_mac_add_twt_setup ro=
utine")
> Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>

Acked-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7915/mac.c
> index b3d4abf6a9ed..48b247244fa4 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
> @@ -2258,7 +2258,8 @@ static int mt7915_mac_check_twt_req(struct ieee8021=
1_twt_setup *twt)
>  	duration =3D twt_agrt->min_twt_dur << 8;
> =20
>  	interval =3D (u64)mantissa << exp;
> -	if (interval < duration)
> +	/* the schedule code divides by the interval with a 32-bit divisor */
> +	if (interval > U32_MAX || interval < duration)
>  		return -EOPNOTSUPP;
> =20
>  	return 0;
> --=20
> 2.45.2
>=20
>=20

--Nvrgbp1v7PCRtaAq
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZfWAAKCRA6cBh0uS2t
rKg0AQDgnpsOj2M8USxJ9GVy9bxOSdbRJCcEJUNy7N7/DYw91QD+OhsX9YPOJuUB
pIjqIOtC9rHSRUJ0B2hxmVE/u8RF0gY=
=2yg2
-----END PGP SIGNATURE-----

--Nvrgbp1v7PCRtaAq--

