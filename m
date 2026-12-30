Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9365F606A688
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 19:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qn8JRzXR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3+WHN4u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZvA7oIb1UyoWiUxCHR5j4fRaBbtIyrBQ2C+GvX7mCCg=; b=qn8JRzXRTrsy96
	xeAFIPo0UIxDgz61FJGt1bSSj8xoTs9H/j2KWDoiIUk+lXS+mgecoOIgY4H4XXlwLjZ7G/sEqTC1I
	j64iIk7pL4C2lGDIE69PQVBPAWaDRe194IbQPkNfNzP1atRqZLj/fEu5xW1+DEXdGx2PxJrSuAlum
	3aIzjeqkt+gfNRPFQnZvO8axP3GRselzB8w67iOKfoFMQ7cKKbT6nYPv7tpcqNj1B7fm6zzuyPBoF
	ot7O611LEM6h2qes3b/D4qMHHS21hgxcJ7sgXCte22pAYwH+FkpkkKShQUdN2rTzj5otmrNenoEta
	9gmb7pnKFgie16mbrrXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizAa-00000006H4Z-1CtX;
	Wed, 30 Dec 2026 19:17:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizAY-00000006H4G-49aa;
	Wed, 30 Dec 2026 19:17:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2459760D5D;
	Wed, 30 Dec 2026 19:17:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414D01F000DA;
	Wed, 30 Dec 2026 19:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658225;
	bh=ZvA7oIb1UyoWiUxCHR5j4fRaBbtIyrBQ2C+GvX7mCCg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=A3+WHN4uhYkM8nQNTz7VSnqF/JawUB+98sneOgu2LOXOMgn+9gSkGukxT8liHHYFU
	 Gj6R9fuHS0CZAFgd42Lkb7o/rHeIss+hVrn/c0we+quIcyoNWokn0pFhHEPHjvdCl7
	 PgiN7oLfKYK5k/XqzvhJy+BKFQQyCFBPFuAZ5GPy6xklcA3rg8Q7N+KTDiaq4kXLgf
	 /5xRyAFoXMvlJKgrmm6QpREVcBTv7q7vP+7zfcfeMVKl9ytz3zKzH5okWOyiIA83u9
	 D62/fZGIQSqQ0tAVfBTfg1VV7wRIvGSfEV0cv48DQlf2/k8IjkG7FhpqRYgDSX2jRu
	 HPpZQtgXD2pjA==
Date: Wed, 30 Dec 2026 19:16:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 0/4] iio: adc: mt6577_auxadc: modernize driver, add
 efuse calibration and mt6768
Message-ID: <20261230191654.0ac79769@jic23-hlaptop>
In-Reply-To: <5a862955-f9a3-494f-ae3d-dc9f8f9d41da@collabora.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
	<5a862955-f9a3-494f-ae3d-dc9f8f9d41da@collabora.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 12:18:44 +0100
AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:

> On 12/19/26 16:04, Roman Vivchar via B4 Relay wrote:
> > This patch series refactors mt6577 auxadc driver to use modern kernel
> > APIs like devm_* and guard(). It also adds calibration for mt6765-compatible
> > AuxADCs for better results. While thermal driver already has calibration,
> > it applies only to SoC-wide thermal. MediaTek boards routinely have
> > external board NTCs connected to this ADC. This change helps to provide
> > better thermal reporting on such boards.
> > 
> > Tested on Xiaomi Redmi Note 9 and Realme C3.
> > 
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>  
> 
> The entire series is
> 
> Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Treating my comment on breaking up the modernization as a 'next time consider doing it
in multiple patches' comment. Applied to the testing branch of iio.git.

thanks,

Jonathan

> 
> Thanks!
> 
> > ---
> > Ben Grisdale (2):
> >        dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add support for calibration
> >        iio: adc: mt6577_auxadc: Add efuse calibration support
> > 
> > Roman Vivchar (2):
> >        dt-bindings: iio: adc: mediatek,mt2701-auxadc: add mt6768
> >        iio: adc: mt6577_auxadc: convert driver to modern APIs
> > 
> >   .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml   |  22 ++++-
> >   drivers/iio/adc/mt6577_auxadc.c                    | 110 +++++++++++++++------
> >   2 files changed, 103 insertions(+), 29 deletions(-)
> > ---
> > base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> > change-id: 20261217-6768-adc-fe52a201a959
> > 
> > Best regards,
> > --
> > Roman Vivchar <rva333@protonmail.com>  
> 
> 


