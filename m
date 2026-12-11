Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F166606A692
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 08:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I1YJBrOm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+Qe4O2d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IPJc2Z6zAkDW2xUPiwy7P5jDCltWEbJX8T9qxFTCl8c=; b=I1YJBrOma2kHO3zeaph+/Swfic
	nQR1UEzkOf3JhjuaR+rvpz6ISu/5getvZrccDQkKPwIKPYi236FL0yQz0+Ba4EDg4o4Y6D4hBSw+c
	BWqRrApHxqMtp0LgkTw/XXmFR+ura6iIAAnwsyPPsqyLdLSDp0usBBCD4lkIJQTO+SIg7okNVNmFM
	ZPowvSHCelBsT8WhSGhUsSYV0qoQO/gCnh+4/WSMxjE6C4tYaaon9++YGY/mJ41+Iguzu4tDZ3nIp
	O0nBHRiNAdvb3KZMIZtm5QWkphqmCjA1y6TOszo59X1adYH6tGE1reSsO9OhauVPTKp+OM1+05qrD
	5AYV/Mtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwF2-0000000063f-44XR;
	Fri, 11 Dec 2026 08:44:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwF1-0000000063B-3yTt;
	Fri, 11 Dec 2026 08:44:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0BE236025F;
	Fri, 11 Dec 2026 08:44:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365061F0093B;
	Fri, 11 Dec 2026 08:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978674;
	bh=IPJc2Z6zAkDW2xUPiwy7P5jDCltWEbJX8T9qxFTCl8c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J+Qe4O2dKj94AXMjpByZnR44ypY5QTUfTy+MeYmEKwHCU+crELkguskgQjZAPGdWL
	 jdCfE/NVFs4QAvFGvKjPWGb0upZEZs8TzFuDi3V4SwZE/UggKfbAXtIjERvs+/XQzx
	 mspWDoI+1jlCQmKoxw4E95AIPeY47OmDjxTVGJU5KFssg3qzidmzyEr9QE/rA/Zw35
	 5FPjma5EU4ilZAn86ljfxv7UZ0AhFPzO8PeoX2JiJsr9dS/NP1wZe6PVnK7zlte63B
	 +yCQVQLFUB4IipolAr9/06SEQGWG6EYWHky6lv0R1Ga/AxGohNZHG4Onf0JZsBZiyf
	 eHN8ZewPoJJ/Q==
Date: Fri, 11 Dec 2026 09:44:32 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net 1/3] net: airoha: npu: acknowledge only the requested
 WLAN RX IRQ
Message-ID: <axu38MW_uf9u2XWS@lore-desk>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-2-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="mT5hD9fcZwk9xhkC"
Content-Disposition: inline
In-Reply-To: <20261211014852.2956651-2-yyh94306@gmail.com>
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

--mT5hD9fcZwk9xhkC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> REG_IRQ_STATUS holds pending status bits for both WLAN RX rings, and
> the mt76 IRQ handler writes the value returned by
> airoha_npu_wlan_irq_status_get() directly back to this write-one-to-clear
> register. Returning the unmasked register allows one RX ring handler to
> clear the other ring's pending interrupt bit.
>=20
> Mask the returned status with NPU_IRQ_RX_MASK(q) so each handler only
> acknowledges its own ring.
>=20
> Fixes: 03b7ca3ee5e1 ("net: airoha: npu: Add wlan irq management callbacks=
")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index edec6b111..41e3d0d19 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -586,7 +586,7 @@ static u32 airoha_npu_wlan_irq_status_get(struct airo=
ha_npu *npu, int q)
>  	u32 val;
> =20
>  	regmap_read(npu->regmap, REG_IRQ_STATUS, &val);
> -	return val;
> +	return val & NPU_IRQ_RX_MASK(q);
>  }
> =20
>  static void airoha_npu_wlan_irq_enable(struct airoha_npu *npu, int q)
> --=20
> 2.43.0
>=20

--mT5hD9fcZwk9xhkC
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu38AAKCRA6cBh0uS2t
rPb6AQDFPCnpIAuXbMMD77As92Cz8t9m25NCc1FfevcPs1knhgEAgt8unAMAVSsw
+JGqN+OUvvOT67rRCi9YN+XU3xbFawo=
=CGh+
-----END PGP SIGNATURE-----

--mT5hD9fcZwk9xhkC--

