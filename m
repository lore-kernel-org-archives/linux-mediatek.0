Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4550A606A32D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 07:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VMV9y6HI;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nW4n+YIK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=; b=VMV9y6HILF7cmplTSMH2kFdR9A
	Bf7e4Opvx6mk6DR5McyTFi5KNkAIwI9M1/wZTeMT3QgbUgVa/A10HjJGVG/x5v9whHBKqj14hMA8m
	ulbu30kZjdmAByTVnEARD3D28z7pD7G4AAtcpyFh22sTs5EfUjHUnEo3KyMr28+p4+CzZ1PNfgl5y
	S5PMi+puq47zWKXeFJKFMl6O+nfgklrsUZOxZE9vIklHlB5bGvHshKBUZ35GCYrtqVLEAAbsx5jZr
	8hcI+TvRGUvWjWDi9fBXr4eMaNqPhTPOFW2QzKenLOJmeFrynHTX1ZXwMp0+VWZBJYBKom7MLMYAj
	hFGNv7eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0pA-00000006ZK6-3yKI;
	Mon, 14 Dec 2026 07:50:20 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0p7-00000006ZIC-02Pp
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 07:50:18 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21317445e9.2
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 23:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234615; x=1797839415; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=nW4n+YIKkVRXIT8f6ATbp0BhMhK5K0/xL0mdRRFJmxt78qs2XNn/qpd2B/f1Gw8tH7
         TA8xRPnbqaV5ljKQKDbSWX1o9KOHvFWfXz1D2DjfePf29n9Xs31Tr4Lb5FKJGJ/CUJnv
         ngbnw+JdPvAJpeQLVlf+sbCr3JZI8kCw9i8GUiAOZS0c4mKl8MGL3ZImZN4NysCPTABE
         e6NpNKJxWZw/7GdGoYb6QhQ89XBCwwY5qcMNvBoQz+6dCZQXKz2SVoGHSfbzespkdgoG
         EkiXx93Teju3M5YE+wHlnyooDXzKt+SFxjFpK/Pwi4Kis6bG8ksRXPRRsy69JteVQ1ny
         tyKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234615; x=1797839415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=JhSYU0FFZOTKhjruF5zrKHibkKxtanFOwlxxvp2/bfttJiyTPjyqTef3mjxcIYfqeg
         +stc/J77jgobWk/qD7ztt+oxPnWlZQYsQnDtQrj+THHdlDl6SxqGmLUhezETt9VnDpEQ
         jIx62B5WJPcMv/o4BarxLeFNRPOd1po3/uqQhtDBRLdZjfpIUP3cXZgiRlxEqRnBuTm9
         Nv6yE9yxk3dtlpu3T1zuyTuobe8a1cwmKh6oC8TWYryzpYTX8+heTznPlTDBmLHyaTWw
         i2yOUjYaiTZSX7jlyc4zKrSsCY/Dx7fvOkHyHHmwoYwwFJW9kvDi9uqRQWeuS7Hg4VaG
         eG2A==
X-Forwarded-Encrypted: i=1; AL+hErG5Lvrcj304PeXW5tnDMwlp3e1nFw2jQRyuN7fxgqIfc7TnS8TtvU7usfU3RhO/5pqS+CusG+mFfCclcytKRA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9BAEtRzWJxncQEMud7mMMWM4cyDydQS7gcLiKhfygrjRL9RvK8
	Pq68YsyNeeO0zSfM1pIniv8pYeljL2bMlWehiaDYVRY3lI1lKu9l1x5USuihzMxS538=
X-Gm-Gg: AZFdTZcxj8qppw1chuFsMsSTsRtAx/T/x+tBrH3o6sjq4A3/15PNhF5xcCmkeakXzxz
	BIU/1DenE7gb0CEdFyoVQYvgPfoEw0kfy95KfhCGCpGIdPppCLbzKJNWTNmw1N5LbT4PYBH+9Yd
	ter/N9uA8v9vL7Q85ASb7uPgMNUwTiRea6iESMqBk/v5ot2BQY7ZxrAScTvVH9lsfcilHDhzz5w
	+v4Y/csQOdnGXm+MPLWe6jK8rXIeIbslUHg0PyNfsKam0Rc4BCbLjIiybzDMWyDDjmSP+kUoLvL
	T4Q3nSIlewMq+zSMoPksFhzSjBMUIbpghOTfSIA44zRvf4n+gkU26nvslA3pY4Ea35OZjMRxyiX
	HhRRgmBJG3aN5NoBu0rsA+S3pOyhB60Z2gP97nrYaEDg7ayA9T6CHJsWAp/dMIEorjUSj1o0QwF
	Xz9dH0wde+fwVA9TMgijMyFH3BvMyYdyBs16fulAVl3GH+FrkojBVYii+Uft1QwOWXn3MrdBAUK
	44401lcWl8xEKjRnoU6V69a72K9+pNMwbL0uA6SKCE4gJMINpMzKXHqDu+hLM47WpYPEqOx8j1B
	9T9KX3cKx/bYMIqucKmDDkKUlR27PAW5a/VmwSg7cSvy9za/+a/WExsEYMNBDRr+6fnf87qG+zy
	C7i/AoL7JLeUeXL9Ez9438ygeOiIm9yLlTSv6iw==
X-Received: by 2002:a05:600c:e548:20b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bc39f8ebdbmr44643465e9.30.1797234614863;
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm247573985e9.14.2026.12.13.23.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Date: Mon, 14 Dec 2026 08:50:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jjian Zhou <Jjian.Zhou@mediatek.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
Message-ID: <ax-feuhKmIGi6P5O@monoceros>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xfzwolfmk46w6trt"
Content-Disposition: inline
In-Reply-To: <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_235017_280193_680B35F3 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--xfzwolfmk46w6trt
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:04:57PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

Same as for your clk series here: Please don't include
<linux/mod_devicetable.h>, <linux/platform_device.h> already gives you
of_device_id.

Best regards
Uwe

--xfzwolfmk46w6trt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn7EACgkQj4D7WH0S
/k6HjQf/QK/RWKTqwSeuEaHulwR1NwhY2yIydR03UjPQ5oUN2+/67KISvMGCCtzt
wBQwjUzzOZ0gJ59zcNwop9nGNiUM2ck5HWcQlpdmoZMf2LFrX22Wf7dYEWhmjbeq
QB8hs2j+rqyfB71YFokQ3TvY1wYs0BzevpBM3LF7kuiY8qEMRUaGZn4dly606nGv
5p/rK9cnjk92Xmu1FpMoIJg+MDXfFS/I8z6wmzwws12QTv46XTrmz5aM5uAwtR2G
PnBtIpQ52B1ri02YnTAzFMci1mdO3G7tJdkYgSYQWb21stvQTWSghGvC3FQ7W63A
lxY1MPSJizcQj2GudrLXqhmmwRVaxw==
=bvda
-----END PGP SIGNATURE-----

--xfzwolfmk46w6trt--

