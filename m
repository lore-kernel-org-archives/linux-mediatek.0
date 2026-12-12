Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7842D606A32E
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 10:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=stp13209;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fse/1HPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JaqlpKox7qjB72XET3aE0qMTystPMWLE2LwVk+v99qo=; b=stp13209fmByXpFt9qRZWJIUEl
	2aHCzOGYRnGqN5K8omZkTP4TK/n1/tR5CAxB0FCnWBWOXlPmOIWoD+Rh0b8ImAktplIUhdmHFB/oj
	lxvtqSUtA4uspd9xVfOnsqVJaUv0L/OeOFCz2fOJQ+LL4QsRq47ZvVxmbnWLnFkEA+f4qtSQgwrbP
	HzKfoTq1XoTgBl7SYelZj2ple7JrJnr1Lyqox3mEyA0+4pmIltOjvriBOwTgwaS7YllyMWcOmQg68
	JBVEdJk1+ZZqwP6Q3wbcUOWVLaZ+RoE13WP8bpNV8Aaxr+50/z5/j3uVnlT2CkwXiWtW99YJstiBs
	oVdbCGZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKmP-00000002uCf-01ey;
	Sat, 12 Dec 2026 10:56:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKmM-00000002uC8-0x0j;
	Sat, 12 Dec 2026 10:56:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A82654182B;
	Sat, 12 Dec 2026 10:56:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535F01F00936;
	Sat, 12 Dec 2026 10:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072997;
	bh=JaqlpKox7qjB72XET3aE0qMTystPMWLE2LwVk+v99qo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fse/1HPtU2rtjzqIv4P5joJjcGwBRDK7eJc1rMMCLfs9W1JigpZWbwazGPSoNVA0t
	 2UsoK14xuMtFxcSZVMWDwwU3d8Of+uyayjN/gZ31zccjQwpoL4o+RpB0IehfE3tuf0
	 NVpHcsQbLN7sJdenh9ji+rQ01A2AXLpfOa/5CliMyiXJH7ILDfub3Nw+1C6vLhEt7H
	 eXa31Y8yGkMYYhR7MpYaNhdO3ShwZP5sJw3yZIfsoCencLxfcQSGrJedRNreG0QMqQ
	 usBZYHOe75iZwIYHJarZ688LUQYKGF7fiuiVbS8I6ac2dpIdLivZHD/oUbnkWaQ3Hf
	 wncIWOwkhqZMQ==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id BC4BB378E7C9; Sat, 12 Dec 2026 10:56:31 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:56:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	leilk.liu@mediatek.com, me@adomerle.pw,
	Roman Vivchar <rva333@protonmail.com>, devicetree@vger.kernel.org,
	linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
Message-ID: <181b79a1-c0ab-47b2-8511-33e65c8ced0e@sirena.org.uk>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
 <20261201-futuristic-complex-koel-37ee1e@quoll>
 <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
 <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
 <179703744063.99178.14380896636830179432@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Vz1t+j1SwNGKf/hc"
Content-Disposition: inline
In-Reply-To: <179703744063.99178.14380896636830179432@gmail.com>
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


--Vz1t+j1SwNGKf/hc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:04:00AM +0900, Ilia Snezhkov wrote:

> Gentle ping on this v4 binding patch. It has collected Krzysztof's
> Acked-by along with Reviewed-by tags from Roman and AngeloGioacchino.
> Please let me know if anything else is needed for spi/for-next.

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

Please quote at least some context from the mail you are replying to so
people can tell what you are talking about.

--Vz1t+j1SwNGKf/hc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0oXwAKCRAv73Ows9A4
ie6dAQCVCV/r+mLxNC9QenR0KgmbbQ0oXbvqB81jtai+Ft5wmwEA6thBRZdtzCvy
q12fmgm9lFWwYfqGXdfeCZAHgOdqLQU=
=NQJa
-----END PGP SIGNATURE-----

--Vz1t+j1SwNGKf/hc--

