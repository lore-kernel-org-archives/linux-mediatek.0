Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8123C606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 20:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F4/daeIl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI3TubL2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3DKhch35LjcfUSWsnBWWY60tyT3ior0C60NwuIeIOtw=; b=F4/daeIlWJW3KUGnYQkZMAlnrO
	jIFnLtTgZKr9Cb52HZplH4sVtFjz058F8qNSgZ4Nh3oEtrgiBkmUYKHvf7qNiag6njWFTBjCK33BD
	i7UdHXNECRj1bwjkn+pdk7nJE4PW2JZxz8snW/MN75FfigDRq4K7hOXZoHNV8HhDe4pIT+VvKilbJ
	+cGNV27dg0bjLQH6a1E1QBsRLDnOaq1w7mR2iQyK+12yl7bcQzsc0F5C8DOOaSxplHZq9pB58IzA9
	O2ow6nV2WQj8RQCnPzjJR9ib39qd1T2538aEf6s63n1uWNVriM+ziRZv5lwmsj1mMKlhu6VAPBehp
	KF/6xnUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeI4U-00000000MTL-0ynn;
	Thu, 17 Dec 2026 20:27:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeI4S-00000000MSX-1Rnv;
	Thu, 17 Dec 2026 20:27:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C760C60E9E;
	Thu, 17 Dec 2026 20:27:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1461F000DA;
	Thu, 17 Dec 2026 20:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539243;
	bh=3DKhch35LjcfUSWsnBWWY60tyT3ior0C60NwuIeIOtw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RI3TubL2x0Tsinqhf/svq5kcqEc2jjyJCVItKndEr5MJ9LViZtkwTBYnwzY7rrm2W
	 xkUN9i2d7MUUr+BFXnMeKtSzbDOkPONEm87ZM9e/Knc2zG57XEkvboIK7JaKZOkVI8
	 p6MvZ0TeEm7B4FGC9EekcP4JDL0b1tcpQUxwxqAUfUNzcn2Vpkf4DDmVKL/2B2qemf
	 GTkVjnK2v7VtKnEvymPwUptCe3QxK7fkmgbXJUTKOGPSeya345hOwnLsB40MJa5fe1
	 mUxrjqLJ+4zsq5z1qFonhU2MRTDvH0hDQCRo4kI9R45baCp4HrjXqWIU885DoWnBM2
	 oKZE65JAc2tnw==
Date: Thu, 17 Dec 2026 20:27:18 +0000
From: Conor Dooley <conor@kernel.org>
To: Minase Ray <nemu1.2500.o.o@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt7981: Fix names of
 wm_aice groups
Message-ID: <20261217-showpiece-shakable-373f085fe053@spud>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
 <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kXiFIc42gUd1NjGA"
Content-Disposition: inline
In-Reply-To: <20261217-mt7981-wm-aice-v1-1-f98ec6b99943@gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--kXiFIc42gUd1NjGA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--kXiFIc42gUd1NjGA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRFpgAKCRB4tDGHoIJi
0oOaAQCopjE3Z/XnRi1UVpBvv/qMyhBj0UkaorDA/8x0KHHe4QEAkr3aUUzgjeCt
/4iQA83NaRFUR1CsK+1Nfc1ISUFc1wY=
=8Ouo
-----END PGP SIGNATURE-----

--kXiFIc42gUd1NjGA--

