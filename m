Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6FB606A322
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 13:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oCz0/YkO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AglCz28l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AVoncKdjcELagHVTEBQFBWATImhfvjD7ekfLkzz6GpE=; b=oCz0/YkOq7az1w
	lGTcv26t8A8srULnij14I7R3R7Bew3eTF9JQNzVJcYDPwdrdHKRb05tZqiCYU/puxDU01JD4jqy3z
	SBudVZbTDEiFcPIh6z6bydYt59xEtuiLLulrP6m1ypwrgcOE2o1BkW9C6/9Vpk9yKyWiePbyYM3SX
	t0g7m7Olff5BuvLI5M/oIcKgSpTFwz5+rgse9ogXJZXEbTGACRLiRH/Y9XtZHzLnWj2u+Q5SoW8n0
	8jNpG7A7ddgKTWXXJLJXKXLUmXF3wrJW3b0TGvnCOY648wsf+6WReMmkNOI0MNrAp2mKro9Rrw9mK
	mH9HQFPVK7xV3+6xbi8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkdQ-0000000Bcmq-1NKD;
	Wed, 02 Dec 2026 13:44:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkdN-0000000Bcli-3nTK;
	Wed, 02 Dec 2026 13:44:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2281D41257;
	Wed,  2 Dec 2026 13:44:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D21D1F00897;
	Wed,  2 Dec 2026 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219072;
	bh=AVoncKdjcELagHVTEBQFBWATImhfvjD7ekfLkzz6GpE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AglCz28lQGYFTszeucy2Mk+ZLo+OA7GkFCMr4PsSG369JPk6gei93BdSPqhpU8+o9
	 7+BwhsJiwtk/EP0yrcTUrSvlYRltrfnXOHr5c1zBAbT0emaGJA1SCxnyGkSNwQwe12
	 2gWk8vfR/9VexQUCP3gwgEOvbHdP9FLxA28QDYN0hCdRcLKM84qaJuAeSW+Pvufqgo
	 GLabQcMNbmRODadEqV2BXumsDbAvlUQyprC9hFDRed5czXxAYv7OWQw9nJiJ1ubfty
	 ez/JOOKkrBNqmdSclqyfyeKmqqjladWN2TaWZwVJlj+v3sYs+ojXKrAxWf4tolbFHx
	 FAHOE/2BzomJw==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 mfd@lists.linux.dev, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-mediatek@lists.infradead.org, Benson Leung <bleung@chromium.org>, 
 Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
 Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>, 
 Michael Hennerich <michael.hennerich@analog.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Marek Vasut <marek.vasut+renesas@gmail.com>, 
 James Ogletree <jogletre@opensource.cirrus.com>, 
 Fred Treven <fred.treven@cirrus.com>, Ben Bright <ben.bright@cirrus.com>, 
 Support Opensource <support.opensource@diasemi.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Samuel Kayode <samkay014@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 patches@opensource.cirrus.com, linux-renesas-soc@vger.kernel.org, 
 linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 imx@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, 
 Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, linux@ew.tq-group.com, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Tim Harvey <tharvey@gateworks.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Sven Peter <sven@kernel.org>, 
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Saravanan Sekar <sravanhome@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 =?utf-8?q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, 
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
 linux-samsung-soc@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 asahi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 Peter Tyser <ptyser@xes-inc.com>
In-Reply-To: <cover.1795431460.git.u.kleine-koenig@baylibre.com>
References: <cover.1795431460.git.u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v5 00/17] mfd: Use named initializers for arrays of
 *_device_data
Message-Id: <179621905524.59988.15018570618278620920.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:44:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 12:17:58 +0100, Uwe Kleine-König wrote:
> there were two conflicting patch series with a similar goal:
> 
>  - v4 of my series:
>    https://lore.kernel.org/cover.1794347059.git.u.kleine-koenig@baylibre.com
> 
>  - Pawel's "mfd: use designated initializers for acpi_device_id"
>    https://lore.kernel.org/all/20261104-acpi-mfd-v2-0-64b9dee3baaf@thegoodpenguin.co.uk/
> 
> [...]

Applied, thanks!

[01/17] mfd: bcm2835-pm: Remove member of struct bcm2835_pm that is only used locally
        https://git.kernel.org/lee/mfd/c/7654ec2d88fe
[02/17] mfd: bcm2835-pm: Drop unused header
        https://git.kernel.org/lee/mfd/c/4fde71ec5b9d
[03/17] mfd: kempld: Simplify device abstraction
        https://git.kernel.org/lee/mfd/c/f7a3792734d9
[04/17] mfd: lp87565: Explicitly set driver data for the generic dt compatible
        https://git.kernel.org/lee/mfd/c/4b57d265d7fc
[05/17] mfd: mt6360: Drop irrelevant __maybe_unused
        https://git.kernel.org/lee/mfd/c/58fd8eab11c3
[06/17] mfd: rt4831: Drop irrelevant __maybe_unused
        https://git.kernel.org/lee/mfd/c/df234b15e6f0
[07/17] mfd: Drop unused assignment of i2c_device_id driver data
        https://git.kernel.org/lee/mfd/c/cfe04a2e3580
[08/17] mfd: Drop unused assignment of platform_device_id driver data
        https://git.kernel.org/lee/mfd/c/5dfd85940708
[09/17] mfd: intel-m10-bmc-pmci: Use named initializers for dfl_device_id array
        https://git.kernel.org/lee/mfd/c/62323dda44be
[10/17] mfd: Use named initializers for arrays of i2c_device_id
        https://git.kernel.org/lee/mfd/c/24341678f6b1
[11/17] mfd: twl6030: Use named initializers for of_device_id
        https://git.kernel.org/lee/mfd/c/a4888eb36e82
[12/17] mfd: Use PCI_DEVICE* macros to initialize pci_device_id arrays
        https://git.kernel.org/lee/mfd/c/966e11d4a361
[13/17] mfd: Use named initializers for platform_device_id array
        https://git.kernel.org/lee/mfd/c/70bd8a4e7abe
[14/17] mfd: Unify style of dmi_system_id arrays
        https://git.kernel.org/lee/mfd/c/61973ca1c10a
[15/17] mfd: Unify style of i2c_device_id arrays
        https://git.kernel.org/lee/mfd/c/9cb6282f94d8
[16/17] mfd: Unify style of of_device_id arrays
        https://git.kernel.org/lee/mfd/c/148373786240
[17/17] mfd: Unify style of pci_device_id arrays
        https://git.kernel.org/lee/mfd/c/ccb0560566e7

--
Lee Jones [李琼斯]


