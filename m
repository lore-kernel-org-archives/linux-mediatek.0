Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B568E606A33E
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 18:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3udCzPIp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB5zqFZl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=; b=3udCzPIp4VA5XZ
	ir1s2qG6eTQfHFnoODrjKKZsanLWzy1gs5ZCkbMIFSvVoPxR/jGyi/1RNo3alFRSsMseyYMoNox7o
	86BQOUEypAmigzg1ABHUNW09OPMkYcMzj85ps5Z5SzaRfs1uEcx9DMhVRkrVJZVRQX7hxC+T5TFWD
	lYCh9oo6ntFtWADW06BOuL2XOFMTUL6SbsoczfVDn2jb6h6Z6kxcfwWAktsI1D13gSq7W57r8pnBD
	JCr7vWSrmxOJwIxC803LyBePLzOYiDbwcO+MKZYBPqN+4hp1BSJhDOZnCRokCYkeySIkkEalqlgmk
	+V6rlwEo61kDCEGljZaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtQz-0000000EiQ9-0IoB;
	Wed, 16 Dec 2026 18:09:01 +0000
Received: from mail-ua1-x92c.google.com ([2607:f8b0:4864:20::92c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtQv-0000000EiPL-3pRh
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 18:08:59 +0000
Received: by mail-ua1-x92c.google.com with SMTP id a1e0cc1a2514c-99f22e15866so959827241.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 10:08:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444536; cv=none;
        d=google.com; s=arc-20260327;
        b=p+mR/AzIxMdJhCC6j2nlqPuLTwCP/HmiBtrTDUYsg+r8e5ZGSMw9HtaOxCsrYQJWE+
         /uJ3FGBogAqvnrOEFEgWuf7PSG5I/BX67ocbkZA3Z7fM++MPRQgjtXTIDEgsdgkCQNav
         tPgweD/vcbkIrXDQzLpnzPT6VB+zpjOl370CBNx7/rHz3AseOOvKNdDqX4cbGneN/nCK
         XO7MKG5ZO7cbKN//cyqclqT82byxCVE6X/8fJJrV40e1oKnTeKaAG5f/SZfMwBWDgP99
         aofSH5meLf8ZlrCwK0peWhyl5inGj45wGxH39jF/1By0jnDpuSnXr8Fx0RFx2Q2AdLAp
         ZRQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        fh=UVQaMPoinlVTVCUKkCDCAp9tCARjxKhDHPCv++RDuJk=;
        b=Dwk4Nt+KaBLCwnfm83hjy37NKWJRUiDfCcjv7L+FYCz+5FabbE8uyRc7Bso4mzfSiM
         NiqZPDCC3SSjE5v6Hmw8d8++DW+O8FLegKE8eOfYYxdNA34uM4FeyudSfumD1EEDM99V
         JOLDmTzBfmozwBsqvntXFFRV6gDP7mscFhBwZG2Xua/g83Syj8NtN9IJh5BgOcY7ylko
         HdGXsZq8LDQa3NVMI0E/eWgR7lFTJ80IiyqVcDImDRIVr8J6Zhh6/KO62NfunZbW2ys7
         wm9so6zmBpFDDTjW/BOr2N9WBfR0DCXHQB6XTWA3DtJziUA8Lwr+JexLpqsBRe0lBlQr
         ORsg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444536; x=1798049336; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=dB5zqFZlcqFfkJrHIWtrMlwZz/KMB2ki6YBxf6aUPe+Wc9g52MNdwzyJF+7LE14Cab
         wcJ+O67XrWzC0XlBRABkytb6sXCWDtEsHQBZf/pUwkgZTHMLX5//Mu1cVfgV05BczCeJ
         jpu+9GYK2qOYGiDtPLapyMDF1W0VwFypTmRXr6DrPigqjS4+klqNw3xVvQYoThvcu6Y+
         plJpLmALR5VAQpah2c7HPJ7eSMFMP/QoQeDuJxmsoU0Hyjpy8pQwjrIurGKo27a6S7A1
         OZBZ3sGXuaLlWkSqTfkK2d/OchT6t70bhfb+WDZpZzzdSxM/juCPaxhkqQDsE2MA26Ao
         XWQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444536; x=1798049336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnexwTO7Kt9w7jsw3v3jTo7PiH99BfbpewL/Nz1+OVU=;
        b=2IwWPgBHwBjpJj4MnhXd3OG1JrL5xCbhV2gNN5wz07ID7vBxBvFgNuz4x9Tpr2+N+e
         y9KmU6fwkMH/f+f2clsRnM/m+T/UBCvj681kSLaOFFcrnHgASJSQWXEFni/7Ucflx5BT
         lpL9OK5AG7DfXJqoQrFsNkjLrqn9lK1ujBTVz2VU3AEXMSZlfTyU/bE7dTXyqpwEjC+a
         WbiCRi3naIE6XyVG6YAsas/STMndoKCFldZDlFwT6Ov8TqI/jWvrUNCRp2tiFWf873/y
         iuI9pA2475KCWRSM9XvxQl57uyPfe58Arp4Z709AQrcoC71CoWZ5vCdGh05iXxvIMEuN
         ur5A==
X-Forwarded-Encrypted: i=1; AL+hErH+bF8334naacaKA8K7N0sXrz8vyco9N8eHVO9Nx83+efp2oCvC3185dp2QxQ20ZRDsIqIbMZPIm8asFZiALA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE14Xy5E/N0l3cg6Fy9FfR3PJFnOBKRrPz14Oc+YQLpvU9x/FTH
	pUztcksexfrscUdRSA1rrhkEIO8fOwtoRkd3LHRyT7V3N85xIlVKacqK0V4sLPtl8Pi/e8duF3e
	kVwKySelH2g3I7n4C1zDOVu0t+7h7m+s=
X-Gm-Gg: AZFdTZds6wPbuPB4DEu6R7G5oRCu23mj6ckf6DhpLTDIJZ0KOuSnbLH2H4W99dSOnnW
	D4PLRaognbtceoKraqSkoDvPlhbf9/iymITEn3ZqvKYlSEtcZb2AEOH4ylTQB75sU04a7S/0+wi
	UiF7YNquR7BMQA4z/pugpBkQUzti/pRdfGb0g+xpVfJ2NS608rd21UgXbYRFTz/2ufF1JGDW4il
	K+zVg6CAY6AEgveo6cbsMe4Jd9hUBRnt3rkVAFBLcRnbKnsRPBlL4wnwtHsLqZ3ZZCcFEXhZwmt
	WNhSATSTc3DPFVJxsQusbG1GMUJuw+nvQu6c6b5Og+OuiZMV6/4WlMynb2KCzV1iLrva/F1mhmt
	ZjA3+iwzUEhKxmag/pgrs74mILrDm+EFCYFt32piV31YOJUYxdbsSc4euwDaZWMbILQFx3RrWlE
	3sC4MpPcJA4dUshIQUCdf1t1NZ42i7i2lp29hyD9RDotPiuOCpD2nEycglhBNXLefbzMBpLtgWB
	BIqeHkPpLCid0EA+yP0xdU5lhdx1gm+UZQkGMc4GwjeFaqbPUVsAo+Nq86beMLpENK17phjVpM=
X-Received: by 2002:a05:6122:ec2:b0:5ea:d03c:f0cb with SMTP id
 71dfb90a1353d-5f1ab2f771dmr2393273e0c.0.1797444536185; Wed, 16 Dec 2026
 10:08:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com> <ayJPtwzHK0gRStfQ@ashevche-desk.local>
In-Reply-To: <ayJPtwzHK0gRStfQ@ashevche-desk.local>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 11:08:44 -0700
X-Gm-Features: Aa3M54pWphfkZt5vxP350BBnNE0_cgoucvG488XD5WIxwn3TtEzCb9iECh9RhJw
Message-ID: <CADvTj4qfrLuBYfNFr5TLMKk9WQYuywJZuniFjCEcSA0xTOPMtA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_100857_966744_4B223ED2 
X-CRM114-Status: GOOD (  19.80  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 1:45=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > This series combines eight previously posted 8250 submissions and
> > applies directly to tty-next.
> >
> > Patches 1-5 prevent a reused port from calling the previous driver's
> > divisor or RX trigger handlers and fix baud rate changes on busy
> > DesignWare UARTs.
> >
> > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > account for dropped input and fall back to PIO if DMA setup fails.
> >
> > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > current DMA block, including when the transmit buffer wraps.
> >
> > Patch 11 accounts for completed transfers and stops DMA callbacks
> > from restarting a closing port. Patch 12 lets serial core shut down
> > OMAP ports on removal so shutdown cannot race the first open.
> >
> > Patches 13-15 keep software RS-485 direction changes in sync with
> > the transmitter across timer expiry, DMA flushes and live changes
> > to the port configuration.
> >
> > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > post-send delay and releases the transmit runtime PM reference.
>
> It's already like 20 versions of this series and still counting...

This particular combined series has only had 2 revisions. I think you
might be thinking of a different series of mine that was also 8250
related.

> You need to do something on your side to make sure one of them is
> kinda stable. Before doing that there is no sense even look into
> them.

Yeah, I was trying to do that...but then I was asked to combine them[0]
which kind of broke Sashiko's pre-existing condition analysis. These
original isolated patches were fairly stable before they were combined.

[0] https://lore.kernel.org/all/2026121411-guru-parted-a57f@gregkh/

>
> FWIW, last 5+ version of the series I just dropped from my mailbox
> without even looking into them (and yes, I was right to expect more
> to come).
>
> --
> With Best Regards,
> Andy Shevchenko
>
>

