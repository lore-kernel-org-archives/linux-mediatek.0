Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2568606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 14:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gYPt/SSz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwQRwpNt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	To:Cc:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5dFWMiBeHja29aNWTrZRCzZH4z9fWDK37sidsbYlGt0=; b=gYPt/SSzX6YH09
	ACkz5KACSv3k0xynhKrC/RwTp1NU49iOTuwDuiob/9GIB8niQ9iTcAlaRJS5Uwz5a63fLUxgPnlZQ
	GoPk0tSZmVHrO/p8xWYvOtoKph/xZ2t0la3MA713deaa1FQMwn6ro2nqOzZo+o4N+m3CXfGtmghoj
	9sp788KSjPCmbOI82a56T/rEDMWKAy4SphfcYuGEFVNOsi6WL5tcqDDROPHg2UmzEI2FD/z47ofD3
	OjWxh48svO5Wxji1BCRfGqMlHfR5wKAz5ACX1qrK3CJJt0/9rT41i1qxCZqeVaGLLWUgTgpe4YXDb
	OQdRZW23cgr3wQEc/JQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1L3-0000000AtIX-2VFc;
	Tue, 22 Dec 2026 14:59:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1L1-0000000AtII-2fEG;
	Tue, 22 Dec 2026 14:59:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3FCE443589;
	Tue, 22 Dec 2026 14:59:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796121F000D9;
	Tue, 22 Dec 2026 14:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951579;
	bh=5dFWMiBeHja29aNWTrZRCzZH4z9fWDK37sidsbYlGt0=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=WwQRwpNtlPP9tJNjqlTQQlEa6hobAXXcqdGG/+2Ql8K1nmlS2C8UqR1rCs/SwTUtZ
	 HcL/Y0QyCeM7KpBEYwa5U2NeHdJW7I8t8fuwiYlURkkxqTrixbphubDp1iG9H15yWF
	 DsaBlrx3LykapcVBCNBj9xnWS3LKkz737CixJZvwz3rHCUxE1E7cKFt7ipG+2ZFJyK
	 8rOfZw2uKbcrlgFRV81caKUNzUr3buEE62koakFZ+QgvGuhG7Nxq8d0i5W484BE6+Q
	 nd+eutz13OBAq6iw/ead/XqHwBksDwOY1miMzCdzEWpP7yJolqAj53dUmh4ZWckA7T
	 PJp+2efCmjK+A==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:59:30 +0100
Message-Id: <DNRCN11S77EA.3TPVIOBTSCFFD@kernel.org>
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Cc: "Ulf Hansson" <ulfh@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Georgi Djakov" <djakov@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Russell
 King" <linux@armlinux.org.uk>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Johan Hovold" <johan@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>,
 "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>,
 "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam"
 <festevam@gmail.com>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, "Krzysztof
 Kozlowski" <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Hans de Goede"
 <johannes.goede@oss.qualcomm.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Saravana Kannan" <saravanak@kernel.org>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <linux-arm-msm@vger.kernel.org>,
 <imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
 <linux-mediatek@lists.infradead.org>, <linux-samsung-soc@vger.kernel.org>,
 "Alexandre Mergnat" <amergnat@baylibre.com>, "Jens Glathe"
 <jens.glathe@oldschoolsolutions.biz>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Xuyang Dong" <dongxuyang@eswincomputing.com>
To: "Brian Masney" <bmasney@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 2:49 AM CET, Brian Masney wrote:
> +void clk_sync_state(struct device *dev)
> +{
> +	__clk_disable_unused(dev);
> +}
> +EXPORT_SYMBOL_GPL(clk_sync_state);

Does this need to be exported? AFAICS it is only used by driver core code.

