Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894CF606A695
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 07:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=izynkEOS;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k/rzfFhr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=; b=izynkEOSpq5Zwm
	VRfEaNi5hui2lkw/2YemP6CFk9LWlYwSbqUIyRWEqyOIV8+Xhm3nVNk1xI0duTHtmYYGikydhnOtO
	w/PuVYob0Yf8uMdpXfsPiE9MnmXhdvMmAHzinsuo0EgNQPMEBYqh9Y6s4mU3cFKoeb7sNXi5hQ7Of
	Ruy75gv5o++90qh+EklRXj3tFaMdx1RfHw/gguVuIJCVOx+5nSrsKRDUTIvwcfNq+kA7WMpIfpRcs
	Re2O01bTg8OEPUAAu5e69kxAeNwmKs75aA+QwJ4RHX7p5M4YhCO/QUOT75ICDhcw0o8hYPAQATd+Z
	GbokECWpw77Ho1rzp+uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6AU-0000000G00r-17h9;
	Thu, 17 Dec 2026 07:44:50 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6AQ-0000000FzyB-4Bkw
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 07:44:48 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso381411b3a.3
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 23:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493486; x=1798098286; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=k/rzfFhrNx0H0L0iLoEtMNN8mgua6pbpG/v5r0lqNGLSpzrOaDt8wOIqLtDShz/SQT
         ci05GSOR6uWggPDmm4Pr0tL31phPguz6bNI4wRrVCVr1nxQzDzSkXsRsUhnQejB/boBg
         1gzNOkJ1Ap4vW6ihFM508ElFucZ2hMJqYswwQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493486; x=1798098286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=nLxensIkkIgm8HzQv10eDy44V9+0HvpmQLE+8pCxvFpc2JdTg5zaolvUq+ZSPZ3ujh
         hm5xYuPPIlFJZhnIqVNTDXwEYHloU50KAtw9/1b8TSnl63axGRcJdHMLz7xp46idEPVB
         O6jTLGC/wsmPD60/n1u/qnz/iQNZ/pjEIS/f+rTSICilp3en/LRbztUXLKzvmCkLeqXv
         6bjZ96eULRFp8oUPKZh8uig1Zj0G/Q4csuT6ZpFk+Y5Y91zmO0dc3WiutAD26UZG+P3x
         NgBijyhbQj+eHt4UREodjR5h+lPnDrsW3mjeuJk9Apck70CsxQQ1CK43lzaMTu0NGZQH
         z+uw==
X-Forwarded-Encrypted: i=1; AL+hErElxjM574AS9GrsjpqkdaGWuQHWMxScFo/4mk+AKutfQgbGUEBYFKE1+iC3Ug0N/BpWkVkrZq8yiX2kQ9fRpg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHfxyF6IY7mnDt5Ef1TPfscHwxHSSrqkHkTNCKq3Z4Lo45afJDT
	fptK8GVv2i44F6nlU9v4EBdNKZQF4p4myn9w9n7if7NhGzSqEXLLaBrWvPDChx7+jQAvX6r8kDw
	MB5I=
X-Gm-Gg: AZFdTZfIVSRqBt7Y1OJXBVGm+7qLlwjixZxpMbhecFGc1LhWLhO2wFa15BkvkP6TB7v
	4YYJPQ6ZCRctYe/+bYsaPDdk0xRrV7qLJhDDBaMUraBcCc429YWuMooNhtCAuF2FYvwC7sTNkiu
	Ax7X3V6jE5ltXIedFMvDbyxCQsatA0cRnIuMtWuv7ak37pI6Ms9YWDmEFecgr0hDMcCgGlnUM9J
	8YfNk7vgsbgjwCV+Gn2OSgctlC/TdQMQRQK4iELiG4mfGyiyukIR3baiMlOJaBUnO0G2bLfu+t9
	PO60V38PhdvmYMTkTEw/yUjF2g8QqvWxFLkW9saSurf9UwEZ4DxhavoDk/+4Noa4q67titylNRg
	YK2vAPd6NyV5yfX+XY0ePjlOSUE3Zg0Vq9DipFm/CcvJ14QZRoVpOEaAy/rabxOdE8/UsNKxc1F
	yq64oCqzQM7oAF1EEefl1rj92LvI0UjFBxoq4h4bXZIok0cfVE5xUexEiUJxeUutzmYPLTp7y12
	RcaibJjUs5xmS365kcdmAg/G989/BOxp5O8o8qDAqcBcoDXMEURN8Cfr7fQTaDqJ2jWqwr3Nx2z
	pa/5LtDMRjyXeq/wwXrPKBTfcR5iCyai1eQ8JKHpk1IjBxHC8jQmMMnrgQyBkyTKTXrOFca8bDe
	HytYvkZaFxPQCKg==
X-Received: by 2002:a17:90b:1c8e:b0:3b4:a90:7f2e with SMTP id 98e67ed59e1d1-3b96fe68a96mr831309a91.5.1797493485921;
        Wed, 16 Dec 2026 23:44:45 -0800 (PST)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com. [74.125.82.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e30ebcsm5514259a91.1.2026.12.16.23.44.43
        for <linux-mediatek@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:44:45 -0800 (PST)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so1219189eec.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 23:44:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE0nDDsQ+9EKvzbeaZfVxilCL+C2ysmmx9gQFQ9olZLfwhFnZmOQmBEdU1h6WyJL6ehVZ2iq5GGeP6Anq1eyA==@lists.infradead.org
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id
 5a478bee46e88-38a72632852mr1229517eec.28.1797493482450; Wed, 16 Dec 2026
 23:44:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
In-Reply-To: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 17 Dec 2026 15:44:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
X-Gm-Features: Aa3M54qSn26bqxpa9OVXhV6EhLF__TqSiQJW7LhDDdY3EJK99m3dIXllA4ODfco
Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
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
X-CRM114-CacheID: sfid-20261216_234447_037333_611A4A89 
X-CRM114-Status: GOOD (  43.99  )
X-Spam-Score: -3.4 (---)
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

On Thu, Dec 17, 2026 at 1:32=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > > Yeah, frankly I'm just ignoring these as it seems like nothing is b=
eing
> > > > tested locally and they are using us for a CI service for some reas=
on.
> > >
> > > I have been testing with local sashiko runs as well, but it doesn't
> > > seem to always match up well with the public version running on the
> > > list, that could be due to different model configurations though.
> >
> > Perhaps, also due to not good enough testing?
>
> There are currently a very large amount of correctness issues that
> sashiko and other tools flag in this subsystem, fixing them all at the
> same time is obviously not feasible.
>
> I can easily find more bugs that need fixing, the hard part is finding
> a good boundary for scoping fixes so that they are reviewable and
> so that they don't trigger Sashiko for pre-existing issues that should
> be addressed separately.
>
> > > > Perhaps a LLM gone rogue?
> > >
> > > You asked me to combine many of the patches into a single series whic=
h
> > > seems to have made the sashiko bot more prone to picking up additiona=
l
> > > pre-existing issues in surrounding code. I had kept patches split up =
before
> > > to narrow the scope of the issues sashiko picks up.
> >
> > Putting things in a series shouldn't have messed with sashiko, as the
> > underlying issue is still there.
>
> I looked into how Sashiko handles this. While it reviews each patch
> individually, it uses the state of the tree before the entire series
> as its baseline for determining whether an issue is pre-existing. So
> in practice it actually does mess with sashiko in a very significant way
> that's somewhat non-obvious.
>
> Sashiko has some rules to try and prevent flagging pre-existing
> issues but AFAIU when I put patches in a series Sashiko then effectively
> widens the scope of the regression analysis for each individual patch to
> effectively everything the entire series, even when the patches are not
> particularly related. This may not seem like it should be a big differenc=
e
> but in practice it is as Sashiko is so good at identifying bugs.
>
> This widening of the scope is particularly problematic here due to there
> being many pre-existing issues in this subsystem and also many existing
> issues even in other subsystems(i.e DMA subsystem) that then get
> flagged when the regression analysis for each patch is actually being
> done against the changes in the entire series.
>
> > The point is you are "churning" out patches faster than we can review
> > them, which implies that you are not actually testing them and they are
> > being created by a llm, not a person :(
>
> Avoiding this is exactly why I was isolating patches as much as possible
> and not putting many of them in a series originally. It's significantly m=
ore
> difficult to avoid Sashiko related churn when unrelated bug fixes are put
> into a series due to how Sashiko works. It also greatly increases the
> quantity of patches on the mailing list since I'm then re-spinning an ent=
ire
> series even if I'm just fixing one issue in one specific patch.
>
> I actually was the one who added support to Sashiko for b4 dependency
> resolution to make it easier to keep unrelated bug fixes more narrowly
> scoped while still allowing for stacking of further changes that touch co=
de
> which has pre-existing bugs on top of smaller isolated independent fixes.
>
> I don't know why you wanted me to combine the patches here into a series
> when they didn't conflict and were addressing different correctness bugs.
>
> I had carefully designed my original fix scoping and patch splits to isol=
ate
> fixes and make them easier to review, combining them all like you asked
> kind of broke a lot of that.

Just my 2 cents.

I don't think it's a binary choice between "sending 10+ individual
patches" and "grouping them all into a single series". Scattered small
patches are harder to track, while larger series are harder to review.
There can be a balance, for example by grouping them into 3-4 smaller
series where the patches are more closely related, and sending one
series every few days (or even once a week) to avoid flooding people's
inboxes. That also gives some time to fully test each series on real
hardware in between, so maintainers can be more confident the changes
won't break existing devices.

Humans are not LLMs and have smaller context windows and less time.
What we can do is help maintainers review and apply patches more
efficiently. Making their lives easier also means your patches are
more likely to be accepted sooner, which is a win-win.

Regards,
Fei

