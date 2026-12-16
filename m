Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F769606A32C
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=edTC0F+r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8OGjRGz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=; b=edTC0F+r3734eo
	hV0zaUpxwuDqawB78S583m0CdCo240px8DOZwCoISh+2UTUb6Opdq474PQFb1KySWHlbrV/sY0NJ/
	ho4Z7uGLNOXn0fg2qiMqUZQ04QFvDT5Fr0+RBq9QHgA75D47I0sb1RyxPDpgYefj1TD8R5ESFZNrj
	kqskPl9k960wXLSZ6E3Yr/w/guTd0g1qX+Ja5aElJz4sjnHgSB0iu2JfN5I0FbyzlBH8nfuISZv2F
	HWl2tpWvr9+PHK9ByInjjrr+VYaau2LiNX5eyP+FVNgPo5Nvtu7clb2jjBBYLbVRjMFOmvpvagOnj
	VUsGiz0kT8lD+M95iz+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsrB-0000000Edvz-0iuk;
	Wed, 16 Dec 2026 17:32:01 +0000
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsr9-0000000Edv4-0xFF
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 17:32:00 +0000
Received: by mail-vk1-xa2a.google.com with SMTP id 71dfb90a1353d-5f01145a64bso807408e0c.2
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 09:31:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442318; cv=none;
        d=google.com; s=arc-20260327;
        b=NMjfNtYmbEv3FdtpaMs6QoMnp851rshmJMZAFLfJ0YUuB2/dAQbVX1Lv4FWGX5XC6G
         gpqz0cw9Q4/yN84Ne7XmB7Y+D851CLDvlfETe6v4MCW4WbYrBBsUqv1KQq5lzlzIUoO3
         V39kAAwFxRJsOUXyvpdiFylqk+63aAjEo2A5Sn0uaXcqFR9BsX1cYzsk4XtASQmWd9bj
         zmFJnqboknLo8SUk3XYxlgd/qUkD9We9LHqHz2zSjvFBKF4MRl1G2WO2oeVuUuYuASnb
         tgE8/MNzYVXxJ8O6UjOZg/r9hKq3b0epxPIoPgjh0ovnh5pET68A1hGPwe+7RkpoDwKk
         QXlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        fh=U1UHkY+YDT2nfPNq942OGenGud41MLEcPTf1+5iOKEs=;
        b=Y8zoV4QsxlZfv8v40UxfF3tuEPB7uphVXponXGfbf95SC7wnCT8YGwX8ixlhiPaQKB
         1oT27mMX+R72O62l1MoRlJQK78eoDHAIe0InFebmvmkN+6FnrALApElCKzrKZVcRWoW/
         G4LY/ts3QGUfoC0FvUBmLYkgyUf0OVCgOc4fr7v3rJjL2tFV9z0fgg4sCw4Tp3DOWztO
         PK1xvplXP5O26vq6qz0ken1UP1IebltV4e88tUizGejeMDMkQjzEWiLTWMxFWUlfBCWF
         I4tTu8gXKMq7rHHLPDPJmDMaWCfy7GeCUs2Mz6O8lkeXyvldwy/7HnjWPA1K9onyvMr9
         a4pg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442318; x=1798047118; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=P8OGjRGzbca6XhzA487PhE2dwFM3is6uikg5ObaX01UySD9XbDZ756baAMEvyKC7V3
         D4+q2UiRFCqEILEy571HuPk6DJ3hm1+KiyxKLYlHAPp8E4l3akp9tHzLwx+ZQSM74iFd
         cziLseavT9b3vhUBZTZP2J7ggmGsugnBXnYSPylyiAyRrmJBG6W/3qYLaQBs9igekng9
         gMWao/mSAEHM/gDg7od6r759CjD1nmo4SI8r0fiaxTG4YEtrlSnuSKjZoeotyGgsatjj
         yz0fTQx0PSzaYddDTi2E/91Rcv6+h8536xp3My2zYaRvXLzmVpYYL+to0581kXsgU9iu
         Owlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442318; x=1798047118;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=xKhsCdrCa43PP1HPCK8y2xcNhvmI3f7vp7qsJEJTWohVmLLnvCtWxk532NQYH1s9HL
         8MK68kPn+BpE6QKYBkHb9ZB7wJAShDB8sLG6Iof2tbuyUxGipKBumMNHuOUG6TgulcWx
         sJq0YYzaNJFM2L0C/hg2H+Cr4ICZXHLAQ+YDIE7glL+WkAiUmCP/xuBXAfTyV4noMmjC
         SbIdlLKknSaRAEpuI+n2RfY10tLlt7HkAP3qBrdH79ZtrG6TEqh4ii+AOX204cTrGvAY
         q29LXBMhILff/r7qf9y6vTIpxlSY9e3tJ5+4XcSVHGY8Gy42PEDUl9XZBsi5rCePUNBv
         etKw==
X-Forwarded-Encrypted: i=1; AL+hErEDKqofb69TzyLtJ1XXM2o5yNDxl+ghjQwoNXZGu51q5lrzMfQmkBd49GdLE3/u9b1QMoz57/gNpOb2kr1yow==@lists.infradead.org
X-Gm-Message-State: AB4q+uHKjoMZh9mzFt/Dv8CmaR2g4fiRlPKkFE8VT3e+pKVxFVkaziqJ
	9vOgVdSZu6KpeXZOZv2ZWjnPe4//Fj2eoVA6zClAKrj/y2JnA2c1Mjttg05n4VDaCml6KQ/4WBb
	nPwZEHgvsZXeU0ktNncIAf6BrXSvw1ow=
X-Gm-Gg: AZFdTZcGTO7LhwtC99JBtKf5foj8vkD4UPJ3J9Fyfg5qKexSLaBMkPSGMtxhrSTRL4z
	DFnvvbV4GiY2OV0zTaGJ2opO3d/vLQDM+MSXGdHQqzt4MUlp43W1lU9q7BP1ojU6Gd7VC+HzgjO
	QLWLFnbaE8oDlD+OH8fiQB2rRWb8FlOMKsvOOnMiTIEHHfyduCrWZaRH8d+zXHGgZf+9p7qgy5g
	C5RxT+wfwtd/jUv0+Ez4SxF1+ovNY1YHdW2805ombQATgsxW7/oU0n4ORD4BDInpOcSdpXgA60R
	NnJxowsavj+sj4WJwfz2nyJ2WuTRMVB8gg5C2Pj42AHQYVRpNPlmoY5im4ytgtGE/StgShTAt7X
	oTDsTnx42ZWFqCmaQLjmyqLsYuUxRLpNm/Mz9W7jbVK97rl0Ky7//R+UC1KOlYzyFUK5aRc6paO
	jxgo+d8TLUP9cKpNnul3b4rrH6k27l23dP9MmInUmRqbC9uEDhbfE3S/IwXimWsp/pmyCrhoRCo
	EYO+vMIMmXXzynR8OTreeMC/Nhy3OPVCM61wY59eUZAAkRnIxozkuQdCJuVLCEYGMTlG3GO8w==
X-Received: by 2002:a05:6122:6b83:10b0:5f1:9ff7:f424 with SMTP id
 71dfb90a1353d-5f1ab6aacf1mr1555634e0c.15.1797442317542; Wed, 16 Dec 2026
 09:31:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com> <2026121630-duct-subduing-f71a@gregkh>
In-Reply-To: <2026121630-duct-subduing-f71a@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 10:31:46 -0700
X-Gm-Features: Aa3M54qr-4dQiJxILlYtCwwjsx0jhTsaIEFjwQyIDGgsAhMb5HjebEu386UXdIk
Message-ID: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261216_093159_277455_5CA5D634 
X-CRM114-Status: GOOD (  32.13  )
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

On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > Yeah, frankly I'm just ignoring these as it seems like nothing is bei=
ng
> > > tested locally and they are using us for a CI service for some reason=
.
> >
> > I have been testing with local sashiko runs as well, but it doesn't
> > seem to always match up well with the public version running on the
> > list, that could be due to different model configurations though.
>
> Perhaps, also due to not good enough testing?

There are currently a very large amount of correctness issues that
sashiko and other tools flag in this subsystem, fixing them all at the
same time is obviously not feasible.

I can easily find more bugs that need fixing, the hard part is finding
a good boundary for scoping fixes so that they are reviewable and
so that they don't trigger Sashiko for pre-existing issues that should
be addressed separately.

> > > Perhaps a LLM gone rogue?
> >
> > You asked me to combine many of the patches into a single series which
> > seems to have made the sashiko bot more prone to picking up additional
> > pre-existing issues in surrounding code. I had kept patches split up be=
fore
> > to narrow the scope of the issues sashiko picks up.
>
> Putting things in a series shouldn't have messed with sashiko, as the
> underlying issue is still there.

I looked into how Sashiko handles this. While it reviews each patch
individually, it uses the state of the tree before the entire series
as its baseline for determining whether an issue is pre-existing. So
in practice it actually does mess with sashiko in a very significant way
that's somewhat non-obvious.

Sashiko has some rules to try and prevent flagging pre-existing
issues but AFAIU when I put patches in a series Sashiko then effectively
widens the scope of the regression analysis for each individual patch to
effectively everything the entire series, even when the patches are not
particularly related. This may not seem like it should be a big difference
but in practice it is as Sashiko is so good at identifying bugs.

This widening of the scope is particularly problematic here due to there
being many pre-existing issues in this subsystem and also many existing
issues even in other subsystems(i.e DMA subsystem) that then get
flagged when the regression analysis for each patch is actually being
done against the changes in the entire series.

> The point is you are "churning" out patches faster than we can review
> them, which implies that you are not actually testing them and they are
> being created by a llm, not a person :(

Avoiding this is exactly why I was isolating patches as much as possible
and not putting many of them in a series originally. It's significantly mor=
e
difficult to avoid Sashiko related churn when unrelated bug fixes are put
into a series due to how Sashiko works. It also greatly increases the
quantity of patches on the mailing list since I'm then re-spinning an entir=
e
series even if I'm just fixing one issue in one specific patch.

I actually was the one who added support to Sashiko for b4 dependency
resolution to make it easier to keep unrelated bug fixes more narrowly
scoped while still allowing for stacking of further changes that touch code
which has pre-existing bugs on top of smaller isolated independent fixes.

I don't know why you wanted me to combine the patches here into a series
when they didn't conflict and were addressing different correctness bugs.

I had carefully designed my original fix scoping and patch splits to isolat=
e
fixes and make them easier to review, combining them all like you asked
kind of broke a lot of that.

>
> Take some time off, relax, there's no rush here.
>
> thanks,
>
> greg k-h

