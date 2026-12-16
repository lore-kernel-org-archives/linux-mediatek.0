Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D41606A329
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 16:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OY2TJZ1d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCXh/yQD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hM6RWm/x8uiQVM+09rpbGPlfLH+1teb/Ue+pUdNJHP0=; b=OY2TJZ1dHP5kJfqVYm0quUMh6t
	dGBjrnlZ7uiP5xjGA0D+aha966K/LLB83bsiXSkYf1vtTdRCCmzD5hqRi6TAUYJagFfiojS7R+MHr
	xRw/69NR8kPkFR0NaME1r8fDJGZOpsb2G+LJfiFxJBgkF++OXWoXxRknuV6QHCyoPeAfsejFY6glC
	AOmlZgLAh5NADN5r7/Xn/YTCCoMAWYF8Fj1+TWmH5uoPXtZX2UdH0R87i7x/kN5CUz4WQ8VgHPRZB
	iq3SHqCChBGC8CRdPawedmPPMgyj+371apjIiEceAZye1golm2S3SJJFJTx65uVR87sbK+ufi2HK6
	tn7dY6LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds2a-0000000ESES-26b1;
	Wed, 16 Dec 2026 16:39:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds2Y-0000000ESE7-1imx;
	Wed, 16 Dec 2026 16:39:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 143E641E7D;
	Wed, 16 Dec 2026 16:39:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDDC1F00936;
	Wed, 16 Dec 2026 16:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439181;
	bh=hM6RWm/x8uiQVM+09rpbGPlfLH+1teb/Ue+pUdNJHP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WCXh/yQDVb6PQ4DXtmbBmqOXfOmSm/IKcmtjVGzdRcixQB8tANRSYt3jqUGQ9/KAn
	 aJqN4BPF8LRM0SIoKGIM7+WV/broY6aZDll4744vcXvXkFDkmQwUvYhZdUHza8fv+V
	 b08vUFMewdl1n+F1byodFzfjsFHJjEZBO6HTZg/u+ZtOamXzAqZos6tM+wLx2WGxuM
	 14UQqpXPCCTx7x7EYCygzb+LCor3/PcPvb5FpwIKGeEGCstPyEFVJEOi3R9Lnq4c3g
	 e7ZJudAdqb391s/apxAwQJ46OwMqED9P1aulc+zL1eG64KKa37Vqsz/IhHr4HfcQ+O
	 +ffAimYG+EO9A==
Date: Wed, 16 Dec 2026 16:39:29 +0000
From: Mark Brown <broonie@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: venkat.yadlapati@yahoo.com, Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
Message-ID: <3c3f28b6-5f2c-4fbf-b1aa-f1b034c993df@sirena.org.uk>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
 <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
 <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="U4JuYZuPZ6sVjgbG"
Content-Disposition: inline
In-Reply-To: <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
X-Cookie: Auction:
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--U4JuYZuPZ6sVjgbG
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 01:37:39AM +0900, Akari Tsuyukusa wrote:
> On Thu, Dec 17, 2026 at 1:04=E2=80=AFAM Venkat Yadlapati via B4 Relay

> > +config SND_SOC_MT6983_SOUND
> > +       tristate "ASoC Audio driver for MT6983 boards with TDM speaker =
amplifiers"

> Does the MT6983 sound hardware itself really depend on the MT6338 and TFA=
98xx?
> These are external, board-specific components, and I don't think the
> MT6983 audio hardware block or driver inherently depends on either of the=
m.
> I think the patches for each driver should be sent as separate series,
> and the MT6983 driver should not select SND_SOC_MT6338 and SND_SOC_TFA986=
5.

This *is* a board specific driver.

--U4JuYZuPZ6sVjgbG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsivsAACgkQJNaLcl1U
h9CnyggAgX0FTPXJmQDiYMDnbX62F9CLN7k9e78PQwk5BheHSsQXeNsDgcI7G/YS
5XyRN6jc3H2a110q2OMyC2j5X9kTAmcu4Poi2tk/nXYf/X25Y+lIjjfpXEdh01/8
XuD0yO7OjVm6nlKncl7D1QjzAw1Xem3PKdRNLZn1Uwvh5GOqWCfUY5KHT74EtC4j
yzCVemMZopm7kudrqToxTMEdUD8g0/rnkv7991lctaRn42OsmkpX6mHExMRBPEQ2
6xbajNmIQrH1tsUnPwOwtX/LAwBD4mSntHDSnl5hFnNl3Vukv+JJD8XZQDlvgZvq
42XTQv+BJPTD0IIBznCWIRr1928MHA==
=bWsn
-----END PGP SIGNATURE-----

--U4JuYZuPZ6sVjgbG--

