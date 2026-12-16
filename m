Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBF2606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 16:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nk8rFdSL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mgfeQU4x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=; b=Nk8rFdSLmwOqfe
	wTJGEjmL14QsGK2ZdWS3V9MdU6aUjeU7I6iaMya+HypkjhEddvgQG0jj/aYX5ar/U+OOzmPZGjlID
	cTgViR9DkMliy6FgA49RAddT1nBisOGfH1uN7Ll3V3ymbTzJKD8Yrzt/Y/8uNstGsmBmIiZaimvod
	BeCgFwPJrSIWW/8KCanUc6oiL0h6iAi+nPuumNYtuMEV+IU6a7A8zeGorPyaAd3xkBWjPdGISgC1N
	Mi9X5QM/Pv336FLStMiBc2eBnfntw3PLtNn1gAQaDM2qSOC8QKw0JRlTMOOOomlctD2NB5ucnyi7P
	b+GVwATMhx6MF6y3I4Ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrSH-0000000EGa5-1W97;
	Wed, 16 Dec 2026 16:02:13 +0000
Received: from mail-vk1-xa35.google.com ([2607:f8b0:4864:20::a35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrRr-0000000EGWf-27hK
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 16:02:00 +0000
Received: by mail-vk1-xa35.google.com with SMTP id 71dfb90a1353d-5f0394b923aso1214604e0c.3
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 08:01:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436906; cv=none;
        d=google.com; s=arc-20260327;
        b=dR8G8xY43+UejxKQ/BnrG14HC9QTKn0625YNmk07OP3uxqk68JnZjcXXwNrl8WXQqB
         Rm83idowvejygcXWclA4OS+bbatVuzSmywULbazs6SxTqnEpnN6G1l5W2+amIV3A4We8
         hcCFyLkpZegUsX+RUAVIgfAYGRN7c5jgit3d0lxQ3W/6Ik0Jg1RSZXeE+fTqxmdW3A8C
         NDAQdRtmnCBZZzYdazZgWLfJ2DZOaI+4DqJslvkEY5wZCQfh2FXC21NY+wiggvJ0WcEl
         stolkI14FUxYmZsxwjKjsylJ6qvuWTVUViX9ZS4BncM2f8n2KoG1bKd3SWCPfQBK0qp3
         8LQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        fh=7xZs/VHUple8jwMM8AJjQI0pOZUoUBEKpSHyFavlvmQ=;
        b=NGH1hfUn29DomSKz9P0t74nHI3HynTbox2hfZGv+8vU+kM+OqGhfKRi3nUS75Gr7ID
         NIpSu4zeu2411jWl67ayavRQ6WiDVHHdd4GYa18eibbG1mI4vsj2+L0fJbI9EMYnodvW
         QNFFobV0iDowM0OfEcvG1p3rNJUmZ1dOSRgfuB54v01G7iX6XSwxhuoMyCZ/6TmuXjxr
         Oe4gOEpK/4XpOBf5PgwbZNyhQeFDIfYktIfNlI0KQnv3v4x9GcNAFrI8sukX6XU1XwmS
         iNzkoqFM5T5qxteF0zF3nDlppQvx8ixNTVbOoC3aeouET81tSM4BAGlFXh1L5psCWS3H
         Woxw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436906; x=1798041706; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=mgfeQU4xk9EZQx7tXJWMGyqGsv8qLlPIApgVnprEneEL/4ysf9yi+oZuDCF3xPEwZq
         topQLbd94KB4C3yBEkjW7bajYARyTaIwWqSY0EADynw8pUUXZtuoEsFQe1qPlZ0kbQvg
         TlAV6Pa7WbQFM0m9UwbwCiwcsKx3AZovDsazWyMkhb/jUACPZBZo3SQ+4o1aHpqH5b6K
         cNcmwHlYeZYZm1nW+gK1+LCO/vNN7N1cWRTwjQfv4xwxodu2gq10JQuZVxfKe6miB6Fz
         Hr74G9KaMWCLjZD28kdMJnh7R5zUGpbP9eVx/lN81MFgMNCMTuJLHde+QxvI5DIHhFsQ
         CMGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436906; x=1798041706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fP8DmUcZB4BuKtilkYhEtmodtKPMFOk49bA5rGnQvHw=;
        b=2m06qd1ZJCQKXXN6aDRAu/PWszicSFYPQqqU6GToTeSaiZ6pmGsk0GyM9OHJrRrfIr
         dk9y0ealAriLKG//7/28ue2iBCiwfg6kVLjprFRRuyk2pS5OXq/vgT2ccMoV6jjEPB/0
         6x73WKKozQAkyAI8NYJA2kYPWKPI+qICEalBsv1y00DPdFJv+4LotHyIdJzdAA/9EOms
         xwpc5CxgOocszI9WE4A480wmC0NfJSi138A6czbLUVIlNpS1xc64rNAIco0V+79NhUyf
         3M89yFCP5XDSjrUmgzCUNtLfSMpTjx8Sy70ZDQLhAgeupB5pQKxE4qPOq+Q+Sju5khCh
         cpLw==
X-Forwarded-Encrypted: i=1; AL+hErFelcHQLm6UB77nl6TQlJ4RZL8B6A2xcltKL1nkdMkNL6IpPYk/C0Aw7YJfPtz/dTp9+EGb3QoghTJ3h9kLaA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGtPKfdTksGLrIVJAPjs4CKPU4ZJ+qKQpDEAu4Smnv9rdKELT05
	6ZD+qzBLfSgNf9/gcvzi6eSV9QpowvJ9uRq7zBHxOLzHE1JNDrnGS9n7hMZBcPK4Bir6CFaR6N8
	EdD0s8QB+CcoTUutRqoCkD83gJ4sJwqI=
X-Gm-Gg: AZFdTZd20NJZECoeyDV+TGOz7px+QrVqPx/z3pLvBuusFapHKB7LyuVgqXOGNC+zBLm
	cz4u9emZC8BktqPcbhWSoarHzlLoBhq408YocQ0unsNpPtJSXO4P76CtUG5C9BsZ/AiYmdk/iFZ
	s7a+DVpqaL8hWU2OLnGI/oED3N3BPaiLUw1RLCpYeH+bPD/DdU+wuvmMhfhCaAbRIAFo77KyGeA
	azldKMyncwEocKghkLa67wZXvG+uAoDQ1jaySWr5N9mY2o6GQoOsQx7XDJTW2xRxTK/gqZLKam1
	q2Qe0OCGVfNO/J2237fc7L+G6i7mwEEnTJ6aLNj3n7jjf+8SKo5QWytOI1uTq1hP51/tON7W16B
	+gAHXriJsunijmTeNQEoNi3juQh6gJxURSTbL6VLtV3uXYkUCFLjq87rdOF2bHLp/UqPi3THDfk
	/D6rbOy9ytrx7aJ7s/5GvPrE0FSkCAd+wgdtcsoNv0CNHiscDKc7/HaTksbwIZoyKEj5L6ZoE1k
	5NyJIqUYQGjJWSyxgJRXL+rns8MBXhJVwalR4bsn2OffQrfEH3T
X-Received: by 2002:ac5:c76e:0:b0:5f0:2897:6e96 with SMTP id
 71dfb90a1353d-5f1ab6ad8b0mr1690982e0c.19.1797436904647; Wed, 16 Dec 2026
 08:01:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
In-Reply-To: <2026121609-stinging-audio-9594@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 09:01:33 -0700
X-Gm-Features: Aa3M54qq5IDsMjV5-nj5Mez5-tct7hG5Y5C8uskmpAssi16BHCmswyltIa5GpGs
Message-ID: <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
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
X-CRM114-CacheID: sfid-20261216_080158_529948_A445CCDD 
X-CRM114-Status: GOOD (  25.56  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 5:52=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 10:45:43AM +0200, Andy Shevchenko wrote:
> > On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> > > This series combines eight previously posted 8250 submissions and
> > > applies directly to tty-next.
> > >
> > > Patches 1-5 prevent a reused port from calling the previous driver's
> > > divisor or RX trigger handlers and fix baud rate changes on busy
> > > DesignWare UARTs.
> > >
> > > Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> > > account for dropped input and fall back to PIO if DMA setup fails.
> > >
> > > Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> > > current DMA block, including when the transmit buffer wraps.
> > >
> > > Patch 11 accounts for completed transfers and stops DMA callbacks
> > > from restarting a closing port. Patch 12 lets serial core shut down
> > > OMAP ports on removal so shutdown cannot race the first open.
> > >
> > > Patches 13-15 keep software RS-485 direction changes in sync with
> > > the transmitter across timer expiry, DMA flushes and live changes
> > > to the port configuration.
> > >
> > > Patch 16 blocks late TX starts during shutdown, honors the RS-485
> > > post-send delay and releases the transmit runtime PM reference.
> >
> > It's already like 20 versions of this series and still counting...
> > You need to do something on your side to make sure one of them is
> > kinda stable. Before doing that there is no sense even look into
> > them.
> >
> > FWIW, last 5+ version of the series I just dropped from my mailbox
> > without even looking into them (and yes, I was right to expect more
> > to come).
>
> Yeah, frankly I'm just ignoring these as it seems like nothing is being
> tested locally and they are using us for a CI service for some reason.

I have been testing with local sashiko runs as well, but it doesn't
seem to always match up well with the public version running on the
list, that could be due to different model configurations though.

> Perhaps a LLM gone rogue?

You asked me to combine many of the patches into a single series which
seems to have made the sashiko bot more prone to picking up additional
pre-existing issues in surrounding code. I had kept patches split up before
to narrow the scope of the issues sashiko picks up.

There also seems to have been some change recently which greatly
increased the amount of issues sashiko seems to flag in general so
patches that weren't previously getting flagged all of a sudden started
getting flagged with new issues.

>
> {sigh}
>
> greg k-h

