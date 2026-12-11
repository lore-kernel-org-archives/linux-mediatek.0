Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967A7606A330
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 08:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X4PfgcN+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sz0F7S37
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=enDTxlXQuB8eMoVDBTW1MEdvTWLKAYu9O17wWgCYWPw=; b=X4PfgcN+9vYRgQPN2wpmwSAX8J
	rTBAYdOvK1ndOOw8h+DAyKVdb6URaiWhjW/dx1yxU/4PBZ2Zoe4gTNaaVC0hnTsd6qBtjOU1l2SRp
	jxbuPJ4mEfUB87k3nG1m7UeJL8qKIZwO0w8w57nmcp4HA7QO7zWwlw9R8Fnghtte0iYGfFlKQozgh
	xGUwzyF3JgjOl6w/dmP1kjRvypuNpum1ho1kMredu+bryjVUxudrvAARzjtINTxVrirpNKNbQFzTx
	BqNEawRu9fyy+3uU5pMh/EpJ8lTuaXQB+ahfR2smZqcnMVdrtEuFY8Ucg9kFxC3fTDsbulcxs6LE0
	b476MA7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwQw-000000007pd-0n6a;
	Fri, 11 Dec 2026 08:56:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwQu-000000007pP-1ICL;
	Fri, 11 Dec 2026 08:56:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8E407600E7;
	Fri, 11 Dec 2026 08:56:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0081F0093B;
	Fri, 11 Dec 2026 08:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979411;
	bh=enDTxlXQuB8eMoVDBTW1MEdvTWLKAYu9O17wWgCYWPw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sz0F7S377qhzcx+ijyszloBorFLjnBPV/ntV9rDVo2zhHghQMzCNcR/cuH3sQq7KH
	 +oAYJBXyYhRZUmcfe/1SnwSx5gZEbTralaabSad6Y8sZ5ndA8MICjU2f0onloYmaeZ
	 44+9k+zzTiLIDVWD0FEylt6WY5IM6QkbMrinCWeWUz5OE5CEHZesKXk+M2RLws1ReN
	 9RBuof1I2EFAKIaucWFoWEMMXSZgAKqZN/e8wvBnBmTkMo7edOjQ8qHmLTM/kjNRgv
	 BwdniGXmeQZ9srr+utsE2B7dCTYTmmlPYmnZxuaNlk2VzAuP54tqoaXt+or3FgB5nx
	 9jqS3G4IOGXpQ==
Date: Fri, 11 Dec 2026 09:56:48 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net 2/3] net: airoha: autoremove offload provider device
 links on consumer unbind
Message-ID: <axu60PCsM6vIXill@lore-desk>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-3-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="A0vm/TVIYDB8K86r"
Content-Disposition: inline
In-Reply-To: <20261211014852.2956651-3-yyh94306@gmail.com>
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

--A0vm/TVIYDB8K86r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> airoha_npu_get() and airoha_ppe_get_dev() create managed device links
> between an Ethernet or Wi-Fi offload consumer and the NPU/PPE provider
> (for example during mt76 PCI probe or lazily from Ethernet
> airoha_ppe_setup_tc_block_cb()). Using DL_FLAG_AUTOREMOVE_SUPPLIER
> keeps the managed consumer dependency alive after consumer probe
> failure or unbind until the supplier itself unbinds.
>=20
> Use DL_FLAG_AUTOREMOVE_CONSUMER so the driver core tears down each link
> automatically whenever the consumer unbinds or fails to probe.
>=20
> Fixes: 23290c7bc190 ("net: airoha: Introduce Airoha NPU support")
> Fixes: f45fc18b6de0 ("net: airoha: Add airoha_ppe_dev struct definition")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
>  drivers/net/ethernet/airoha/airoha_ppe.c | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index 41e3d0d19..2aea420bc 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -630,7 +630,7 @@ struct airoha_npu *airoha_npu_get(struct device *dev)
>  		goto error_module_put;
>  	}
> =20
> -	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
> +	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
>  		dev_err(&pdev->dev,
>  			"failed to create device link to consumer %s\n",
>  			dev_name(dev));
> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ether=
net/airoha/airoha_ppe.c
> index f5369c457..43542ce73 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c
> @@ -1565,7 +1565,7 @@ struct airoha_ppe_dev *airoha_ppe_get_dev(struct de=
vice *dev)
>  	if (!eth)
>  		goto error_module_put;
> =20
> -	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
> +	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
>  		dev_err(&pdev->dev,
>  			"failed to create device link to consumer %s\n",
>  			dev_name(dev));
> --=20
> 2.43.0
>=20

--A0vm/TVIYDB8K86r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu60AAKCRA6cBh0uS2t
rBbPAP4+U3S700jlQ8rqdT5vqf668D+37p+P56OriUreozzd2QEAyY+d0hxM2pOy
cMe9QVR+SQI7Q2ZGFJiOO7zvHzNPCgI=
=O2ik
-----END PGP SIGNATURE-----

--A0vm/TVIYDB8K86r--

