Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B757606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 01:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=27roSB/p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxrHSi/f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=; b=27roSB/pNduPyd
	fDUhcyyXnBSWmKXOvggzWQkjfY15IVbpWAL3xTiQt2IdSX4ah3CQhPaTrOxsJiaX7zJ6QUY1sM3Cb
	5VtiOGrQqRwrCGeAVZ10+s43cd75hRit/vvq8LG4JgjKTw2VM4Mt5Y1/OdIOnLeN+5DLr96PmYA1o
	jFprwhU+7wYqJjg6mRPnU/rjEe3T6qsoxsiKQWGTP/N/EMuz4Ramheomca8dO8LADuKm+7l/ZQ8Zu
	fGh5EpcliuvuKcBmjWHP5hm67n/pebPBn0j8wzMgs6De2Uc1bBCtCtXiAtu8YdmV5IC5V4rO4JS+E
	3nl4/sHPfR7+Pr/nmMUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej3w-00000003s3j-47BZ;
	Sat, 19 Dec 2026 01:16:40 +0000
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej3q-00000003s2g-2T0o
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 01:16:38 +0000
Received: by mail-yx1-xb129.google.com with SMTP id 956f58d0204a3-680b7e35fc3so2254880d50.0
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 17:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642992; cv=none;
        d=google.com; s=arc-20260327;
        b=R9Pc8YQ3chE6jyEabmCZnwLkE5JfO+B8lCkg6M2b++8rLXVdXjll9STSX+WK0cz482
         4qHjvl/q9v9Z/qBZxpWPkqXw2L4S8XGGTdvHlXRDWPxZPwfMX4yE7Dh0R7hrl/YKeVnm
         tp6Gp7pEUxk3ipdOzxItw0zl4ZpUbvPZh8t7EkWej1ivY+pClNNcwGovhIA7/uytBaAv
         7mUiBXpz9/PHquv4nu0YmapYzRkCDQhJZvlcnM/exnT3J6KZzzyf6nsN3yKDfKBfqGhD
         HmH1ofiPgZFGUuqcD3gH95a0DaPtM+5wwhqTzH2eRrHtq8ffmHD3aVsnCXfF8PH3yni3
         C1jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        fh=oNQIszOJLLfainsBTX3AzPwSxQ82klSdvIHJAHAI8Mc=;
        b=UvpviBWd3NDW7G5q8tb84izdBu+A1O714sr1zy3SpC8Mf5MUGVzQ9P96uf8OWuUaJy
         FsbM8h3o6nx4f8ikwn/6n7ylYDBjcw7xmFBOOUg2hKTdHq5Rgvvq5AoLVWGgl7aNlyh5
         GUoGOeVbE0QnMVzs9Su8g/ToktLq+wJg075b6N7WVkIMijqgTqlVRTNRwf1i9BebYECy
         2EZXZ2UCEgrEJCVwfC5sDWK143OYKFCNzzNHHua/qF7sQjgd7IxXN4QWnzJWfGGyon49
         rBn15qwywj3FUOj/1CS4vZ9+ebIL6K++0BpXH3U+j6ILHD/SFwHW9wpFlKFXDUU52D1d
         Tgtg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642992; x=1798247792; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=bxrHSi/fQtyKJGtfSfMbXmW0O39/dX889hCz+Mb3dQmxJD05cBv2l/IRKCmcbm31OQ
         DxZNwbLm80CwerT0dl0dQaiwLR5gGGZ3NnmXSkIuD4KI3zjtuZr3HPNTpjwfCgyXOSvS
         A/XSXEXjr9AW1/bttdWltgASbajDOI3MITN0ecXmUDgLpKqryE3He6zbxSqZdowbBMw2
         PDYXEbY0pCeCB86tMnp/C4wW3fF21NE9jWVyv07NOu+0ZAxx+cTT3usPo+stycAP930I
         akSyJ9gwjpJxkmPiGMkV7K36HcSN8gPbH0Zb6ij0XfuyH+bw8jbbn18k5fvUGnrky6UF
         s5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642992; x=1798247792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=mTH5sC7bhCRaRwxuM66xJgqDahKGlx5JLx1m6peivQuBVH44e0Y6x0ZA00hQCVfgya
         4k89y3Wz/k9ZKnESqHzLcHXjRX1hSdJRylXLIZ3/EB7r2S3JlOret9omuj7Pt5Ygc6Fv
         lw+RK3JBJGIk5D07pItQxnXKqlVW3OXN7grpaKeWyBTS4hRRfZaHPDIWx5npxAB3jpiC
         weUipC6LSmx4Zk8k9q4iyWYi8UISirg6tL+dpE3a3dKNJvy7KnByyJuS7nrHY98UNy/j
         mYPs0+Se1QS0S4ZoXqKfvZRnCz6+EVRbPvW8iwal8BZH/lhliEopn0novZXOpJtnmYf9
         N7iA==
X-Forwarded-Encrypted: i=1; AL+hErEa1LexmSewn7np62lKIkljPLwTd903R7oZfOj5gHTkfMnNwKwJg7m1F6lVJ9ZyAqZf2LBzd//yInHGFKYvsg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFuumSA/6ZLl/Fpna67ByhDjmhOyi/sMojn6h+qIMJEhaTqNLC0
	DHnEdrRGvQtQee/4PZiMz8farxmZgCbNZx0uete8CUgCZa/SxWREwl65lwBPu4Kh3XxpzVGfB/M
	3oU94W6B+bkyA9HhTrOzI2L9JkFPZsng=
X-Gm-Gg: AZFdTZd0LeCzUiM/6D1a8ct7PLWGszXiZ8KUCIigHOqq2tv6ooEZuqG3d3EALT3F2+7
	pGmoqIa7wFDK1ygXLs88XiLkRGb8t/b4WsU0TyuJ80C1cPCGJo6x7SjBvUWdHlNQgTnmMY/l3d5
	QB1DgLy1QUBlAiDQO+WxiDYTTvefxhlbmgQpx0LTey9mNu72qxTkUCp3kPuoCn4uXvAXPFatXhB
	IrGaq+BDKuiObhoeUCBGgVVl4Gxs/zwHUDDdD1AXvz+KjP7si8SjqQb2swFExgA0FPv3QDNRrU/
	m/T7uIs8vM3m2j2YtpBakxRYem9zUQAOY/7BpGei8wZNeEg4H+5/4NQiJaPKcp2ndOaC8h1H/kH
	9csNQa7Vcwef+tf25W/WSgAGft6ADh9BjcTH1xF/Xr94ON27Wra3jqfuiJPHrTgKZ+hJ2yu4bVT
	OGV15lXNiQqO7kzzWKYQMBYlT/H8k0j7m9sdJAypj/iRe5bIk=
X-Received: by 2002:a53:be50:0:b0:67c:1557:7b48 with SMTP id
 956f58d0204a3-681d9e38b40mr31648d50.64.1797642992345; Fri, 18 Dec 2026
 17:16:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com> <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
In-Reply-To: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Fri, 18 Dec 2026 17:16:20 -0800
X-Gm-Features: Aa3M54puTUK06JHQYZI8A2O1sXpWeXVClxGwZUn8BsV45XuCL5439iwSTuXzrts
Message-ID: <CAPaKu7T_s_pwgkMfbcs-r7xM4BEmR2MPqC+iZD40nwywX=QXuA@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, venkat.yadlapati@yahoo.com, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_171634_644934_2C3A7A34 
X-CRM114-Status: GOOD (  27.42  )
X-Spam-Score: -2.1 (--)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 4:31=E2=80=AFAM Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Sunday, 13 December 2026 09:32:48 Central European Standard Time Venka=
t Yadlapati via B4 Relay wrote:
> > From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> > The nvmem device is registered with a size of 4 bytes, but its only cel=
l,
> > the shader present mask, is at offset 0xd8 of the shared memory. The
> > nvmem core then refuses to read the cell with -ERANGE.
>
> I don't see how this worked for me but wouldn't work for you, so
> I'm pretty sure the difference here is that your DT is doing
> something differently.
>
> Plus, I don't see how you can get -ERANGE from a read from the
> nvmem cell. nvmem_reg_read and its children don't have it,
> and I don't see it in its parents either, e.g. nvmem_device_read.
>
> So please elaborate what's going on here, because currently this
> looks like a sensible-sounding but incorrect change.
I am seeing the same issue on v7.4-rc7. I think this is caused by

commit ae35ac13e1a527e9daae791598cbb1c11e0026f9
Author: Sanman Pradhan <psanman@juniper.net>
Date:   Tue Dec 1 23:26:56 2026 +0000

    nvmem: core: reject reads and writes beyond the device size


>
> >
> > Make the nvmem device cover the shared memory, as its read callback
> > already expects.
> >
> > Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_presen=
t as nvmem cell")
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem devic=
e,
> > so panthor's read of it fails with -ERANGE.
> >
> > Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.
> >
> > I used an LLM-based coding assistant to help write and split this patch=
.
> > I reviewed every change and tested it on the OnePlus Pad.
> > ---
> >  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmd=
omain/mediatek/mtk-mfg-pmdomain.c
> > index a52e71b3912a..e6e4be81016c 100644
> > --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > @@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_m=
fg *mfg)
> >       config.dev =3D dev;
> >       config.read_only =3D true;
> >       config.priv =3D mfg;
> > -     config.size =3D 4;
> > +     config.size =3D mfg->shared_mem_size;
> >       config.word_size =3D 4;
> >
> >       nvdev =3D devm_nvmem_register(dev, &config);
> >
> > ---
> > base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> > change-id: 20261213-aries-mfg-nvmem-b155050b80d4
> >
> > Best regards,
> > --
> > Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> >
> >
>
>
>
>
>

