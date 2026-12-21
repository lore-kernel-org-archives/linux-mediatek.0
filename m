Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEE0606A687
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 20:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BRgLdm4L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcqqKUvF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3wV+jD4/OA0rw0OcPmCvVC52veP0Z96c2MPNzt6gg14=; b=BRgLdm4L8lvDP95o+yXj2mTnjR
	7bpQ+z9n7CNGlkj8UHaotFUVGMcUzU8UxJlStyj36OYEW39QfrWLKDQxxyTkgL9mA0imMFR0daMxN
	v/kRTxFvlt/G4VyJnR8VNFlOP8GuFA7VcH244I0+xwaLSUqEEbKIY8/iIQHtqqB+MwqB9IvymFKuu
	Tzd7eu6eENIy4kRi6qpbbSGgVhvTdF07sLXvpVk3vcPdngEo08dhYAcxC8cdW3aW1OhQEO+SmZEi3
	h0bxTtoxqO97Gw6vt/rikZORj4tOyNM4XXPUyqAisylbsVRHTIg8frHtL7ImG2RsfZglSNpRf1QJH
	7JjqEuiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjti-00000009BDV-1PYW;
	Mon, 21 Dec 2026 20:22:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjtg-00000009BCk-3Gbv;
	Mon, 21 Dec 2026 20:22:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2E15360E60;
	Mon, 21 Dec 2026 20:22:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7A221F000D9;
	Mon, 21 Dec 2026 20:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884535;
	bh=3wV+jD4/OA0rw0OcPmCvVC52veP0Z96c2MPNzt6gg14=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kcqqKUvFioBqTxwy4r2uLXm22ko+ej8w+wvjdasXOzbmJTP+h/l5mkxm8+fdWJb6I
	 66tTXac+vDWebau1YZPpWtVJ1XTNYG/xcL9/hdBL1pPoM3rd133C10yNUUPLFLhyEd
	 NESgznvgDtfiNwgjf5K8anfcK4aNhlxj3eb8RM79fRxTt5mmgpdOdXEC/kmmWjXB5W
	 4FabcF8KtEaGN3PwI0XcYDXRKuGA6VmduHEQFfx+wTRK3ionEUwTWyOa+iS7KcRjrM
	 22yB7EbUiRU8183aKlziDIFn0hHgmS3eHagHlTIBZ9LFIlzwnZWOCTZEdeRh/UCrtz
	 Z0UoiB4tN2SDg==
Date: Mon, 21 Dec 2026 20:22:10 +0000
From: Conor Dooley <conor@kernel.org>
To: rva333@protonmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: add
 mt6768
Message-ID: <20261221-water-external-01e7a3b84df7@spud>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
 <20261219-6768-adc-v1-2-6f05e5eb6d37@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pGLN+oSS05qOrjUc"
Content-Disposition: inline
In-Reply-To: <20261219-6768-adc-v1-2-6f05e5eb6d37@protonmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--pGLN+oSS05qOrjUc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--pGLN+oSS05qOrjUc
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymKcgAKCRB4tDGHoIJi
0on8AP9f7gh34moOjDjgSO/7Q9GnwP+fgq+173Kk1mCSRJ3GUAD8DcFqTqhwCjhG
YaNxEOVzc5J2sWrgfHiDJ2JmOnYCxwE=
=PC/r
-----END PGP SIGNATURE-----

--pGLN+oSS05qOrjUc--

