Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E8C606A335
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v14re4Y4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9rHzGJG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=; b=v14re4Y4UH0+Rh
	VpF0+aLP1iKKmGZuzoiiSpv3Up1x08euwz9OvlqeSNapdeU7fEmuLH9U+Yf4nmlsXon4JisYnYm2A
	3pwhmrbOFg5YfTZE4SiBXwRm3fLxqh2ZSoeAwKWkmjTzdxF6vIYqDPdceSFMN/aOUtodzQOlftU9A
	cdk8r5Q1cb3k4MciLHcNJoJj1zfneiVl/y61jofyHIplYkL9ZHnBnmdP3f/9aCd66zmHrRuWdxfb/
	kR85/QyEwbfqtYmfnxoECZjspAS1v50iYClThDACKBW8xLwcPWxsQ+rYacN3Yfvq1p5ydshQo+2hL
	r+OCVwhjj2ueCMV1ZNXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZD80-0000000Fuvh-02zp;
	Thu, 03 Dec 2026 20:10:05 +0000
Received: from mail-vs1-xe29.google.com ([2607:f8b0:4864:20::e29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZD7q-0000000Fut5-2ssZ
	for linux-mediatek@lists.infradead.org;
	Thu, 03 Dec 2026 20:09:57 +0000
Received: by mail-vs1-xe29.google.com with SMTP id ada2fe7eead31-7a6e560f580so194667137.1
        for <linux-mediatek@lists.infradead.org>; Thu, 03 Dec 2026 12:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796328593; cv=none;
        d=google.com; s=arc-20260327;
        b=PI4Z233ZlX62FF7EDQt9HOwMUv9Adsn2M3Unn+wHtTnrOZ2DsdAtQ7PLCZaIAWFHuL
         hJSqHWcyHUM7paz2pPj0PtgItqfuezOwIrH+XhYwOev/sXruuYkS/yXD9kOvZ4pKfHKB
         +cNnJ8dUyr3ieEroJsWgiZYy5rKZgDGxJSUfmTwEBaN67IBUEYAfffEEttt+iFiZC4Yd
         O/q01HcA1G/f//Yc+V9PBv5iPvitG1Hs5DD6e6tqzvQDc3jOXUHPAFYQLIBxi7jKyXoL
         nRxcfubgktm8N8fh/HSgEf5HdUW3VdAVBefhd4AyqnyuAZ9wx9FWP2u4J9e/7ZRM5J2b
         H7rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        fh=4OmLAVbuRnsAVBitN/16vvFoHiqF7T+BhLTtg3dj9HE=;
        b=dVtIFJXj61P/EAiiPD+TzeX80Y87UztEuJJa+gjnX7P+ht+I7umo7fQHwjgI4UxMgI
         CCZhFYfh7gpu7V4yU2impc140JZefLdRhkrn7wi+MXN9C0pcBK8LkSI5DMyyUQXNXq4e
         SDtcNI2KtzWVGspl9qSc9LVw4tQmETcdWaevr3+lQy5f84B5bIDs1dSL4Ux/d4Jsp4Mn
         y/2gpKJlboUw7V+hHfxqgosnx8eyomQQVDJbUWF+1Xq+qWYiDTNUlIxD7TVRbR9I48NW
         PAhYbEVHyIQtNO12wmR1M6SJZksPA3K67BavDeaZKn7NlvQ2zJfqxnRZYjuQyNYIcSto
         cAbQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796328593; x=1796933393; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=A9rHzGJG0R0mOFhDxG+s9UsZ1RiPDE3wi3VMzUHYiG+5Q4bFAxUJN6rKgE9E8EbMaQ
         8mk+9/UYbLO9cDR6uIcwu636+6n0FhVmyJhYU1hwKGWtGofTGufUA/r0udOBRyoLZ6Ty
         P5wXAxHPXA+Qt9Xe7WhU7eNrZhZ4jx7ctdpBrh+DzgkreYpxx+66+ieeNXo+z06ZRubo
         LpzeXFGrWY1wG7yW5KFWhvAy5Ityqi1DL+6BvVED3INaevV+z2vE/1Ig+tIi7wCdh23x
         j4jNZLTJW9frFABLxDpvLVuJSfGY585MikmK6Wg2XjJrcotw8NysnqvL3uhZV4NE9GQV
         hdNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328593; x=1796933393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMDKQqFW0bXdwpM28sYfX9nSPbbNGY21X3O4G+kqcm0=;
        b=BtIbtP/F+nfy9L0F/xo4iej39TdIUMSctG0BxeFCrBMnhDfutWn0EcIl644IXUu6PI
         IV3RZls0964qyoirjAIaRe9Vy+xf7y+g/NGgpEx8TRcJ/0a1o8Ct+R8rasufjH9AvZ2G
         4d7FTG8M2AFBsVwUQu5kERFofkopOdv9GGVadJPesxRo2q6mh25hruT2bl8GzGL5VgI3
         vyALHPkKR3gzPVCuza7WRU5064uJNPq9IJd3I+X0huhAEVx1nut9SqP7EmrU9yFtaG+A
         h3yG+lYVaAE3Rv9upbSYZas9guAsCqjt0pYJQ1B6eBNWSSW1Hx2NuKOn9RCdb5N8KvZR
         CV4g==
X-Forwarded-Encrypted: i=1; AL+hErEX6GWpl3y3MUT/0DlU2kHyomQ3tdhbXhpxubR8Lso9zVfmqjUQ19XJ+qbwoMVEwDQ47/OHP3aD2JeTvXCuRQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/mcExvhtgdQYpcNn9aDqDhPuAqvk9AG+b59jF4GpHVx9dZt4VX
	qh2RoWY0DcQrcYSM29L47kBtueKrX2F4lG1i5vZ6DBDx1i9Na0CaFcPFwAB3QkiBHQbkOCZkvjT
	eEGwyVOzCUG/Rj2TAj+p6tHGGekbE4Qs=
X-Gm-Gg: AZFdTZfJ0/NF0TtFUrLpwSTWzAaRqy2kO1PW0+143ghwmrvdF4qI4SSIvgO58wuMWxv
	zayJuhnf2fcEoRnI6t0+b3TcbDhLj7fFeho5CJ7cVerhyFZyvbY41dLzww+fgFZufhVXvief8i5
	BZLZJj7tm1s5B8Gvx5GMTYySbLPVAbnbZBbYcVhJMleJMZJYkcCoZeXCdYrwMbWHvsRpyawblU2
	2W02234E4p5+eyklpfnqjBvfJxT/EzN8DryLa321sblyV8J7hrcmz0cDN1PqZC1B44DVVGc6Xsm
	p5l7iPe9JqIDMVU9wlVawrDncs9n/CPRYVP+o6TCCBBZUNsMIoCAfYh6fnB5RM5BbzfLPx6mpV3
	1ONttd+rOYMHqsO63mSKVE4654X9ZSMfGFDCmcE4TQMnDY5YbqGscBiKewzYC5+vRts2S5bGn6b
	1qrM3vlNU8Zh9J/sVTM0rQyiJPMWJfNv5U3q7SPtNtFSHJke/uLkZLtJ1janDkTDmTZ6fnCFvXV
	msDtpsZhvT/mlkKAak6vjEeMYHGO5CfIF7KHbK+X66PLCcPXwtv
X-Received: by 2002:a05:6102:688c:b0:7cc:2086:34c9 with SMTP id
 ada2fe7eead31-7d72b362702mr33150218137.2.1796328592908; Thu, 03 Dec 2026
 12:09:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
 <87v75tc7i5.fsf@bootlin.com> <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
 <878q26k5g0.fsf@bootlin.com>
In-Reply-To: <878q26k5g0.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 3 Dec 2026 13:09:40 -0700
X-Gm-Features: Aa3M54qHvYpFHYQIjNc5ceWZrbPYnHT48Se0p15z3IHlqBKj54D8I5FNO--Xvro
Message-ID: <CADvTj4pTU2MKhv5Wzg98hQ73ksnXDTa7gOs+moOqdL-pfPci4Q@mail.gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Tze Yee Ng <tze.yee.ng@altera.com>, 
	Richard Cochran <richardcochran@gmail.com>, Jonathan Lemon <jonathan.lemon@gmail.com>, 
	Vadim Fedorenko <vadim.fedorenko@linux.dev>, Yuqiang Sun <izaiahsun@gmail.com>, 
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Bernhard Frauendienst <kernel@nospam.obeliks.de>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	Arseniy Krasnov <AVKrasnov@sberdevices.ru>, Boris Brezillon <bbrezillon@kernel.org>, 
	Brian Norris <computersforpeace@gmail.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>, 
	David Woodhouse <dwmw2@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Wool <vitalywool@gmail.com>, David Woodhouse <David.Woodhouse@intel.com>, 
	Russell King <rmk+kernel@arm.linux.org.uk>, Mike Rapoport <rppt@kernel.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Christophe Kerello <christophe.kerello@st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Jason Roberts <jason.e.roberts@intel.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Michal Simek <michal.simek@amd.com>, Mason Yang <masonccyang@mxic.com.tw>, 
	Ramuthevar Vadivel Murugan <vadivel.muruganx.ramuthevar@linux.intel.com>, Lucas Stach <dev@lynxeye.de>, 
	Dmitry Osipenko <digetx@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, linux-tegra@vger.kernel.org, 
	Stefan Agner <stefan@agner.ch>, Thierry Reding <thierry.reding@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, linux-mediatek@lists.infradead.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-rockchip@lists.infradead.org, Yifeng Zhao <yifeng.zhao@rock-chips.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Keguang Zhang <keguang.zhang@gmail.com>, 
	linux-mips@vger.kernel.org, Shan-Chun Hung <schung@nuvoton.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	imx@lists.linux.dev, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Han Xu <han.xu@nxp.com>, 
	linux-renesas-soc@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Kevin Hilman <khilman@baylibre.com>, Liang Yang <liang.yang@amlogic.com>, 
	linux-amlogic@lists.infradead.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-arm-msm@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Kamal Dasu <kamal.dasu@broadcom.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Vladimir Zapolskiy <vz@mleia.com>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Paul Cercueil <paul@crapouillou.net>, Maxim Levitsky <maximlevitsky@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_120954_751077_ACB1982D 
X-CRM114-Status: GOOD (  39.12  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 3:46=E2=80=AFAM Miquel Raynal <miquel.raynal@bootlin=
.com> wrote:
>
> Hi,
>
> >> Maybe the problem is MTD refcounting? Maybe the problem is the devm_
> >> orderging? I don't know, I haven't looked in depth at all the
> >> patches. But the current approach is clearly not acceptable.
> >
> > The issue is what the MTD reference owns. The change in [1] defers MTD
> > core cleanup until the last reference is dropped. In raw NAND, though,
> > the mtd_info is embedded in the nand_chip. An MTD reference doesn't
> > keep the driver's allocation containing that chip alive. Reordering
> > devres cleanup can't protect a close that happens after detach.
> >
> > One way to keep the fix in the core would be to give consumers an MTD
> > object whose storage is separate from the chip. At unregister, the core
> > could disconnect that object from the driver and drain operations that
> > already have access to it, much like NVMEM does for provider operations
> > [2]. The driver could then free its private state. Reads and writes on
> > the old file would return -ENODEV, and close would drop the reference
> > without calling the driver. The main change for raw NAND is that it
> > could no longer recover the chip from the consumer's mtd_info by
> > assuming one is embedded in the other.
>
> We already have helpers (nand_to_mtd, mtd_to_nand) doing that, so the
> transition could be rather smooth. But storing the framework device in
> the driver data is very common practice, so there must be another way to
> handle the problem.

Those helpers give us a place to change the layout if needed. Embedding
mtd_info is fine as long as an MTD reference keeps the enclosing
allocation alive. With a devm-allocated nand_chip, unbind can free the
chip while an open file still holds a reference to its mtd_info.

> > The other way to free the chip at removal is to keep the current layout
> > and have every consumer drop its MTD pointer at unregister.
>
> There is already an mtd_unregister* call, so that would be pretty self
> contained.

Unregister already notifies MTD users, but it doesn't disconnect the
pointer saved by mtdchar_open(). Even a writable fd that never issued a
write calls mtd_sync() on close. On raw NAND that takes the chip and
controller locks. Skipping the sync alone wouldn't fix it either:
put_mtd_device() still needs a valid MTD object.

> > That could
> > work for mtdchar, but it would also have to cover in-kernel consumers
> > such as UBI. Fixing the close path alone wouldn't be enough.
> >
> > A shared allocation helper or a per-provider reference, as proposed for
> > SPI NOR [3], would keep the allocation until the last put. That's not a
> > permanent leak, but an idle file could still pin driver-private memory
> > indefinitely.
>
> What's the problem? Isn't that normal behavior? If there is an user,
> there is an user. I don't get why that's a problem.

It is normal. By "indefinitely" I meant that userspace decides when to
close the fd, not that retaining the memory is a leak. For r852, it's
fine for an fd to keep some memory for an ejected card. What matters is
that it can be closed safely and can't read or write a replacement card.

> > Waiting for the last put during removal would instead let
> > the same file block removal indefinitely.
> >
> > Would it make sense to pursue the core-owned MTD object, so an open
> > file can survive removal without keeping any driver-private memory
> > alive?
>
> You can try, but I will definitely discard v1's idea.

The reason to try a core-owned MTD object is to keep the controller
drivers' existing devm_ cleanup. Unregister could stop new operations
from reaching the driver and drain those already in progress. The old
fd could then keep the disconnected object until close, without making
removal wait for that close.

>
> Thanks,
> Miqu=C3=A8l

