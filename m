Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E784C606A331
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 09:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=czSwmRjo;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ppq/fipn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=; b=czSwmRjotEQYMmeJ5SWpSsou6c
	1bjbPKzL6CGTrMZlni83lGZeeL3HM9Y+XtPqgcYnOwJVrQqi/0UiBcG3nG32RcoQqdMs/u+H1cXJ2
	1rOftS4KCU5IP41vLM8rMrANIoT2w3/5kAUiCjlzSHe4OcRfSzVbMuZKHP5iznTT+ntwKZkKafbEf
	uf77dt1XqzE81o9k8MhFrm1GdJP/ajP3LK69IH4DpOd3qUPDeeYL1X6AqAcH5V3epGv/EZ1B1pQs7
	Ws01VGMAidZsc4BLy1GJoi9T7Cnt/SKwd1vs9mnKZr8GZ1NRbg78gkYsNM4XNCgO/BKe+PSxcM1d9
	b9BiR/CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPGi-0000000A5HE-2maz;
	Tue, 15 Dec 2026 09:56:24 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPGg-0000000A5FT-0mFx
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 09:56:24 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so4835975e9.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 01:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797328580; x=1797933380; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
        b=ppq/fipnVlbcrmup77yoGGBlx29zoL8PsL+G4lV4I90lvXluxHmPEWIpoQKK79zle4
         kXmjI3Ml9a1hu5ix/n53gJP7dGnO8b8JzY6tiBjQez66upEV0DV3eD38ZESJota8Rib8
         dLrcacA3h6Wf37ne1PdrkMpyOaZOS4Uqw8MAVhBeqbkVo4+TsS7XZTNS1moxKsSEJRiZ
         CakRqP4+3dRlBwRWUzh0+qw+seXQS1u7/ZmRunmPJJAUTeSl8pCLxIe/uNRYZfOznDzk
         1QokZoth/ymgaMSkNLtqvQQOzcjz3JNYoy3Sk5ftcm0FcLae6xM7pc/obU/rphAZdEnx
         ZFIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328580; x=1797933380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZtLRe86eY/AO55U+HUMNP/0wRxUkPhh8UL+SePyv/0=;
        b=mjzSImLVj3QkAcFvXJKiuZ6GUDJGCusQgBgkYSRIzOzzhpTZMqO0bT03EUfwG3Djs5
         w7oLGtVhbtLVZTY08wwI0JR7nZXkuFsahIJTlAlmLC2S1ZRPRDWhNIQS7pGkB96pLdqI
         nhrGJe6E8c1iqwoagtgaBk/WmFD+a6HWpjSgXf276PUVeuvelD+JcWK2TM0p8WrP2Mkf
         kYEFV+6XrC//DsJcxGHPUKRUdl2DTYkhdT13gJXxbvAmVgE6sbN5EZAiUWafq5zgHXBq
         HVMObg3e3X5PjX4zYgBZlBPt0jy98fMk7UOggRFBaQIHlQ0Jm7WqnTmaJ4qi9RQ6bu4R
         Ut3w==
X-Forwarded-Encrypted: i=1; AL+hErFAVIcg/FERiPhawCcATelCjTKwi1Be76UKpeqBqWaLbQLD2PpOwDyKn5X7Kx+uSju6dqeHJib+gzHqn0x3Yw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/W6ZSGVVWkx0qD6IxS5weAHLxb5JuTdy+kJDeXNuss/A7i9v6r
	uWOkuekrPnuojUGJ9v/DYS2alKC2W+KTzcjubqrgYEqk1X3EBXIMv0KeIJckdePPU6w=
X-Gm-Gg: AZFdTZdWj9DOY1UYu134MZ7WMA+v0NPqpB3QBdbSZajq1BjRlwUNjTJBVv2nmPewSRP
	Qh7CzOrXKwEOt6oqfjOMWp/sYbF+p7rnjXQIBnp2bbYF85IA//Ma4pWAvlu31nJWjgWV9Kxx6hB
	FzIrQcCjqIRQpHJ4LeFlPSLwBKcer6sc3M7ElTbh1ZrhkIMyA3gDdzY6Vf1MUk0qkCujVqFo64p
	NZ1Q6I68eF0swhrvwbSz1r3JkhbQyZGDao0wDb+RGAidwhrnJkLD/jUxV2KP407WWyhZdELLLtO
	oaLegkbV6Y9mAE1a6J6HzONgjDL4L+P453TEFIU4ZK4dWnAJaA7wWTCF3GketE+BkKtMnYKXUnA
	E1BSo1Dks9pAd8+p/K9uXu3iJBqjeFCBED9j19Xzyd970ikxtNEd6Sx8WgvreEGWffguM4qtre1
	9h4mjIiYxBC6Wg3VZqWcprr6WNY0mwFHRIf5tenXFApCwxwoz2J8wjl5PiTyT49j5cCOZL+PCOM
	azp3dPm3owxH2eT7UDGsCpiZcnhZ3W0i7kUIY6y1TJeO2/G0JHbSWg51JdWs1AVx+npLxTSCFgH
	mjyaf+rkCK9+0StOC2c76c8Sf9s5r7TZOw5MBnZXNT7cDzG1rUJOieLs7gCjCdYDHJ4g2Mtz2/l
	wD05wqYChaAY+AercmH6caxD2ugVxx+lUPribqw==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr162845455e9.18.1797328580188;
        Tue, 15 Dec 2026 01:56:20 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm91013855e9.15.2026.12.15.01.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:56:19 -0800 (PST)
Date: Tue, 15 Dec 2026 10:56:17 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
	Mario Limonciello <mario.limonciello@amd.com>, "Mario Limonciello (AMD)" <superm1@kernel.org>, 
	"Yo-Jung Leo Lin (AMD)" <Leo.Lin@amd.com>, Hugo Sales <hugo@hsal.es>, Wentao Liang <vulab@iscas.ac.cn>, 
	Zhigang Luo <Zhigang.Luo@amd.com>, Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	Marcus Folkesson <marcus.folkesson@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	David Lechner <david@lechnology.com>, Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>, 
	Alex Lanzano <lanzano.alex@gmail.com>, LiangCheng Wang <zaq14760@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Dave Airlie <airlied@redhat.com>, 
	Jani Nikula <jani.nikula@intel.com>, Kees Cook <kees+treewide@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
	Linus Walleij <linusw@kernel.org>, Jagan Teki <jagan@amarulasolutions.com>, 
	Iker Pedrosa <ikerpedrosam@gmail.com>, Lyude Paul <lyude@redhat.com>, 
	Danilo Krummrich <dakr@kernel.org>, nouveau@lists.freedesktop.org, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, =?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>, 
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Jocelyn Falempe <jfalempe@redhat.com>, 
	Yongbang Shi <shiyongbang@huawei.com>, Tian Tao <tiantao6@hisilicon.com>, 
	Xinwei Kong <kong.kongxinwei@hisilicon.com>, Sasha Finkelstein <k@chaosmail.tech>, 
	Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, asahi@lists.linux.dev, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
	linux-riscv@lists.infradead.org, etnaviv@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
	intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
	imagination@lists.freedesktop.org, linux-mips@vger.kernel.org, lima@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org, virtualization@lists.linux.dev, 
	spice-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
Message-ID: <ayEMMoFKaPA4fFuW@monoceros>
References: <cover.1795002467.git.ukleinek@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6wmesjc76ke5t6xp"
Content-Disposition: inline
In-Reply-To: <cover.1795002467.git.ukleinek@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_015622_263609_5B288E42 
X-CRM114-Status: GOOD (  24.00  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--6wmesjc76ke5t6xp
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/9] drm: Improvements around device-id arrays
MIME-Version: 1.0

Hello,

On Wed, Nov 18, 2026 at 01:08:07PM +0100, Uwe Kleine-K=F6nig wrote:
> the motivation for this series is the wish to replace .driver_data in
> various *_device_id structs by an anonymous union. See
> https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre=
=2Ecom/
> for the idea behind that and the added benefit.
>=20
> This bases on top of yesterday's next. (Note:
> https://lore.kernel.org/all/cover.1794469153.git.u.kleine-koenig@baylibre=
=2Ecom/
> is also needed for my quest, but this is orthogonal to this series.)
>=20
> I didn't split the patches per driver or maintainer team, and I hope I
> don't need to because that is quite some effort for very little gain.
> I'm happy to provide a stable branch for the unsplit series if desired.
> For that I'd rebase on top of v7.4-rc1 in the hope that there aren't too
> many changes that were introduced after that point that need adaption
> here.
>=20
> All but the last patch is necessary to progress with the quest pointed
> out above. If you consider the last patch churn, that's fine for me,
> just drop it then.
>=20
> I didn't add everyone to Cc: who was emitted by get_maintainer.pl to not
> trigger mail server limits. Even only keeping maintainers and lists was t=
oo
> much.

I got mostly positive feedback for this series, only some concerns about
patch #9 that I don't care about much (the patch, not the concerns) and
which also isn't needed for my quest described above. What is the
maintainer opinion here? Should these go in all together? Or should I
prod the respective submaintainer given that the patches #1 - #8 have no
interdependencies? Would you prefer a pull-request?

The series isn't applicable to next-20261214, due to commit
86808ff9b455 ("drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2").
The conflict is simple to resolve:

diff --cc drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
index 0854c4cf7ebd,bdbe1fe9c879..000000000000
--- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
+++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
@@@ -3145,9 -2924,8 +3145,9 @@@ static const struct of_device_id ili988
  	{ .compatible =3D "wanchanglong,w552946aba", .data =3D &w552946aba_desc =
},
  	{ .compatible =3D "waveshare,7.0-dsi-touch-a", .data =3D &waveshare_7inc=
h_a_desc },
  	{ .compatible =3D "ampire,am8001280g", .data =3D &am8001280g_desc },
 +	{ .compatible =3D "mingjun,mj070bi30ia2", .data =3D &mj070bi30ia2_desc },
- 	{ .compatible =3D "raspberrypi,dsi-5inch", &rpi_5inch_desc },
- 	{ .compatible =3D "raspberrypi,dsi-7inch", &rpi_7inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-5inch", .data =3D &rpi_5inch_desc },
+ 	{ .compatible =3D "raspberrypi,dsi-7inch", .data =3D &rpi_7inch_desc },
  	{ }
  };
  MODULE_DEVICE_TABLE(of, ili9881c_of_match);

Should I resend?

Best regards
Uwe

--6wmesjc76ke5t6xp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshDr8ACgkQj4D7WH0S
/k6dIQf/dqWzmDeji8JGZBvyjBa4oTxO1dVRYHJLIBq2+K71lQ11B3wfKHoSHWLU
89Eop+UNFSjGDW1yJPWMBtPDFDvyrJEZCdGkEbc6ho5rs+LFQz/ouBzgUrhSoBzt
n1fq9qNS6KoGD0M3Q4+9rWm7/io9jmhQM62qEZuBIOugDdoOPPN/GdYDX04VAYMp
NqlV8tBh00aUGjn4++UFXPboedKuk/Lc21fYDBr96+URWiFQn0g4KoUeUU9Qhyfp
m0Es/A21O36hxMxPjL4ihctWe2oiBP1szPl7BEuUhWmFlS441V0nvI/8poJs1auj
Ct9cPMsWIsbZpnCWKv3TSrkkMQhM8g==
=0HY4
-----END PGP SIGNATURE-----

--6wmesjc76ke5t6xp--

