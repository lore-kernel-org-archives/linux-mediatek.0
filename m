Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA460606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 10:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YaQtc1y1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYlTaxZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7F0N8ggOHA67I2zuzrcDSuA+SJXtaPxoK/lsz7s7+Q8=; b=YaQtc1y1+L3xx5ls0QLS7s09J5
	Gok1KHrpkrwDTTSBEBFQeBNmjPtyTiC59ezxb/bygyhlIYMJrZd7l2jYmXXmZ89gZxUfw3wbeOMd6
	nLLDZeu5oQPCrLzNgJj5qWR3LZ7yewqc1AAk75GQUJpx+hdDa3OOe+lk3y6eBlUdsdSsxhY6bVqV8
	tHhSQjt2OCed+IBiY1jEJxFMnyqb7ceBSKyWM1KR/ZM/hVygd0b6G2O2oGdNrlL4s2sfIxSrWyIVF
	m1vTX1bR6v2L8lgb+4uWAXDsFOX3XGIPpRN2IEU7ta6FoqCOVC1My84gPZ/rsoN0PuUc5hUihaoZf
	HNctbmUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKnY-00000002uPs-0y6h;
	Sat, 12 Dec 2026 10:57:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKn8-00000002uMS-1j0l;
	Sat, 12 Dec 2026 10:57:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F05E43DFD;
	Sat, 12 Dec 2026 10:57:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD8981F00936;
	Sat, 12 Dec 2026 10:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797073046;
	bh=7F0N8ggOHA67I2zuzrcDSuA+SJXtaPxoK/lsz7s7+Q8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nYlTaxZoQSZP2CtY0p39ZMy47LyMA+JjEH8UUs3r1gPxlGoJewo4oqiGI0pkaNhAj
	 YFVjsypbDjcupjH+9xOtTU0ssqYsGztqvJ88/iQnDj1c9wswluzKsNZSSL1Hmqqkbf
	 uKjGAqxvg1iYnRGMA5xUF+BGMUzB05dY1gSFtJ3TwfAJHh+Pe60zshUF/RXp4ELDUX
	 qpW0+OMd3NiczcN4hMZBpciMisEWlE4QkplCTPUpUWoHyZS8Pqy9/KLdZHSX4ZByXg
	 bu8vebCOGCnUJ2nV09FSQh+WptZd6Xtd2ZVJng7eax+Z50mnWuLqzrta2HrptIGDER
	 Bf5mI/RVZGJlw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id BB1E2378E7FF; Sat, 12 Dec 2026 10:57:15 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:57:15 +0000
From: Mark Brown <broonie@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: lgirdwood@gmail.com, Chen-Yu Tsai <wenst@chromium.org>,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: mt6358: fix MT6366 VDRAM2 vosel_mask
Message-ID: <cdc4f99e-21f4-4f07-8c16-fb84cfb309e7@sirena.org.uk>
References: <20261125234822.94684-1-iasnezhkov@gmail.com>
 <CAGXv+5FgDoHPGcSHqMvGKb1R+2me0_JPr3xq_twbw-n693KNHg@mail.gmail.com>
 <179703760344.238.6076611581715604021@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="VpD7OjMbgt62kjd6"
Content-Disposition: inline
In-Reply-To: <179703760344.238.6076611581715604021@gmail.com>
X-Cookie: snafu = Situation Normal All F%$*ed up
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--VpD7OjMbgt62kjd6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:06:43AM +0900, Ilia Snezhkov wrote:

> Gentle ping on this one-line fix for MT6366 VDRAM2 vosel_mask, which has
> Chen-Yu Tsai's Reviewed-by. Please let me know if anything else is needed.

Please don't send content free pings and please allow a reasonable time
for review.  People get busy, go on holiday, attend conferences and so=20
on so unless there is some reason for urgency (like critical bug fixes)
please allow at least a couple of weeks for review.  If there have been
review comments then people may be waiting for those to be addressed.

Sending content free pings adds to the mail volume (if they are seen at
all) which is often the problem and since they can't be reviewed
directly if something has gone wrong you'll have to resend the patches
anyway, so sending again is generally a better approach though there are
some other maintainers who like them - if in doubt look at how patches
for the subsystem are normally handled.

--VpD7OjMbgt62kjd6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0oiwAKCRAv73Ows9A4
iS5LAQCgd6ofeKtAEeYDn/CraLJWMSmg+02UYCE2fEac+u2BlAEAvUOJq/QX7QpK
YoIS1IXh9iC9MvNEZURUXukrDmU5kQM=
=qrA8
-----END PGP SIGNATURE-----

--VpD7OjMbgt62kjd6--

