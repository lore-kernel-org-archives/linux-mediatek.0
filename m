Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF356606A688
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 11:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v0VBhNd1;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z4v7Rbc2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TRSjlG5wKIeoQQqkCigwaFEPApszjByfCFNBshv0H/0=; b=v0VBhNd1Ry+dxn4jtph2Whjtwg
	OxUhDx+5KeRh2Qbgn/JUdsvU1fZWIaLjEZWg8LSFfUqqmM+Njb/Apqmu45WIuW3fAs6JqH8FVQGfM
	rEO/QFMIB+v3T6hg9pej2M2ZhRbAKPiwYSgvS0uWY/sPZBPrAcLtLCL1A1Mc0zdohoULA5L7alPgY
	UmErBVczpPikYoxGHGxi3pfYuT16ih30Q0LtSmO7hd+BnOjEjO4fypRSShzhYcfrDdNN78QC3GaLm
	TYkR+jshudGX2GecdgfFXOSDnKBB29RbL9+0Ud4x/vsCffdSBUlve8/WfglzGXvm7y6yXiREAGM6y
	OLP1mYxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatoU-00000008ttD-2Pq7;
	Tue, 08 Dec 2026 11:56:54 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatoM-00000008tqV-1Ajk;
	Tue, 08 Dec 2026 11:56:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=TRSjlG5wKIeoQQqkCigwaFEPApszjByfCFNBshv0H/0=; b=z4v7Rbc2MgJwbnSo2P1uIF2lal
	pMyAlGAKdnmE6+eX9kFBYkvoOmrqUIfi1scIIAUBHmnmWHaxNIJmMJLXM3hFfxvsFxs1VEbswFf0k
	cXE/BQZI0laem9aXPAck/6dKg1FGBWox7Lbu6RJ34a+FvV4Eu5v0ahB1M1phcbdCpyFOgAdntgn/u
	iqueGvQFSFhXn5Zcb1bdY7oFeWwhLDVWkXBAjlxia6KfFPxEkOau9IS4HqwrdiBHH8ffwMEGc0bPT
	pmkvG3br1diUv8r4+U1iIyDh+ZR20d6kCRW48TAHFuzCnTIw7VLJJOCwIF+jwC/o2S5Cw9AYAtLAx
	N3/SXgCw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Ajay Neeli <ajay.neeli@amd.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZyAoVGhlIENhcGFibGUgSHViKQ==?=
 <u.kleine-koenig@baylibre.com>, Christian Marangi <ansuelsmth@gmail.com>,
 Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>,
 Andi Shyti <andi.shyti@kernel.org>,
 Abdurrahman Hussain <abdurrahman@nexthop.ai>, linux-i2c@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, imx@lists.linux.dev,
 openbmc@lists.ozlabs.org, linux-omap@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Michal Simek <michal.simek@amd.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Nirujogi Pratap <pratap.nirujogi@amd.com>, Bin Du <bin.du@amd.com>,
 Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>,
 Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in the
 drivers
Date: Tue, 08 Dec 2026 12:56:25 +0100
Message-ID: <QRLNOIAkTvWMsW6lBlVBew@sntech.de>
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_035647_643437_D1D9C058 
X-CRM114-Status: UNSURE (   8.43  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Montag, 7. Dezember 2026, 18:46:35 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Andy Shevchenko:
> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
>=20
> While at it, replace the kernel.h with units.h.
>=20
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> ---
>  drivers/i2c/busses/i2c-rk3x.c              | 18 ++++++++---------

Reviewed-by: Heiko Stuebner <heiko@sntech.de> #busses/i2c-rk3x.c=20




