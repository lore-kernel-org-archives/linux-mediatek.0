Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C89606A32F
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0wfPHa/U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lz97Rc7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=flG5Ucwp0ASoqzwXQbezZBtWlnOa76XtZG6VfWMSia8=; b=0wfPHa/Uf6JQJhRmZAnP7L8QO+
	SiDRW5QVVP6lbGDCLoH15AWJ1KXIxBxkqKtp5b4UtOf8WNz63xUjFQ2BBSb+t2hMOfGRBBh0nwvb/
	9TxPy0ML3Ej2LCCHQ/OwOGUJNF/6GIl/VA622ii5cm2/YZVBxz+/KMNqnySkeqdNEZPwOuyQEKV9c
	ppwVjJWToha262y9+jyVLdECQSOvI5WGJSTkcDaQV/nwEqqcIjiCqEc8fVkxeRXpDL4qM1V7p+el+
	06o8lOY2OPrb4ge+CQFhqV97u0OrucL/6eKHf4obuH6pyEB+7HW6Anxp/xAFybadvJ9xPQqs+v7Sl
	Fu3widiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Q7-00000007O6a-1nem;
	Mon, 14 Dec 2026 11:40:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Q6-00000007O5l-0N7O;
	Mon, 14 Dec 2026 11:40:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6146D620F4;
	Mon, 14 Dec 2026 11:40:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA95D1F00936;
	Mon, 14 Dec 2026 11:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248441;
	bh=flG5Ucwp0ASoqzwXQbezZBtWlnOa76XtZG6VfWMSia8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lz97Rc7WRu2/7N+9lyiT9aq8uyJIjZ60U9gQpetaOvvBwzr37lAVaV+GGukU8ohSm
	 XGAYDeCXIRnl+dXjtTbnjuvoPNDfBxqoZlC/Au2Wh7IjHHm4j0VQlV4w/GBD+OCWu/
	 9YxmUb8ZD7l59I4xWlGYpKecuvInawC2da9vzQSb2Q2j0mbOZy8IkOBE1fd1y/QilK
	 lPJlF3CRWMZK1zM5RSQ/xRHDuI839e5L1q5ueTc1w47eqyimRRgcKQoSJ9SEBEmOii
	 iPZ8vOB+6k0DPuOrcdHegz+bEpbOOmct/EdTUN4/9X2PJI5q05silQJvZOquuLu6se
	 QeMPVXffg61vw==
Date: Mon, 14 Dec 2026 11:40:36 +0000
From: Mark Brown <broonie@kernel.org>
To: venkat.yadlapati@yahoo.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Leilk Liu <leilk.liu@mediatek.com>, linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
Message-ID: <d895f500-4b27-408d-b5d2-1c34361f4858@sirena.org.uk>
References: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="nli8nXWcwl3jfg5Z"
Content-Disposition: inline
In-Reply-To: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
X-Cookie: You buttered your bread, now lie in it.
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--nli8nXWcwl3jfg5Z
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 02:03:24PM +0530, Venkat Yadlapati via B4 Relay wro=
te:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The MT6983 (Dimensity 9000) SPI controllers are compatible with the
> MT6991 ones.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--nli8nXWcwl3jfg5Z
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf1bMACgkQJNaLcl1U
h9CwfQf/TMNxyTv0CXSOJJWm8nIAQU2ASt/cviPxyKZgYLbGKwIk/6rDQ3SKXomq
KiHCsj/u1Ay1cenHAEOX+lFiOyUUsp39FnLImlBbcK5A8zS2cSu21O40bYcDKFYm
NrdRxphhW7ThNwK/MSoulZUgyJ2RNPsTAY6gLP+gq66MPN1NDpyAQHgIPXuVtOtU
5k4Baai1OZi1ZBFFfEYgyxs8al4+RXvJXbc3/AzTjxowYhFtG/bLmiSE+ibvxWKv
iX6lLHXetfJbW3Wv+2Xvoa2HlmLq84KsT/aLGeQHJCzL9DBs6jhGiGTkQYMSgxJE
RL0EpM3c93KUvrmTsVJlxGA/ys49Xg==
=k8Uk
-----END PGP SIGNATURE-----

--nli8nXWcwl3jfg5Z--

