Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F107606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 15:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GkXIksqn;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=gmg4XClZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LXKDxs7zLNQd3pFClp3kCEXPgcJ0eY6i52qVvS4CGQM=; b=GkXIksqnDRuGV3
	siO1ZU49daYfDDhGolkV/w9tGhLeYggPWJ/aMnlXZUASb6nO2nZKHKn5lmVVlm+CMeeCNybfcOrPx
	Ihl2oz03w9+NhnMr0uziuskBG+VaVHdNVgeaZQG5g4e+hh/hdP/gk/u9C5BsXWpiPAz0rAAaFTmiQ
	cbXPiE0X7Qhw0mQc9FS3bdG7uU15bnPKhorjTPjXXYuvNIl3cQnJkolplLloN6jQfluiJTd19InUy
	dcXMNipUfEaBjFebPDQSQl9bb1vUq6NYggypsjN5wYt+3AyPZqWXKXvAS4KCWHxWJb3CqhoyiwGI0
	4IJOhKN1y6To0KKBC++A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivuL-000000060EB-0C7w;
	Wed, 30 Dec 2026 15:48:09 +0000
Received: from mail-106120.protonmail.ch ([79.135.106.120])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivuI-000000060DL-1rB1;
	Wed, 30 Dec 2026 15:48:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798645683; x=1798904883;
	bh=LXKDxs7zLNQd3pFClp3kCEXPgcJ0eY6i52qVvS4CGQM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gmg4XClZfMfSlwjBJHDYUcmi91gvLBIZpMvmqT7lmj1EKIygIYDUpGuUeVM9+d4qz
	 bhSGN+qwIMv61zOqrcsgFZQkdBZN1owYkqhfUCf3eZzXHIK/LlsA5905QIVbpdBG4L
	 eUpveFxvCpBVf9bKiXozsW+KStC1skjusk7+o+/5u3WN+f/zyhyX1jpXUwUjypcIs5
	 FhyIdnHjnEtDuHhhaxCYDpWq5STEPCMxzOXrm5keAaMQgWQ/67vbvdijpAD4YdYe82
	 oI4nYKyil1si4vx8YnBNixWOIBme1Yerz5/x8Tdozy/aZNPqEld5qeJkbxSfSoyv1F
	 /ygkT6GrbcgDQ==
Date: Wed, 30 Dec 2026 15:47:55 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, ChiYuan Huang <cy_huang@richtek.com>, Andy Shevchenko <andy.shevchenko@gmail.com>, ChiaEn Wu <chiaen_wu@richtek.com>, mfd@lists.linux.dev, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Message-ID: <4EQNE6RgNIP748DOVLnCMX2k67ws6Ce52yqOsUV2hz3gNpehttSaKCz3seEdfN1HflKJWZj8ekbTvdrewZrbQ5arWOcufSM7DCOcaNfZr4E=@protonmail.com>
In-Reply-To: <20261230151352.19935-1-erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com> <20261230151352.19935-1-erik.inkinen@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: f605aa5cd6b9edbe2b3320a84b02e08dfe71960a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_074806_641511_1AEA20F3 
X-CRM114-Status: GOOD (  20.83  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, December 30th, 2026 at 5:14 PM, Erik Inkinen <erik.inkinen@er=
ikinkinen.fi> wrote:

> Dear Roman,
>=20
> Thank you for reviewing the series. I included the Devicetree
> maintainers and mailing list in Cc. Could you please clarify which
> recipients you would expect in To for the binding patch?

The binding patch has only Lee in the To list, but there are also YAML
schema maintainer and general devicetree maintainers. Please consider
using scripts/get_maintainer.pl or b4.

> > Are you sure the chip is physically present on the board?
>=20
> Yes. On the Volla Phone, register 0x00 at I2C address 0x34 returned
> 0xe6 on five consecutive reads. The upper nibble identifies the MT6370.
> I verified that flash channel 1 drives the rear LED on both phones.
> On the Volla Phone X, I also tried all four indicator outputs. None
> produced any visible light.
>=20
> I should have been clearer about "downstream". I reproduced the probe
> failure on both phones and tested the same driver change as patch 2/2
> on both. The kernels were based on v7.4-rc7 for the Volla Phone and
> next-20261218 for the Volla Phone X, with out-of-tree board support.

Makes sense. That's usually called 'staging tree', while 'downstream'
in the phone context is vendor kernel.

> I tested the standalone series in User-Mode Linux (UML) with a
> simulated I2C adapter. I had no board with indicator LEDs fitted.
>=20
> > Perhaps, add mt6370.dtsi like most PMICs do, include it in your board,
> > [...]
>=20
> I agree that a separate check for each unused function would not scale.
> I tried adding an indicator node with status =3D "disabled" and no LED
> children to both board DTBs. That cleared the missing-indicator error
> with the existing binding.
>=20
> In UML with CONFIG_SYSFS=3Dy, the unmodified MFD core skipped the
> disabled indicator and the flash driver bound successfully.
>=20
> I did find one exception. With CONFIG_SYSFS=3Dn, CONFIG_OF_KOBJ is also
> off, so the kernel drops disabled nodes when unflattening the tree.
> In that configuration the MFD core registered the indicator device
> and the RGB driver failed to probe, just as when the node was absent.
>
> Both phones use CONFIG_SYSFS=3Dy, so a shared mt6370.dtsi with the
> indicator disabled by default looks sufficient for these boards.
>=20
> Would the MFD and Devicetree maintainers prefer the shared .dtsi
> approach, leaving the CONFIG_OF_KOBJ=3Dn case to be addressed separately?

I belive this affects every MFD_CELL_OF then. If I understand correctly,
the indicator driver failure shouldn't prevent other parts of PMIC
working? In any case, hiding the issue in mt6370 doesn't look correct.

I'll leave the final call to the MFD and DT maintainers though.

Best regards,
Roman

