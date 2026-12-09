Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA02C606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 08:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=boa+kBvt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvUQiwX2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dsgA8CcbCjtZfzs9n0Oz3cejdoZF8Z/T+Hb+sbJXoUw=; b=boa+kBvtJqBwZshhVipvgL5Dq8
	PgVRivoG7AzVCe0pw9s3b7pC5jGxyyLEym2OL5qSPR5namkPbR7QMWK4jKrQMQvMa7aJey7y1woAn
	wChJO8X/DAZoT8FJuRPQg0oLPBZNihdz/EUMoNKbU3fwK1Thf6jI/TMsMet/zH9TLXsHfYLQi/gzs
	zIOMTl6ow2agPAhMx3OCpQadGHT0nVEHY4Q2K/0r9cSmXWDtgRZYMNFBg/8jXHabUP+ytGnDWT+zv
	dL2K16rFaszRASkjGi/ZuPpHbVXpe00bSEepHWHp3S59JbQgk50b/ZnPl5maGflHU3cbqySBloLMS
	RqWLQ1aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDNi-0000000BIKd-1i16;
	Wed, 09 Dec 2026 08:50:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDNU-0000000BII7-0wNt;
	Wed, 09 Dec 2026 08:50:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ACC25406E1;
	Wed,  9 Dec 2026 08:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11BE61F0092B;
	Wed,  9 Dec 2026 08:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806219;
	bh=dsgA8CcbCjtZfzs9n0Oz3cejdoZF8Z/T+Hb+sbJXoUw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bvUQiwX28fkYPw/NzSwbImS14oXPNgkXAmws8YBugMiALzzEdvNjpYwwhjo0+J3N0
	 YZn9e1MxqSwm3K1Knm7likAbaOTZ2M+/xalZDAFL48psJdNX0a9ygEAqR6rCmmdH8o
	 17jCNzUYE8EVmPmKfvS0TQplMBFTsrNy8ayRtO+y7Q9V8xmzfS3pAEY4PGKEG3S/xg
	 MMsf4X/voXcZduInubzRVU33BlbwOJDiaExf71ayliIAqRXMPylP+Y2YRQtg+OLkYl
	 ty4cj0L/N1RvtjECPw9tbOJn4i6c6pWWifhtbw9Iult9dio9swqUXjol6idT0r1uTl
	 X2/CAE11CNfoA==
Date: Wed, 9 Dec 2026 09:50:17 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sujuan Chen <sujuan.chen@mediatek.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with
 mtk_wed_free_rx_buffer
Message-ID: <axkWScPj_giztkIN@lore-desk>
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="e3/M8UuSgmQU01Po"
Content-Disposition: inline
In-Reply-To: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--e3/M8UuSgmQU01Po
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mtk_wed_free_rx_buffer and mtk_wed_hwrro_free_buffer leave
> rx_buf_ring.desc, hw_rro.desc and hw_rro.pages set.
>=20
> On v3 hardware, this would lead to double free because
> mtk_wed_hwrro_free_buffer is called twice and the NULL checks are
> bypassed.
>=20
> On v2 hardware, a failed mt7915_dma_start follow by unbind would also
> lead to double free.
>=20
> Fix this by cleaning up dangling pointer of rx_buf_ring.desc, hw_rro.pages
> and hw_rro.desc.
> Also remove the duplicated mtk_wed_hwrro_free_buffer call.
>=20
> Fixes: b08134c6e109 ("net: ethernet: mtk_wed: add mtk_wed_rx_reset routin=
e")
> Fixes: 1543b8ff02f0 ("net: ethernet: mtk_wed: add wed 3.0 reset support")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/map/216156
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhi-Jun You <hujy652@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
> Changes in v3:
> - Update commit message
> - Add anoter fix tag
> - Link to v2: https://patch.msgid.link/20261127-doublefree-v2-1-c0c6d3da3=
b52@gmail.com
> ---
> Changes in v2:
> - set dev->rx_buf_ring.desc, dev->hw_rro.pages and dev->hw_rro.desc
>   to NULL after freeing
> - update commit message
> - link to v1: https://patch.msgid.link/20261104-double-free-v1-1-efa52326=
702f@gmail.com
>=20
> To: Felix Fietkau <nbd@nbd.name>
> To: Lorenzo Bianconi <lorenzo@kernel.org>
> To: Andrew Lunn <andrew+netdev@lunn.ch>
> To: "David S. Miller" <davem@davemloft.net>
> To: Eric Dumazet <edumazet@kernel.org>
> To: Jakub Kicinski <kuba@kernel.org>
> To: Paolo Abeni <pabeni@redhat.com>
> To: Matthias Brugger <matthias.bgg@gmail.com>
> To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> To: Sujuan Chen <sujuan.chen@mediatek.com>
> Cc: netdev@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-mediatek@lists.infradead.org
> ---
>  drivers/net/ethernet/mediatek/mtk_wed.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethern=
et/mediatek/mtk_wed.c
> index 0bae25247798..0f215dd3d2d4 100644
> --- a/drivers/net/ethernet/mediatek/mtk_wed.c
> +++ b/drivers/net/ethernet/mediatek/mtk_wed.c
> @@ -880,9 +880,11 @@ mtk_wed_hwrro_free_buffer(struct mtk_wed_device *dev)
> =20
>  	dma_free_coherent(dev->hw->dev, dev->hw_rro.size * sizeof(*desc),
>  			  desc, dev->hw_rro.desc_phys);
> +	dev->hw_rro.desc =3D NULL;
> =20
>  free_pagelist:
>  	kfree(page_list);
> +	dev->hw_rro.pages =3D NULL;
>  }
> =20
>  static void
> @@ -896,6 +898,7 @@ mtk_wed_free_rx_buffer(struct mtk_wed_device *dev)
>  	dev->wlan.release_rx_buf(dev);
>  	dma_free_coherent(dev->hw->dev, dev->rx_buf_ring.size * sizeof(*desc),
>  			  desc, dev->rx_buf_ring.desc_phys);
> +	dev->rx_buf_ring.desc =3D NULL;
> =20
>  	mtk_wed_hwrro_free_buffer(dev);
>  }
> @@ -1722,7 +1725,6 @@ mtk_wed_rx_reset(struct mtk_wed_device *dev)
>  				   false);
>  	}
>  	mtk_wed_free_rx_buffer(dev);
> -	mtk_wed_hwrro_free_buffer(dev);
> =20
>  	return 0;
>  }
>=20
> ---
> base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> change-id: 20261115-doublefree-c43a6e0c0149
>=20
> Best regards,
> -- =20
> Zhi-Jun You <hujy652@gmail.com>
>=20

--e3/M8UuSgmQU01Po
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxkWSQAKCRA6cBh0uS2t
rGEqAPsEgACckKuk1/SnhMntllxsJduDU7HVSnpsnCpRJkQAXAEA4JdJxIVsuFut
ELFcZXCKr1zUFOZbqG16jTrmsoZ43Ak=
=Q450
-----END PGP SIGNATURE-----

--e3/M8UuSgmQU01Po--

