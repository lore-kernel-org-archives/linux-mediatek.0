Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013E1606A329
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 20:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3sfM/cnS;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=JO+3S0Q/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YWJSJbRfp8z0VQLw7PA20Lhj+ENdXZXvfRqkS7Bam1o=; b=3sfM/cnSCK0xQq
	dqbYodCT2XRjrvNQ2YLPXCDGA7tE+LcoDhCaPwduQEap7MTHONcrWg/i04JKRIGXSxwR92OOt4nbi
	LXei9+mJHk6fYDOf/osbRdcVb1wGVZez5o+l4/lVg2QMRBr4GgsIU7/jzPGcaawgUfIJpBDVx6Ies
	Wwggrdw02BWd1l6mqm06RtL819P/HudkxvF6V3DWDpiwH6Gic92yfqeSPqRkK3ehvTK7lmwZbT3i/
	LyBJOUyntR8OModl6hMl6Xortmur1zlVtHx3gXOLPv221nY2QHIKReJ0J/M+0L9CVcIqkzolTMkfB
	9aOCh62CeGipxSBLvh0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8Ok-00000005pwo-2FyA;
	Mon, 30 Nov 2026 20:54:54 +0000
Received: from mail-10629.protonmail.ch ([79.135.106.29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8Oh-00000005pvs-1Og8
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 20:54:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796072080; x=1796331280;
	bh=YWJSJbRfp8z0VQLw7PA20Lhj+ENdXZXvfRqkS7Bam1o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JO+3S0Q/EUnrmpMqvQvv+DOwtA1kM7XvkQsxxAzQcjoLRgp72OpEyl4H450Dc4oF1
	 wTK/I68Nlrf+t6pLXdGFhxHcgPo8BoCQNXspLi0VD8FYg9s94TR5WaaixlvXKI0brb
	 sAcAhjbKnYD39tQCqwi4ccUo+iZZBlnqpBTcrXwY53zPeSu24UylPM92wmG5zyqfeR
	 AqEQhThoEwhqJzmfsuV/NmDW3a5cahJbG75tQglaPGvyxMzx2hwdoeWEhC+ewAZ0Cx
	 Nr4Bnn28x27297HaoaW5xE5K0AKodJSR1W/Vu1VIqIcJaKfydMcvSJEi2/EndPwEnW
	 MkKdfBwIIZ1vA==
Date: Mon, 30 Nov 2026 20:54:33 +0000
To: Luca Leonardo Scorcia <l.scorcia@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: devnull+rva333.protonmail.com@kernel.org, andrew-ct.chen@mediatek.com, angelogioacchino.delregno@collabora.com, conor+dt@kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org, lala.lin@mediatek.com, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com, robh@kernel.org, srini@kernel.org
Subject: Re: [PATCH v6 3/4] nvmem: mtk-efuse: add CPU speedbin post-processing
Message-ID: <0YQSUvYlZ2tIsw0hevzRE_HpdAnZhwvROER8odrbAbMmzoSs40L2Ys2EQrCbGjoGj56yMS6mvXcu0YKJ0cw9ocmzoFwQjBcmvFdshzvFQNQ=@protonmail.com>
In-Reply-To: <20261130201147.439221-1-l.scorcia@gmail.com>
References: <20261123-6572-nvmem-v6-3-7ba710b15657@protonmail.com> <20261130201147.439221-1-l.scorcia@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: c2078076f376db405ac64e3fbb095ec3626a83e6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_125451_721530_9A39D5AA 
X-CRM114-Status: GOOD (  15.89  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luca,

On Monday, November 30th, 2026 at 10:11 PM, Luca Leonardo Scorcia <l.scorci=
a@gmail.com> wrote:

> Hello, I am interested in this series as I have the same need to identify
> the cpu variant for OPPs on MT8167A/S/D.
>=20
> I have two questions:
>=20
> 1. Is post-processing really needed?

Yes.

> It seems that nvmem cells can use
> the bits property to retrieve only the necessary bits from the cell, e.g.=
:
>=20
>   cpu_speed_bin: cpu-speed-bin@40 {
>     reg =3D <0x40 0x4>;
>     bits =3D <0 2>;
>   };
>
> To me this seems more intuitive than driver-based post-processing and
> is already supported by device tree syntax. I did a quick test and it
> seems to work, but I'm sure there's some step that I'm missing.

I guess you're missing how this links with OPP tables. In short, there's
opp-supported-hw property, which expects a *bitmask*.

Let's assume the mt8167 A/S/D is 0 (the worst), 1 (medium) and 2 (the
best) in the efuse. There's e.g. 16 OPPs, some of them are shared for
worst and medium, and some are exclusive to the best. If we simply take
raw numbers, we can't create a bitmask.

That's why there's post-processing - we apply BIT (so 1 << n) to
the raw number, so we can have opp-supported-hw =3D <0x03> (after
post-processing: BIT(0) and BIT(1) =3D 3) for the shared opp, and
opp-supported-hw =3D <0x04> for best-tier OPP.
(note you can also mix BIT(1) and BIT(2) to exclude the worst speedbin).

> 2. Am I correct in saying that at the moment there is no upstream support
> for nvmem-cells references in the operating-points-v2 OPPs? How do you
> plan to connect your new cpu-speedbin support to OPPs?

There's generic nvmem-cells and nvmem-cell-names =3D "speed_grade" for
device_type =3D "cpu". I've posted series for mediatek-cpufreq driver
support some time ago [1], but it's blocked by this one.

If you want to look at more complex example regarding speedbins
and maybe pick some patches (note they're not very upstream ready),
you can take a look at mt6768 fork [2].

[1] https://lore.kernel.org/linux-mediatek/20260923-6572-cpufreq-v1-1-41f7a=
f6d6d1a@protonmail.com/
[2] https://github.com/mt6768-mainline/linux

Best regards,
Roman

