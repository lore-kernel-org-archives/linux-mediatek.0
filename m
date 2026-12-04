Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD829606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 11:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ugk2GelH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IwGU1xNw;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=W7TvpYn0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4uU2Xc4JwXq7XbXwS75KqSBCnRkpHRpM2NEtBTGDc/o=; b=Ugk2GelHLo0oJh
	Udq/tG30HkITPELE9pQ30r2HqlyO8H2snLHBJTMxR3TMgORVGAXX1vG3HlejDVmmkZfhhL4JobL0C
	fCHpSmNDMLCBv8pX7hPnyY4ePUgF3IsoLmbgpP682wObSF4Hw5Qa81BXfydzsM6h01ABAJ0AUXVTr
	r5dZNeYgndD3JdYFUh9/v24+V5B6+IhpcQw2oRsm4En5/jCFJ/BZkLC/5F3e7RNIAChi2/plZRKCN
	oopLaqP69VF1gaMP8ClIoXA4UC1mIubUdyJ4/TnTKzd1qiDO14opEs976ijoDQYkgrXAC9FY+DA49
	Q5H7CYKuGDEFuxTJdvjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRrG-00000000BON-1lFH;
	Fri, 04 Dec 2026 11:53:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRoD-00000000Avs-1Uo6;
	Fri, 04 Dec 2026 11:52:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:To:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=4uU2Xc4JwXq7XbXwS75KqSBCnRkpHRpM2NEtBTGDc/o=; b=IwGU1xNwFJzBsqTmyV48nOL2Gf
	q6xhoslC4IhByS2MLVfmt4hKdm9ZiRieTIN3bHkKRQLl+2x39xKHAR4Y2CyAgzkvAJ+fLIxmvNef8
	r5ERgH+DIl/fv21j9hcyjxmuwz+pOdHaEkoieK//I3b8DwL+lHKKR19l+ICNEPGY58rxGiA5QiQui
	YdlTxDFRx1AXCgze+Uy3YhsyTEmQ43G7yiO7cEOg1s+Z+e69ByM3r0OqGast6HHjoJw3EeEzZTKEF
	ojmJKFNLkzXgk6vvVTdc9evrWRaLIruTRLmSP0dAhaSBznPecHEtj5F9BcZekBD1yfxS3bawpw93z
	q/P2Sl3g==;
Received: from mail-4322.protonmail.ch ([185.70.43.22])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRoA-0000000ELnr-1Mti;
	Fri, 04 Dec 2026 11:50:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796385024; x=1796644224;
	bh=4uU2Xc4JwXq7XbXwS75KqSBCnRkpHRpM2NEtBTGDc/o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=W7TvpYn0KmOEXPbeyswN2Iskeauxt+Xi8hDQeXpFMzD6xqOkmcIg06ttqMZYz582Q
	 VDDhxns0eHaB+WxlS3nf3MPieE0qgW0rebSzLAzizTDiiBIXQm9tp0ezyLH+DYmfQe
	 RlzAFH1lslAktUHg7jiD882eaEgWxvPuhGOOoL6EFyaIXHa2xgy/Iw+szE2Wo4Bq/3
	 8Ofp7S6s8GrvTkZNkyDcouysk4kIfV5luzUEuRq+lGxOeIwyg676Rw4jPJGH5al6PY
	 dD36+85ySDG8dVVVRhrjN5uZvzre2r844B52vZyTHuXCkb+JaHY2iz12gD8MudKHn/
	 MpB2i6oDyFU/Q==
Date: Fri, 04 Dec 2026 11:50:18 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] thermal/drivers/mediatek: Add support for setting sampling mode per SoC
Message-ID: <4wTi9K04fnCrhDgrfFSk4ukt2BrKBvZqptwSbD0tb_-fwwBdCOU6AW5ZZtTTHleOM6dmRM1OQurmQqgWNtVjcHuwe4mIEB-Tp8V9DsAVaWA=@protonmail.com>
In-Reply-To: <20261203-mt6797-thermal-support-v1-2-19595fe11814@protonmail.ch>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch> <20261203-mt6797-thermal-support-v1-2-19595fe11814@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 250bbaa41cc61e6827d7d79efa8ad2234fbb3715
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_115034_405522_5D07F562 
X-CRM114-Status: UNSURE (   9.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 3rd, 2026 at 2:03 PM, Ben Grisdale via B4 Relay <devn=
ull+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> The auxadc thermal controllers on MediaTek SoCs support hardware
> sampling, controlled via the TEMP_MSRCTL0 register.
>=20
> The sensors on some SoCs may suffer from a certain amount of
> jitter between readings. To mitigate this, especially on mobile
> SoCs, MediaTek usually enables this sampling functionality [1].
>=20
> Add a new member msr_sample to the compatible data for configuring
> this on a per-SoC basis. No functional change intended for existing
> SoCs as the default remains 0.
>=20
> Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/medi=
atek/thermal/mt6797/src/mtk_tc.c#L898 [1]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

This makes thermal reporting more stable on the mt6797.

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)

