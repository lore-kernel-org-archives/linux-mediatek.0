Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86715606A333
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 08:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N8x0kfvQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv6QzrwO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kw32Lrva9nBneKzdj8jG47cZNaTp5gkvolAgAU3TnzM=; b=N8x0kfvQYm+lS6V9DqI4Rolipi
	BmMre+U4ss7weUWLmI+MZM/dCBuSmnBh4zRDzQZOKEK5H2+rrFPJrP1l7y23K7RMF/a1mzvhlfmmu
	2ZOaiJR1jyseeiSBFUfL0M6QMmFWXoVb+p2kFBfrgU95kh1rniAZxlKsuT59W0Kw98hPQQpZ7u6mY
	8yFO3z5tHStElXIYUTVEHJGhYdsE8PVphrW0JMhlVgWc/zX4wJWo7gIJlFq7yyJNLJe9M4Ymt33Wh
	t3LIZw7li4kcayuiobJlI7ozIF2Z0cfWvrsbdjjiyF4EXK9e81b36ZrUxwbVU8MfrtEY3Q/K+wOtu
	SQDAygNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwjd-00000003kXG-1Azs;
	Mon, 30 Nov 2026 08:27:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwjc-00000003kWN-1dcp;
	Mon, 30 Nov 2026 08:27:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D090F6125E;
	Mon, 30 Nov 2026 08:27:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB881F0089C;
	Mon, 30 Nov 2026 08:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027259;
	bh=kw32Lrva9nBneKzdj8jG47cZNaTp5gkvolAgAU3TnzM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nv6QzrwONyUDlSZ710zmOz/C8WJvlpwjua0tMdC3i/RiKl0/cA22TpYzoX7rDxblI
	 AFeSf2kNlX4qyKb7P0UUAodaP+5GT3WYmZykZHDeFkt5aAUqgjy3cX1hBKvCyG+g0d
	 C5lC8irLYX3pWyFPgm6iqGOMdEOyNd4vJhLMuFQzjoEZPbjbesqwk2spr2vuJXfbuE
	 EU+ECNAKJbXFPZwKk+KYYSuX1i4HPZej/5EyMJ9fd8VpwCDelkPaHzKHe9xuBykhLf
	 mTboNjF2qE1Y5B4Fj4lWoK8LRplCGUAmX6JJL9vPiCce0KjDhK4mdbcRV+VlrAcAkZ
	 iUhC2hCi+uVYg==
Date: Mon, 30 Nov 2026 09:27:37 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Faliang Wang <faliang.wang@airoha.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net 1/2] net: airoha: fix NPU mailbox notification
 ordering
Message-ID: <aw0zeAQz3H1rv0eH@lore-desk>
References: <20261130034106.869059-1-faliang.wang@airoha.com>
 <20261130034106.869059-2-faliang.wang@airoha.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="plXdNZP7I9uPutUc"
Content-Disposition: inline
In-Reply-To: <20261130034106.869059-2-faliang.wang@airoha.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--plXdNZP7I9uPutUc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> During automated reboot testing, NPU mailbox communication can fail
> intermittently and prevent Wi-Fi from coming up.
>=20
> The message counter in CTRL(2) notifies the NPU that a new message is
> ready. Write the function information to CTRL(3) before updating that
> counter, so the NPU receives the function information before the
> notification.
>=20
> Fixes: REAL_LINUX_SHA ("EXACT_ORIGINAL_COMMIT_SUBJECT")

This does not seem a valid Fixes tag.

Regards,
Lorenzo

> Signed-off-by: Faliang Wang <faliang.wang@airoha.com>
> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index edec6b111895..7f7cdc2553ad 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -178,10 +178,10 @@ static int airoha_npu_send_msg(struct airoha_npu *n=
pu, int func_id,
> =20
>  	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, dma_addr);
>  	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, size);
> -	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
> -	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
>  	val =3D FIELD_PREP(MBOX_MSG_FUNC_ID, func_id) | MBOX_MSG_WAIT_RSP;
>  	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(3) + offset, val);
> +	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
> +	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
> =20
>  	ret =3D regmap_read_poll_timeout_atomic(npu->regmap,
>  					      REG_CR_MBQ0_CTRL(3) + offset,
> --=20
> 2.43.0
>=20

--plXdNZP7I9uPutUc
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaw0zeAAKCRA6cBh0uS2t
rI31AP0QQbN0lPQqGx1dGrPTehxKOIgc5It35Ido0e5La21lVgD/VzccqeH2sMvT
06A9kikWDn8XoRwdkjv6X1Oh/e2g8wg=
=ceez
-----END PGP SIGNATURE-----

--plXdNZP7I9uPutUc--

