Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDBD606A32F
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 10:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4BaIg17;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IghNRn3j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eyK1pm46mtnyucox/DROqY3/N2iDOizXq/NSqt7MeHU=; b=f4BaIg17jDeVYhxGK/oIAU5YIS
	7OpFXbzuqtdeHBLDmiwBuQjw3xuPjx4NuNLN3iHdIXfN+WZ9x/uAVUtTkPgBhzWADbhEcz/F36H7U
	+Vvxzn3P2FeOqhVKCR22tBKE4u+cWhTxc2nrEQuYOCIyV0PAi8SxOGBELCy/g8NRJ1bWZOfJf+DrG
	kOBmc9uOxuDQzCpFH/GPka8Kh5TlAqUXQydv6I1vVbNgeaA7Kum0yPEvHvcP3tI/bnYuBOTZY0GvE
	5xzwNhO2eYHcre5hGkwr5ygjMQYUsDTsRu0Ta9i/ejyNaHyjseXvTDpT7v6tvYR7IB80Nex6rtpz9
	7WUrBSiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xersq-00000004blG-0hSK;
	Sat, 19 Dec 2026 10:41:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xersp-00000004bl3-1FHc
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 10:41:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9660A40C37;
	Sat, 19 Dec 2026 10:41:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE31D1F000D9;
	Sat, 19 Dec 2026 10:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676906;
	bh=eyK1pm46mtnyucox/DROqY3/N2iDOizXq/NSqt7MeHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IghNRn3jDY0iXjUov/VbR5fjh0Ks82ljQJwxqeKRqg0ooGuiY5nWJeqCUWB5rpopM
	 1/qo8cLBbTTcWvvNX1xSNTKZP11OS0vyPVcsg1go1CYonrMnCJSrQjpRZWSKCQGSYL
	 Dkmd1dpvU7Yuc1mCu5JbF1HiYBMhZh96KX3M5nGZov4VffZ6A0eigBh78Jt0Cl152N
	 N5G6Q+kPJuv0su7gXpdG+Am3GZUIix0mqyMJOL5ziYR+0jsimcn/jC94dLLr5Kp1JU
	 QMkBcPVd6EsrsJRuK5SPyK0ku9I1PnwGiWBeDKO7Z/JNMqGCfRjXEtDGFEvSxkJ2wb
	 tOgf72ocQFRTQ==
Date: Sat, 19 Dec 2026 11:41:44 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Felix Fietkau <nbd@nbd.name>, linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Shayne Chen <shayne.chen@mediatek.com>
Subject: Re: [PATCH 2/2] wifi: mt76: mt7996: fix division by zero in TWT setup
Message-ID: <ayZfaI6n7zguRoUa@lore-desk>
References: <20261218205245.4102121-1-ryder.lee@mediatek.com>
 <20261218205245.4102121-2-ryder.lee@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="RcMqcfiI4ctE2Drt"
Content-Disposition: inline
In-Reply-To: <20261218205245.4102121-2-ryder.lee@mediatek.com>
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

--RcMqcfiI4ctE2Drt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The TWT interval is a u64 but is used as the u32 divisor of
> div_u64_rem(). A station can pick a mantissa and exponent that truncate
> it to 0. Reject intervals that do not fit in 32 bits.
>=20
> Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7=
 (802.11be) devices")
> Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>

Acked-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/ne=
t/wireless/mediatek/mt76/mt7996/mac.c
> index f36da545045b..8b238f51027d 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
> @@ -3179,7 +3179,8 @@ static int mt7996_mac_check_twt_req(struct ieee8021=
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

--RcMqcfiI4ctE2Drt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZfaAAKCRA6cBh0uS2t
rBjYAP9Z9pv74cmlOePPpyWktk6OS4VnHbJrhPRIdwTbg0ymLgEAw4KPl1T9shqG
QyjIB1guRiJRZxRw6gJGoPZBXirlcAE=
=KCCa
-----END PGP SIGNATURE-----

--RcMqcfiI4ctE2Drt--

