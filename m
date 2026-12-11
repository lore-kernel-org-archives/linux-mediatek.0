Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09BA606A33F
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 08:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kDFADM5A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QegVZ0PB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q818H4HvMMUFJybdQEr+hapVbUJCIPUklgPzRJGsy/g=; b=kDFADM5Alw7Fs+V4VE+3hCHFYc
	kTwgCCyBIwHrWMvt1xKWCon/ysd6NKO46jGEFRm+y9fgPC8ICFHB9K4Kse7HsuNnej6NI4kg/eVWI
	YfwD0M1nxUq/lv0w7/4OIy0kVtsWVjWtQCHja2DRB5lvHqLbINAh47Pl0Qn7Dm7dLM74dO97IPyKH
	wy9rGCI9h8uha8u3HE8sF2kLH9Uhf384YaI3rcsfaE47sVKFeNIwhMDHhYfNo075WRybX4XsJxc6e
	FBjDoWr43yOUVp6jZsyae30NwxDjecWqT9qvjcZkTRskhNBubYjub0a9DWfG4IF5gDrnjgycXtkOM
	ZCuX59vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwLE-000000006oV-2vyz;
	Fri, 11 Dec 2026 08:51:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwLD-000000006oA-0rEN;
	Fri, 11 Dec 2026 08:50:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB6E942E92;
	Fri, 11 Dec 2026 08:50:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B921F0092B;
	Fri, 11 Dec 2026 08:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979058;
	bh=q818H4HvMMUFJybdQEr+hapVbUJCIPUklgPzRJGsy/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QegVZ0PBLE64nl+OjBszPDlMN6bkq1+V9cOtaJoOHpB3OSm8lAcxdVaHZtJod0jOG
	 l+XZIkZJRx/03bmICBDd5ji7Nn+bxR+NkscyfOJEuh7rQHGCKTrz4Q9Jg0hjO61vwR
	 8YH0efIpul7y8Mhw9fArzubbwYnWVYCGwesPF3o7BuBsqpEA3dqQDBUg4U6Mb7AZ4u
	 xS/MhmnSsEhHfyAo7Q6/3/kOdP3Qly4+Pe48ohtZFrrl2egbvgqyAp0jvRyr4/hxUC
	 c1bXbkbUFXNPMraPKRzmnLRghnS0bvsQUZjcIEGBlCnBv1PrhOjIwVmWVuklHRn2Ml
	 NxymMrjVAmg8Q==
Date: Fri, 11 Dec 2026 09:50:56 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net 3/3] net: airoha: npu: release PPE statistics mapping
 on deinit
Message-ID: <axu5cMW6a1Hm2N8n@lore-desk>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
 <20261211014852.2956651-4-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="9cfu3NCdr2qQRRFF"
Content-Disposition: inline
In-Reply-To: <20261211014852.2956651-4-yyh94306@gmail.com>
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

--9cfu3NCdr2qQRRFF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> airoha_npu_ppe_stats_setup() maps the NPU PPE flow-statistics region
> with devm_ioremap() on npu->dev and stores the pointer in npu->stats,
> but airoha_npu_ppe_deinit() never unmaps it. Because the mapping is
> tied to npu->dev, tearing down and reprobing Ethernet while the NPU
> supplier stays bound leaves the old mapping behind.
>=20
> In airoha_ppe_deinit(), callers already clear eth->npu and wait for RCU
> readers before invoking airoha_npu_ppe_deinit(). Release npu->stats
> with devm_iounmap() and clear the pointer at the start of
> airoha_npu_ppe_deinit() before mailbox allocation can fail.
>=20
> Fixes: b81e0f2b58be ("net: airoha: Add FLOW_CLS_STATS callback support")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

I guess this is not necessary since the mapping will be released during npu
device unloading and airoha_npu_ppe_deinit() runs just before it, right?

Regards,
Lorenzo

> ---
>  drivers/net/ethernet/airoha/airoha_npu.c | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index 2aea420bc..c3dd252b8 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -357,6 +357,11 @@ static int airoha_npu_ppe_deinit(struct airoha_npu *=
npu)
>  	struct ppe_mbox_data *ppe_data;
>  	int err;
> =20
> +	if (npu->stats) {
> +		devm_iounmap(npu->dev, npu->stats);
> +		npu->stats =3D NULL;
> +	}
> +
>  	ppe_data =3D kzalloc_obj(*ppe_data);
>  	if (!ppe_data)
>  		return -ENOMEM;
> --=20
> 2.43.0
>=20

--9cfu3NCdr2qQRRFF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxu5cAAKCRA6cBh0uS2t
rIhMAP9OMpe0hBbPB1EF7efS7aoOt7YD5nTgIi7R48hDcEzflQD/aPO+nLyt7MnD
KlfzNQMfvdwW27dfKXP9sR9ulWGF6Ac=
=5V+H
-----END PGP SIGNATURE-----

--9cfu3NCdr2qQRRFF--

