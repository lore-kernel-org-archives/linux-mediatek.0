Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5C2606A331
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 07:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=shI9YBlW;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LOOndUg+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=; b=shI9YBlWP8RAYki6b3zCQ/b59x
	khZALL4KNjOShYqoFT3vjI6ene1nR5O6fo/eMl4C4I6Bb2yRFEOnoCvFdgiBH+RfvwnXvdhYMnLL2
	zXHomYpqu0AHEKb+mELcE4VcrvtbEpGABQ2eVBjfodcHg6fCTmWP6ymxQodmXauSk7HjtGadjb1+Q
	s9Ooj1M7EpBOXPIIBJN4LPTNqDskBEuoSQrE+axHrupf+UrRmHJM1Gn3SAajKcytx2lolwqhiFDpo
	lDB/C1Ellmkw2mYVsEHuZPLWaUNZas8WXMuZp+eY8PDjfHZF1I9L8a4DCrRcTbycSnMcoAhjwmq6v
	WN7d/yCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0o1-00000006Yw0-17uu;
	Mon, 14 Dec 2026 07:49:09 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0ny-00000006YtM-1Fuk
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 07:49:08 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1748586f8f.1
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 23:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234544; x=1797839344; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=LOOndUg+xXK47rsEwO05ddmpFugycQ4QTUu8fVTKdxUcG+XW9QgrFg5jYMlCl+hNDl
         7rbh/dlYgz2OTTLIZ4DMLaDiGpYE+IzrTC+9qLPwXgU4ixX2fjdXKhN3IrjXQGDh4qyC
         OZmEtF80qjpa1zIhQcGeqWgeo4MyzNTPXVTfC6mGGouyUUcDUqt48eNxDKuP9/HJ5UEu
         ag6pQ+SGxW+oBs556YhSWD1Iytvfd7AxxXYH8qTUcVJ5Ey4Pn/BkvenBz/FlLO9D1Fa9
         Yrh1k+00VQxDqTjLJyaFxiAF/uk0yBBPAt3K5fTjBTLoe5TnAejcRxa4yYlP2I86tQs1
         SExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234544; x=1797839344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=yku8MSdqB1MYaPYdbdsm9W1gxuTsogKGTI/ZH3C3KUVapQ2DtaN9Zf9/+9DP7iQdLo
         ePp6oRQCHifdyC2Yi+vs8oMkk1HpVx0QwefbQtNFLRz9ifwN28SVteOiEt/WYYDhxWVG
         bBAuHHlDmMITK6D2XwqSUyKVvASbwGxneOp6MDkyJWaXV22yI23Wtyck68+Wx0tCYjaI
         BokBHZGhMsi0AE4pznDxVJAItR6OIiPLF/23fzDBHIvAVd0c0w/e2N1MqSt8X1YmdAC7
         GmzklkiGJsS166IDyx3rd1b8uYOTPz1kA+YEb26M2MhnOU7LhAkEkucV4lOLIKIPIoYy
         X0tg==
X-Forwarded-Encrypted: i=1; AL+hErEeikYRpULWooJ0WJ65bBqVy6mQnH22T9woFU6Gu03uJQAF4x5ezat0zLizWC+CvY/C9iX22kaXYQaO7lj7BQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFuEGnkKOQ71YMm0Cm+h8G2s7isaOt98YxB5/UQB/DfjXGhNAPD
	n/tNvsXLr0/agU5Jrf/tcu/N0wiY6YuCIQUExXah+d8Prdwcvvk3/enyMmwvlw70xEY=
X-Gm-Gg: AZFdTZeYI/CkL+heSQadDt+ZVjO6ahNdIYPbB6FQRPmSOTrWjL9OhSxWIjFD1c8Q6Jc
	TAvjU/nh4NoRhX1uU0o3SAi+HHvgf8N7l4Qs8bLcrlxeXjUvDfjVvqMLnkExK/v3OxZUvvwbiQT
	PxL5UY6H9qJ5aWAz6nhcBJfHJXqZ3NBg7BTeWhLTdsItVhprUeyxAZTaDD5PC+jX/6BCzH71uhO
	llSEXFXWwHDzvqKtaxM3t8NQBO1uGrIcBxCS08tLzhX4AV1iYIq1Rs4Qfj4OExec/ROhif7mZBP
	xyPBgHjkFQE4ldcxhutUOmnfG589I9XUZ+mw+K4LKYKRUq8v1CvneqIAYnYLT3WRmhIcAxTXXTs
	5d5pCHX5WQps9LvhfkGK8GF7YJ8+LDCGsre/F3StMiIYlicfX+iVaiV2ABQasyLX8ppOkLhuwz/
	GJ56nZ43xoYQ0i3mu0Z853OPBx3ytCB0hwJW24qjS71rCf2AKHguS6bCOLrbs+G+2gD1pmCHkPg
	hIN2QFTnX+w+sap1Dnmm4yg/r0TRsri9ya2ELnbDnUH8ka7JiLGofe8dQaVnCi5joIC1uhI1aut
	RJy3acdRFyBHlCFbe1HokZaabN9/8vLWb/ZOvavHoy9BpfaTqSn+R+bqIKIZzjVt1FTD4OIyfVv
	kddpgJkjVR9eerelDYiX3W9+FGeFyGOBTLm+Ttw==
X-Received: by 2002:a05:6000:40c8:b0:4e7:4fad:79fe with SMTP id ffacd0b85a97d-4e74fad7d0bmr2582296f8f.1.1797234544163;
        Sun, 13 Dec 2026 23:49:04 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm8193528f8f.28.2026.12.13.23.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:49:03 -0800 (PST)
Date: Mon, 14 Dec 2026 08:49:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Eugen Hristev <ehristev@kernel.org>, Chun-Jie Chen <chun-jie.chen@mediatek.com>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
Message-ID: <ax-fCPykuf7e4RJK@monoceros>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2afcedp45ecf4wqz"
Content-Disposition: inline
In-Reply-To: <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234906_356367_4E71DE44 
X-CRM114-Status: UNSURE (   9.41  )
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


--2afcedp45ecf4wqz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:03:40PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already provides of_device_id (which is the
only *_device_id you're using), so you can just drop
<linux/mod_devicetable.h>. This is needed twice in this patch and also
in patch #2.

Best regards
Uwe

--2afcedp45ecf4wqz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn2oACgkQj4D7WH0S
/k4x1gf/SNq2nflZwi/gYdjGZChIn4yLgY7x0NXisbgMijPkTSSYYMBEd5tZEPTP
pOeYn3ze34fgWSXAI29KoktVEs8P0pVlkbpQMfrmwm72INa7swRbMcqh/GY9xlfI
1q23NXvqskCBA5W+SlVoo+tG/f/4y/l9kbLTyqY4hxAV7B702j6sb8CDpl2LKXOv
Ar/pr4sHJt4zS+oX9KiWfKuyhUwt8vjhDGG9MgFxBeMZbvpvCfqOGv8f8tpHFQOr
enA+FeU3PZuMC5PK/GfL3DudxafZmuVcewfoAxVv/D71gFpkWLM4S5xTkIs8w58a
FEtnvCMJLaHGRB4chduOwcJFuZVBZw==
=F0Hv
-----END PGP SIGNATURE-----

--2afcedp45ecf4wqz--

