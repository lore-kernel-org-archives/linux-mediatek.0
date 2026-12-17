Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076D2606A6B1
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 08:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lO5ZYibt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TEYLi8E1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=; b=lO5ZYibtmUd6wA
	xNfOWQzExq4yQXHUTP8OV0hRw5oQ0YKJlFtNMuswF8t8Z8yi1aMnGwrTm0Q8rK6SIh+/++JE/9zs7
	1MF6KCfnab/1vipFysZaz9zTr7K1eKkRDdYRjGG0YkKVS1rQG500sNPf5qbN8gt6scFrTyqnsZm9H
	pe8P1eyzg1FY+wjvi5lxe26jKQE9N5ZcJ23DRhv+Ju0aCAhC4Mt9vlqgr7wAz9ADxk0T39Sg5NEAi
	6QPey77s603TkawCm0hB/OsMJXv7sIQMtNbet8FB/DMNI5AZhMif54/gA1tITTZiimL8BJQbcMCwk
	is+GdgX0AZGtrK/sK9BA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6zb-0000000G50p-36tE;
	Thu, 17 Dec 2026 08:37:39 +0000
Received: from mail-ua1-x929.google.com ([2607:f8b0:4864:20::929])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6zW-0000000G4z6-2krf
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 08:37:39 +0000
Received: by mail-ua1-x929.google.com with SMTP id a1e0cc1a2514c-99f22e15866so176925241.1
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 00:37:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797496653; cv=none;
        d=google.com; s=arc-20260327;
        b=JO3VcHIbFUf9F6HZmrV13qUiWodd2as6r6Oqg4njK8svV25TFTd9FDKLc/vDk40dIi
         wikti3b8z9ZTmx+7HXbCTgei7EOy82be8fr8EkbvMUArNXQUGPPyTs4hfEd+ZEyM3ejc
         wMsaaAmm0NQJUXViFlhGVEeVLQSa1V+82zkGBkaKECX3KQUevg2VFGrf3mZJZg14t3ys
         q8wGVrnMK3B4nKrWZocAsNO6x4MPZ7+9zmI2FXQv905sEoftkqA0Qb1g4BeHqHH1dznQ
         efRce6bwW0blDuME3yOrFfvWVxg5WpzLi+XIwApLuirgIDUd70L9HruqAIDLUJPvap7J
         xthA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        fh=zPK+SUX3qKy8cRVuu7Y9pNaaYdv2TVSuL5TSTQvw3nc=;
        b=oPQcOrT5gnjyzrBGAHbqWVYrcPQm2RcTi7MVfjmqcratRmh2YZhLrFC8Qvo7HxeU9a
         ooZlydhR7wzApIv/ZuP/ZDubOLgrB9DwVNRetqOt3kgeSfYeOX22JPvc2zF4nATDG5Nk
         F0OXxqdgjT/QuLroi1j656f34631KO7JasX/T/1MlqcDzN9DKomIcSY3KpRdtKmyz//e
         BqPzAGlIWMDXolNO8doWNTWaOV9ch9lPlibEnGiAo8I8+qkKxGmZ0Znf6AoIwkzeR9pv
         lfk4vd7RkT7cFb6r0GGTAtDIXrXeXsHI2XLQtoaJ0p3XocQXKF4pQjHoVg54uXPDOVeO
         irSg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496653; x=1798101453; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        b=TEYLi8E1GL7yMMKhfVoTwi65jfuXpjfKd2UhSeiayyWVn6v+9sICmAUp2cAJ7RBhUq
         aIgIXRwZW4UQvqHtogXEKyI3dvxFOjiZCuoaiA5YYjoWANHpnnKqZulFpELGjwYBzO4l
         bXSue+hEPdV5SVDNEZ0YIkNLVjwyMOfYG7Fmc1XserKNbVPkvemabrvaUpJB4vJH0mg0
         N9fe/3rN99w6k/iTj2YQnbvDbTeOq2MjpUvUwAPOVmmIRq4yNzrgWEdbV321BfqulGmG
         AVVVHURmBM+WhymUY7ybUzV93vXhyhO/hfx9fdVjFJFfu0e/iGPHrwByLjf359HvXL0L
         yCsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496653; x=1798101453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        b=vrc8fVewoN2WGzHIIAkcEAN2i7H4kNl0Xjo5WhJ4RIJUbgW7I71PoIePvxVuc6uyrz
         gLkvIaXt4YpUeIsYa3UjGSzoeOk6qfGHtm1WGTP6oFuYXbGhhdEC4KfDGfLzAkYgLhhA
         +mx3AezyOWKHAWqiW/FlvQQxmXQI12JCDMkQMc8l8bA2GgeiruqFNMhu+tQOFvNcSQtk
         9k3xS8u2osVBTQv1bD6DsPkXRTNRNSH+SlTjNHmLHu3ZlkPu0CMlnA0H59UxM+PuwHgV
         DK5JhWMbTlQdmfVHjhyoYjwZuhxDEBLd62RnJmrbCRcRZ7S8CyftwzCRZ9w/ZkaNQOVl
         HhIg==
X-Forwarded-Encrypted: i=1; AL+hErHWlGyvaXJdMcWPyj/zgr9OwVOPabAfc1Ju9QqNWuJw1ZbQXHkfppnjFJoViFlBBmEpTr+oNarPjKz3nBtdUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEqP7obhKno8pUj6RJdxBIah7QfFqn/MlESh/XtoissekC54krb
	eEggXvbX0BDbrptN5p2D+a8Y5ft3E+lPyTOTALI9COg0CxB/mrLEbWfJ/M5PmTnebqtj4A+EH7x
	mVVCzRGCkFbTTPpvSjkCSQqSeY7KaRSE=
X-Gm-Gg: AZFdTZcxWsnRI1AcsEwpwE6n6EaUfvPK6Wt/m8DH81O7w/fkBD2vPyyRYRG0xV6zI5J
	1lnPJX4+DPPqsWoF/3U0lWyZoNUojy3jor0Xd9/14DTVkIvpfNHAflBbZuTCOOvCrK3fdvDZNyF
	FsxfnB5atDGtMX7RHXbDyvOgz+9sSLrm+1FjSZi2ALANXoV1jv2xgq2k4kN1/Y/3keo2mtj4BKm
	UT4t/AAVKOGmeLhPSnexwfbi53CzPl5nvArt2E+yw4M6B+l/e4ZRZaNZF066FNwCEjiTYArjzc2
	o12DElyiZzfHPqQBo2DjDXmHXAV8FdNwTDQV6B6owauUUJReIQNWNRdV03ZacRaBa7XfSmP/DgN
	NZfQiTaOU71zfNJxOA6a8ECYVaUE7lgh0UEh5xcOr6ZveqT2l+7knukJ9Jw7TSJVmlsGSXqEYoL
	HwAyHrBEbNUVACYgCujSnhBJnrbtILvZiMHZIOtU9Flr+JRwoz37jk46ERP3ppRPK3Jy8f9JN+j
	n46HWd5CVPj/F8dfig7qK1xtD5TVVFDwnpRWuUiA8QNvt1UVtQJ7iMenuc3j2Ei4ajXqIkdXg==
X-Received: by 2002:a05:6102:2926:b0:7cc:94e0:ad23 with SMTP id
 ada2fe7eead31-7dd6c50bc2dmr346882137.31.1797496652975; Thu, 17 Dec 2026
 00:37:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
In-Reply-To: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 01:37:22 -0700
X-Gm-Features: Aa3M54rGrZi6TgV6-Z2l_XPD6OkGPQKvoUhgm854_DErVjG9TeRqzEWaj-twZkE
Message-ID: <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Fei Shao <fshao@chromium.org>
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
X-CRM114-CacheID: sfid-20261217_003734_729820_94425EA3 
X-CRM114-Status: GOOD (  53.92  )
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

On Thu, Dec 17, 2026 at 12:51=E2=80=AFAM Fei Shao <fshao@chromium.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 1:32=E2=80=AFAM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> >
> > On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > > > Yeah, frankly I'm just ignoring these as it seems like nothing is=
 being
> > > > > tested locally and they are using us for a CI service for some re=
ason.
> > > >
> > > > I have been testing with local sashiko runs as well, but it doesn't
> > > > seem to always match up well with the public version running on the
> > > > list, that could be due to different model configurations though.
> > >
> > > Perhaps, also due to not good enough testing?
> >
> > There are currently a very large amount of correctness issues that
> > sashiko and other tools flag in this subsystem, fixing them all at the
> > same time is obviously not feasible.
> >
> > I can easily find more bugs that need fixing, the hard part is finding
> > a good boundary for scoping fixes so that they are reviewable and
> > so that they don't trigger Sashiko for pre-existing issues that should
> > be addressed separately.
> >
> > > > > Perhaps a LLM gone rogue?
> > > >
> > > > You asked me to combine many of the patches into a single series wh=
ich
> > > > seems to have made the sashiko bot more prone to picking up additio=
nal
> > > > pre-existing issues in surrounding code. I had kept patches split u=
p before
> > > > to narrow the scope of the issues sashiko picks up.
> > >
> > > Putting things in a series shouldn't have messed with sashiko, as the
> > > underlying issue is still there.
> >
> > I looked into how Sashiko handles this. While it reviews each patch
> > individually, it uses the state of the tree before the entire series
> > as its baseline for determining whether an issue is pre-existing. So
> > in practice it actually does mess with sashiko in a very significant wa=
y
> > that's somewhat non-obvious.
> >
> > Sashiko has some rules to try and prevent flagging pre-existing
> > issues but AFAIU when I put patches in a series Sashiko then effectivel=
y
> > widens the scope of the regression analysis for each individual patch t=
o
> > effectively everything the entire series, even when the patches are not
> > particularly related. This may not seem like it should be a big differe=
nce
> > but in practice it is as Sashiko is so good at identifying bugs.
> >
> > This widening of the scope is particularly problematic here due to ther=
e
> > being many pre-existing issues in this subsystem and also many existing
> > issues even in other subsystems(i.e DMA subsystem) that then get
> > flagged when the regression analysis for each patch is actually being
> > done against the changes in the entire series.
> >
> > > The point is you are "churning" out patches faster than we can review
> > > them, which implies that you are not actually testing them and they a=
re
> > > being created by a llm, not a person :(
> >
> > Avoiding this is exactly why I was isolating patches as much as possibl=
e
> > and not putting many of them in a series originally. It's significantly=
 more
> > difficult to avoid Sashiko related churn when unrelated bug fixes are p=
ut
> > into a series due to how Sashiko works. It also greatly increases the
> > quantity of patches on the mailing list since I'm then re-spinning an e=
ntire
> > series even if I'm just fixing one issue in one specific patch.
> >
> > I actually was the one who added support to Sashiko for b4 dependency
> > resolution to make it easier to keep unrelated bug fixes more narrowly
> > scoped while still allowing for stacking of further changes that touch =
code
> > which has pre-existing bugs on top of smaller isolated independent fixe=
s.
> >
> > I don't know why you wanted me to combine the patches here into a serie=
s
> > when they didn't conflict and were addressing different correctness bug=
s.
> >
> > I had carefully designed my original fix scoping and patch splits to is=
olate
> > fixes and make them easier to review, combining them all like you asked
> > kind of broke a lot of that.
>
> Just my 2 cents.
>
> I don't think it's a binary choice between "sending 10+ individual
> patches" and "grouping them all into a single series". Scattered small
> patches are harder to track, while larger series are harder to review.

I mean, I was already using a mixed approach, maybe it was a bit
unusual so it got confusing?

What I did was when organizing the bug fixes I split out an initial pass of
non-conflicting fully independent fixes. That way these initial independent
fixes don't need b4 dependency references or stacking in a series with
each other.

Then for more complex changes I used patch series with b4 dependency
references to stack larger series of fixes on top of the more isolated
individual fixes where stacking or specific ordering is required.

> There can be a balance, for example by grouping them into 3-4 smaller
> series where the patches are more closely related, and sending one
> series every few days (or even once a week) to avoid flooding people's
> inboxes. That also gives some time to fully test each series on real
> hardware in between, so maintainers can be more confident the changes
> won't break existing devices.

I thought testing is usually easier if the changes are more isolated from
each other and independent. I didn't want to imply a dependency or
ordering between patches when none existed. Like isn't it best to avoid
confounding variables?

> Humans are not LLMs and have smaller context windows and less time.

That's one reason I was trying to keep fixes more isolated.

I find more isolated fixes easier to review in general, although there are
many cases where a series makes more sense due to dependencies.

> What we can do is help maintainers review and apply patches more
> efficiently. Making their lives easier also means your patches are
> more likely to be accepted sooner, which is a win-win.

I'm just really confused why isolating independent fixes isn't the easiest
to review for maintainers. It kind of sounds to me like there's a patch
management tooling limitation for some maintainers that I'm maybe not
aware of that makes handling isolated patches more difficult?

>
> Regards,
> Fei

