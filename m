Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97EA606A339
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 07:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dFCBI+SO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr3wbQwW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b2Szok9+yzhXBRZtTfSNzRveboTkFueb0JJ6Qhi7A+E=; b=dFCBI+SOlJBSowA6S5V8n9v7bg
	Cd49/UeX32KKau6YSiKmmuI5oMFwyRLmkLydXbp/Fdsfha5I8lJJ4TN5LERUOJxjPfZfyIfbXvidT
	kOdUv61IeJvMBwoUzlyRrFKn+x496rWuketopxwqdAWwSM8qOTdiJ3t1Ic5LcKWJQ9+EVEc6IcnnO
	Se4GFHnteT3ZdkNvbWwQtdjrDtO743JHlZOqaQ39Ktdk8n+ObOQzs0ADSoiPKoecL08sOsY3bUqAG
	jLsRhNJIxSgNq0o7jFkegt6aPs5wBu/MkIjKpEryLglML5d25o6DTtm77YoehPUBGE6riOg4DjX0i
	WSIfFkwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBrx-0000000B2qd-2lRt;
	Wed, 09 Dec 2026 07:13:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBrj-0000000B2of-0zYG;
	Wed, 09 Dec 2026 07:13:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B59A6061F;
	Wed,  9 Dec 2026 07:13:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09021F00936;
	Wed,  9 Dec 2026 07:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800405;
	bh=b2Szok9+yzhXBRZtTfSNzRveboTkFueb0JJ6Qhi7A+E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nr3wbQwWzLkEOBUwoYHeDCrYgFR/HS/ba5uHhQmNZc1zumNfrTQhlf9qkgDoyCbSh
	 UvgVu8Rw7evRxq+WXLjitWLRv0vl4CtjwNpZ6Y/1j9SUDKJXf3sdGMtdjxCIhhrNSZ
	 64/4B4JCb2fuG+bCGm5yNJHZ76hZ+LLHSDY856IsQyuOMl3NJq1vrXfeEHeQe3OMAh
	 lGfOsOJ+IHn2tHljvhJX7yFpCOLd2/Mt8LBBZLjbFq8ziMPjfTJtqPj287nH6CRTQo
	 mX4z9Nsii/HdyZCk3Pyz1cAg0qyykaaArhSxMI6XU/LT2RGaBqHxILrli3Jm+ffIc3
	 rCwTg6EKjfUzA==
Date: Wed, 9 Dec 2026 08:13:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Ajay Neeli <ajay.neeli@amd.com>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Christian Marangi <ansuelsmth@gmail.com>, 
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
	Thomas Richard <thomas.richard@bootlin.com>, Jochen Friedrich <jochen@scram.de>, 
	Bartosz Golaszewski <brgl@kernel.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Nirujogi Pratap <pratap.nirujogi@amd.com>, Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, 
	Stefan Roese <sr@denx.de>, Matthias Brugger <matthias.bgg@gmail.com>, 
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
	Heiko Stuebner <heiko@sntech.de>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, Alain Volmat <alain.volmat@foss.st.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <20261209-great-bald-dugong-2e9cdb@quoll>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:46:35PM +0100, Andy Shevchenko wrote:
> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
> 
> While at it, replace the kernel.h with units.h.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com> # s3c2410

Best regards,
Krzysztof


