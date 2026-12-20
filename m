Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3F3606A32F
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 15:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XWS1Fl63;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VBbBP5if
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TriOyPpNg15wGGjaiEFF+YnSdMpm49haIOe5D75ytNE=; b=XWS1Fl639OAu0S
	hDMowznawtOJ7hfB55jLlBJZ32/Oafzg/tFgcfhDYgAwliBTz3RYATGTL4nuOXqw75kJuC6zzVqyC
	XLwFPAg5C43xXUZv4JvADZkax9d0uTVAUYcrLvuXjJc8AFYr4xQMDPj3Wwy9lLIKofoHzvqgKKGl2
	GiynE7MS1q3lYHVgRRbx5sZnEbtRjFXlbQZPaGSpwDX3HNQcgrWKMtvRFd81qxbMRwJMPyw7r09td
	VM+3p37DJAl3Gvf10I/UTOjS3oJ/s1xUolqV4HK1JaY6fDN8E7L3MBd7w3QKv1pnTmygVStqPxE9q
	Sf0sDjI1HVTJ04bRhAZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIlx-00000006RMd-24lf;
	Sun, 20 Dec 2026 15:24:29 +0000
Received: from mail-244122.protonmail.ch ([109.224.244.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIlu-00000006RL9-00wg
	for linux-mediatek@lists.infradead.org;
	Sun, 20 Dec 2026 15:24:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797780262; x=1798039462;
	bh=TriOyPpNg15wGGjaiEFF+YnSdMpm49haIOe5D75ytNE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VBbBP5ifZwy/KLKFenst5QsUdl4114EXSHC6u3C7fUZVZnrvIYZXqaN1vm6WteOFg
	 fz1B1z3bFuO4zyUR0GpgFNe3OUhSjb0hqQ+F6HVT90XLSxGCZ3GM1yQXDKEcbpsIXd
	 26vN5C7zGC3/eP4PJ0R6oucJTSoo1D/CowwvafI6Oil66kKL/XH2Yqan+HiWeDY/xE
	 AKVLSNMiGgRS+IP6tuKojvV4BlQ5ARrc+pJBotsOGkM1higjMJJUWLvQmlAXrhSBFM
	 3iEr6ZIfOIU6dGV+G83pb/WVev/EPgJlHRQ9khXmWo3Y35ApYaxaLMfhAMyojzv3pR
	 j0pREi42xbjiw==
Date: Sun, 20 Dec 2026 15:24:14 +0000
To: Jonathan Cameron <jic23@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 3/4] iio: adc: mt6577_auxadc: convert driver to modern APIs
Message-ID: <Biipqfs19eKDlLpQe4s04uCltEVR0mt8w7GH4qoFKiE_2dGoxUWCcOPgPgyD_JKYcphoReUy97Prla6bsQHjrHZmgw0Oy8gsOt27Z-gqDbg=@protonmail.com>
In-Reply-To: <20261220151525.30f92d68@jic23-hlaptop>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com> <20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com> <20261220151525.30f92d68@jic23-hlaptop>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ee7bee1ded15fb135bd093757a4c72a67f099191
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_072426_192105_2F3A6C74 
X-CRM114-Status: GOOD (  12.41  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jonathan,

On Sunday, December 20th, 2026 at 5:15 PM, Jonathan Cameron <jic23@kernel.o=
rg> wrote:

> On Sat, 19 Dec 2026 17:04:59 +0200
> Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wro=
te:
>=20
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > This driver already partially uses devm_* APIs, except the mutex, which
> > is initialized with mutex_init() and never destroyed. Replace it with
> > devm_mutex_init for additional debugging features. Also replace manual
> > locking with guard() macro to get rid of goto and return error in-place=
.
> > Finally, replace &pdev->dev boilerplate with local 'dev' variable.
> >
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> There seem to be several different types of change in here.
> Generally for that we would break them up into individual patches with
> one per type of change.
>
> Here that would be one for the guard() usage + refactoring that enables
> and one for the local variable dev.  Fine to role the devm_mutex_init()
> into that second one to reduce churn.

This driver looks pretty small to split refactoring. If you prefer
separate patches anyway, I'll split this into (1) guard() and
(2) devm_mutex_init() + dev variable.

Best regards,
Roman

