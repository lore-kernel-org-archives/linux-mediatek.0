Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93036606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 10:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UbTBVrD9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=OZfCNXQB;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mFhepcxl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=; b=UbTBVrD9tRjgOWCB/ufijo8jKj
	3lD+XTYzgJw/+SN/9ZZtopkQTgdpdpWKSWE3d2vhhrQDMpp98z+SQqaJg0bsJxT8gA5m+VlfKNtvm
	gpR37DfrzB2BvBpWKBOdRRJ8GdJu9WievUp/17BLKgvpEfjFaEqbcQ6VrfbwNi5y9VrOLha7nUl4s
	qRkp7av8HuqZU6scQvkX0GO2KfgZ7VVKQj7EfwOca5GI2EiOgqrYxJG0xXEon134Pal8qG61uiXqf
	LkxDmwJUvcUzvP5E8gYPnwhTlA/A8kIdvWsMbqKGyxIpCAlhduobW5IdJjO+AsbuhUrAYSlKUY5Mh
	dxFwiikA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEbV-0000000BVZN-0OKy;
	Wed, 09 Dec 2026 10:08:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEan-0000000BVP6-15Fo
	for linux-mediatek@bombadil.infradead.org;
	Wed, 09 Dec 2026 10:08:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=; b=OZfCNXQBhPaC53q5CH3JzUe4hp
	p6bb9oPu5g2eCMJ9fi9ChsWLARmGbBdvBkxRU690nJ969Om9I0GmeKqQ0uLw/hlAUw0RAckFN5MUc
	1YMI/p57S1YaSw2VcQF/FCsd0vk2HestwIY4lFbwn3KmJfV8VKN1N+kAXYQ95zhuODOvVDekK++ZZ
	5xPzKVS9AuK5tyfV0EVnR2wTFHBjb/o073UxJ4taDz9e3S05kPw5hywUZg6+x2bOJKFnf6d80GG4S
	UhUvPhtQJxTzioYQBAX78Be/aRF45mUIQWi3tBQuoPxwnoTLSt2Zn8VLMAkimH0d2yG6I1l+wICfU
	GvHleLkA==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEai-00000000aN3-30Z6
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 10:08:06 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1077317f8f.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 02:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796810882; x=1797415682; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=mFhepcxlQUiGy7zPtXT7i20n+MD6gP1CBA0NfsvAnTbWeSNxtmvbdyfSyd8L+Jerit
         LKWQwNq0HMIEBePk1pNya0ym7gCQ2LbV2lS6yfBw5XazaXirzJNHoHJlUYe3MZHZWv2W
         pPemC4s7CEJJepvEcaOOuoLrK/i4OBlju/7ncNvGercuLXdHB5Bolio9eixbmDEvXrnd
         PI74dHq10DLO3kJoDOW8GEVajfyt6nKEEq3A8C5rCl7T1c/Zl9hD6c4dR2AmPhctNdRz
         biZQ/HGVkaJ+HcLool/9g1fVDdtmxtAfK695FCToU3t4L92xvqZhZKdSH2oQ+UjSTizm
         w/zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810882; x=1797415682;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btIE9EzhlZjiD2+0tDsgCBr22o/yUGq5fnCS8ucvfxk=;
        b=l2v37DJzeGx0LDA+tFqN7YlpHO/jZbSs1pVcZt6I/4deD+25XWXAKwhSUVfkRbCbdv
         w+m2bPPgqO0BCbChRmRaYYD0ZRUMIq1GoE/UFcC+Y1voCGXcF5MuzyIPOut16YaeciLt
         7QQ0/L7sC6qjEA6zd4I3kxiwiQ9GHvUh2tHkK+wZt3bZw0VYCURNz0AzSgJksgOywWQN
         NkAD1jyKLgLD8VeWLl6xaX0FPKoJ1d89ffoL+j05T9a/dwIzRbMf69VssE4C3wMHfelm
         CQsCsEK3H2OjItSGJDEpCh/kBFnQYeLCgH9crvZj5lCkYTYXTlrioil8cPaGgTMJPbmR
         lqlQ==
X-Forwarded-Encrypted: i=1; AL+hErEp0QdViwgr4LxgiMrvWwtpQm9nVxGXYv0hpCMk7sGaO6On6jShgUlQToozsBdGHkiWCWQxACebkgQmXa8ANw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFBWNY83aQDbKSFo/pcY7tSO+Ypr0pG7+4xhFGsONrbTV5exDBN
	XTultrB75RDSSmewrTOqAZ+ykAyNAxg1y+SRxvGtG28aQidOSEVHy60HbJBCt2PJqTQ=
X-Gm-Gg: AZFdTZcQj1iX/aUy1RYsrVoLj/Eg+hMwYfpMUoILAQxg8HpRi68kjy7bHvKEagYM9ay
	HETaaaJSlM6fiS088aSBzNwhdFSGtkGkfuPXXdtAvVYn+Bk++62hN3B2VmeCU2ZEBiaHMaRRz+h
	QB7BITZEWwSOWAsS4Y6+KeRnoTDca5St7/1v7pFeeSKKwialKlpen+8Lk3pb+8DXcNo+zAD5DMK
	yrZMrd43+m4MA9zZ3AP497/capm9Pw0XHhmLiQGKJp13B++BDuFpOr59Rp67Xp3UFSMbygoUiye
	araupGhDd7A5dcOX23/YEV+g50HoEPF5ZYHYb64WiZNwgxLWqEK0o9siWFT7cb6WtPDrjj+HJ/e
	d8W0gz88zTpElUX4Ch3onVHGhAUweL9ucZ/mfDCSldj3L8ipg66EBlCpTjLmv4H2WKkmuEXeYVq
	CpDqxHZbZLdJaAlJ3bJNtYbayGoSapjeC5iexCoG4T/kupuzXkRDKf0ko9sg6Ujo0sNmGYa/9+7
	nxQh6JEPYsR/k3rQ6ZTP/9BXPjxE6/Kt2EFYT0mu9T9d+dFvyPwCxYlk2NAqGOUOsVCzseMjH38
	gBbJdIXHV06uPGlgVRaIbjn/qigQ+6V23TjPZtmiU6xKSVDTwd79U8dYJi6e02fp7CBiLnINkTP
	9pBlcBcOfVg0GRhCnTSvWRaYGVuSUhiSaYLO+
X-Received: by 2002:a05:6000:4310:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4e04622ee80mr3892853f8f.7.1796810882456;
        Wed, 09 Dec 2026 02:08:02 -0800 (PST)
Received: from localhost (p200300f65f125a08a4473fdbf8a76269.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:a447:3fdb:f8a7:6269])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5a54sm5423872f8f.11.2026.12.09.02.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:08:01 -0800 (PST)
Date: Wed, 9 Dec 2026 11:07:59 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Christian Marangi <ansuelsmth@gmail.com>, 
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Abdurrahman Hussain <abdurrahman@nexthop.ai>, 
	linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, imx@lists.linux.dev, openbmc@lists.ozlabs.org, 
	linux-omap@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Michal Simek <michal.simek@amd.com>, 
	Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, 
	Tony Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>, 
	Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <axkmC28zw2eCITcj@monoceros>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
 <179673403185.1250497.15124791351020476700.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sf6oh6uusqbf3gh7"
Content-Disposition: inline
In-Reply-To: <179673403185.1250497.15124791351020476700.b4-review@b4>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_100805_189885_1BC4D777 
X-CRM114-Status: GOOD (  16.53  )
X-Spam-Score: -0.2 (/)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--sf6oh6uusqbf3gh7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
MIME-Version: 1.0

Hello Thomas,

On Tue, Dec 08, 2026 at 01:47:11PM +0100, Thomas Richard (congatec GmbH) wr=
ote:
> > [stripped 6 lines of commit log]
> >
> > [stripped 99 lines of patch content that is irrelevant to this mail]
> > diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgb=
c.c
> > index 164be9b99eb3..5f599637275d 100644
> > --- a/drivers/i2c/busses/i2c-cgbc.c
> > +++ b/drivers/i2c/busses/i2c-cgbc.c
> > [stripped 52 lines of changes to i2c-cgbc.c]
> > [stripped another 749 lines of irrelevant patch content
>=20
> Reviewed-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com> =
# i2c-cgbc.c

It's not helpful to keep the complete patch (touching 24 files) just to
add a R-b line for a single file not even near the reviewed file. Please
strip your replies in the future, that saves precious internet bits and
(more importantly) allows all the readers of your reply to quick get
your intention without scrolling through over 800 lines to find your new
content.

If you want keep the diff for i2c-cgbc.c that's fine for me, but the parts
that you don't refer to should definitively get dropped on reply.

Thanks
Uwe

--sf6oh6uusqbf3gh7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZKHwACgkQj4D7WH0S
/k6wSwf/aTVdlNSpxIE4PvB7QCqYtabuM9CWen3AgJg/L6hlyRYzmx3k/sMvDMDW
OQkQu7kXOOuWlZ2JabZ6El0lS8kv39xoBEMWU8MedhHtxOjen2iNWvGwMwdRffOh
2BGyJXvAimDHxgya6RaKn0aY39ktpwJ3is5JnbnpD43BxKtaFkxu+Z5bpv/Z9XvH
bqbK2CnmtNOTXvTep8Poszrw61A4Zzp1kfGKaqimr9VYqd1qlRDqgb40yX6hhNwt
FR5TADfO3QbF3VFPPd/EveYQMyiYrTV4dPmrf1vyT29McKC4XocrGuQxOi+Ocj9t
v6G4tPE+RfHDhn5Peldm+Uys15SyNQ==
=uOCk
-----END PGP SIGNATURE-----

--sf6oh6uusqbf3gh7--

