Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D867C606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 20:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AiWKoFjQ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CdcE/YuD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=; b=AiWKoFjQJpSpq/sKDhoBDjU4ij
	vktfKXEtMbBDl9A+n1fLOYv2mkHU6uN7hhjCmJA0nv9oJahd0ySPfa/SvfJKaPQkSBT0Fgg2Pc6i/
	y0ewiCJTcbm08bTwLGgLdbD4SIDr61THEopiYRk+FtR7a4HiMLfA8Bbjg/mcZE6kOg8/Ri4fRvTJb
	kVpvt5f67GhrH+pTyl0hHwY3ioWkUq4802gvMxTPJYTkdOsdby+VsAzV286ZzLtJKCVJy9dHJiX5g
	OmSAYV7yKOeLESoowXmhPo57smv8YL0/7uqpgfFfmuYmKLKwWxQl2ZCBX48HYXYrJE059C8IoGZMR
	lzO0fUCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCji-00000008qyM-1pVV;
	Mon, 14 Dec 2026 20:33:30 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCjf-00000008qxc-3xkn
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 20:33:29 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4884f8f.1
        for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=CdcE/YuDuA9obG6Or2RqXv8CnErw2dgQFG3hDRnuh+3equ65aPR6W4ig6ZzxpLyOsH
         CWpO6BoZfxcKtquKwmq9kWvw7RVBowuNb3OqLRrYJjycCyftsn3laxZYXvlVyuszcj5p
         fqbNKUvj5Pd18OFzqKfIr6RGz5N1mIg8MdWjGIYQiOaHyNGU8RPsBWCbEnOhmrV/oIo7
         j3yw6ZXzU8OPN3fa5+xn+m69VJfMwBqU9WRjAbyXamG2tLF7bQpDjR5T40naJITBb5nf
         iOvQPk3E/zdyV1Hv3Y7D3r++jSN7kHoVVR0Klb40GL9wUd4iyt2cZCDRXuoQR4IAs2gA
         mNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=t3oo9eJmjWw4E3PTbfiS4Si/1Sdk1LEx01BTI6jRg4NtGsbr36KLe0FaKOKIEybTqv
         QIVWoTJ7BHZYpvIsJnYYsVYL//rKZLWj1RxcsT8t9fdJ9RwlUkhyIXK9uJUqrpgwF/Cq
         965Ebo9xMBttUUKdjheNJIWgwjvBkPJb2kHqf6iFZxJdQKDB/Kr9l+5WJVCK5LSEC5Mp
         eLWR8fbE5QISPjm1+Z++OWHDZHbZMsyvCm903WLgoJ9hrZLMI5tYJKLWFreWxfMCHeDr
         pUQWkJlk7GC1HlxpiBRGekAw2XwOy4JoFRY/um+2a5BKBmnkR8hpoULhECWPuKCSU74a
         CvxQ==
X-Forwarded-Encrypted: i=1; AL+hErGwwfJ9H7Z4K5WISxxpMiv7VOkDFYdy2Bz6iniAH+19nBXF6WjvMq3dbL/0m/H2lcV0Y/UBMEFSTVQmvUhaoQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHmJVU/wsE9ar59KoBVZS8SVhjHCME85QcFr1OBtK/YHfH4MKGM
	0BsVItFerNBawGqDkaj7Y8txyVlqs7PVrV3ZiosnUlcWdXzo38sphOP3WynDTlwavZE=
X-Gm-Gg: AZFdTZecgYdZN0/3XdiqI4xe7YPTXMqAaxaiHEkGLx7Mlen0JmXH8TwGGMroziuIHG6
	/mCGS2hG6lEJKIxRmFCCoJWU/4YMqpawLIt61PBhcje4Gh8H9csfzlWkd61N6mbAbyMaIbhXhba
	PG2/lV08VKtNch5UAU4kwUTtM9irkZX38oTWeUL3BWRW3zVP4n8HC56Cu5WpqGvfzwxvQzzpLXc
	1qvXMv79msx8XMaI3viZpQnjpqb0tE/MW95+IMVv4wUKrRIdDrFQ29u8MCuLCaTFrQ2fqi9KVTk
	hFDcEzxU31i/8yWRBumrt5CHV8is1mLP2ve3JIaMjBOmMMaYo8BM1sYsHVsfv0lIc350oE2301a
	gGhE1IkpCIdy+g6BESqiuOnGsz3iYFXtVILQ4Ht8NT/GKg3VnEQC4032K6DhaHIgif9RP3k1Gyl
	Y10hrafJB3zXqsavxsqCNL6FYaUxFswH5DibVg3ZTzoXYZcN9h/dOAeLejGSxy3EWbULAwu3zyu
	Qv0Fxt/5XP9EHZU+OFWOBaHsXK7oZvgdA5GHi0c9/v5sdezA3OvVdpISwle49blKCZsLwy12Qlu
	s+YLPnk18bB4YLMA/zJdv2N0AEO4CQ33ksLf3AkturFeCbcXF2IEFrQ=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_123327_998768_2C0D3814 
X-CRM114-Status: UNSURE (   9.65  )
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


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--

