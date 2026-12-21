Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA4F606A682
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 20:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=acxNOasq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIAhgKQh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7AhxdBZ+6GZ5Qxf0HzKGcIqs4qQwfyAgrvmP5CZcxi4=; b=acxNOasqrZyvglHAwaf+LxOciq
	15fDK7mkO8YUcedhRlxEpVh1fMH0QWGD5410+BVA4TbUx79514u7uciHPvrpzWBslSGpXDp8bB36Q
	LiwdchqqMcljyi8Mn2ujwALqg2CeYrN7OVUbbQtjFr09C6qb1DWR+yqi571izvfKCRir/wg8M84SS
	0deS1ImBFZek8p8j5FrPu2LuFPDxlYp6fW1A5RwUraB/sDXQIt9TGTp1lU93SeCVvFMMT6llf6qhu
	MryAXbJs3veYCtkstfiLMItiD5WDzhhMyYWzFtKqcs4P3DdqmVJLJbn0GCbCMOhX/Er0tj+G/N8KK
	LcmCmiTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjt9-00000009B61-0Xcq;
	Mon, 21 Dec 2026 20:21:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjt7-00000009B5m-3QHN;
	Mon, 21 Dec 2026 20:21:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 28EB2417A0;
	Mon, 21 Dec 2026 20:21:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E676E1F000D9;
	Mon, 21 Dec 2026 20:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884501;
	bh=7AhxdBZ+6GZ5Qxf0HzKGcIqs4qQwfyAgrvmP5CZcxi4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bIAhgKQh8XHYbVkonj0Po77R75/XFPO8irmlnH4pqjp/0US5+8UP4OApHsigjN8eg
	 0NNI6WqpnEk81ZuVcl21fJRxsBRQbn4GzNUY2I05tODfGadxqUo7yRWg183mYd84E/
	 xe6W/YQTV8r3OU/j+QQ4YjClb8Ylhy/J1KPpCi+XTxSIHV8pNCR3QzDBGV5oDxg5Rp
	 BEsHKTy5x+Qo4b6Ox/HdYHTX8mnz1bsmHjFnSD9MwAn6ZA0pPjxcc6tbBmQ2B6qK46
	 qAyeCnz8mymZX/nqPKynJoth4FPdjPPIjMvqNPQxW/4aM2g1NWrrT+M5yz43CWNUYU
	 mICK49RJFTPKg==
Date: Mon, 21 Dec 2026 20:21:35 +0000
From: Conor Dooley <conor@kernel.org>
To: rva333@protonmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 1/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add
 support for calibration
Message-ID: <20261221-skinless-unkempt-19ebe6628e43@spud>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
 <20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="dItpV/PrFtLncQ/9"
Content-Disposition: inline
In-Reply-To: <20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--dItpV/PrFtLncQ/9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--dItpV/PrFtLncQ/9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymKTwAKCRB4tDGHoIJi
0iOdAQC0CPr/Y+rcHRkhpvuQcU5+7s7Fs/SCxgiVCTU9wHmkfAEA1N2XJ8qlKGW3
p89ZYhC8OZuD+Saop4E9ZSVn3t/JOQk=
=IV2/
-----END PGP SIGNATURE-----

--dItpV/PrFtLncQ/9--

