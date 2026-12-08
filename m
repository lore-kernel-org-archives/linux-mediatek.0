Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F89606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 19:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QfAef/oT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnVwhjXY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=; b=QfAef/oTyrD73A02zIby+lt2lb
	3porxuZi9yZI3Jd2/phhiLoH2PEKR517p/c1gfRf8IFJUykDD4M48rAO74R6Cz6QCIMyq33rt/xHi
	dZnR8y0bWM2o5fZnkxGokQGAsJ3bnk0H6H02E7s3oOG2oJ2yulfOX7rLIYv12bqlYBUwf7PGOYmrm
	b4JYUf8WMBM180ay7BOOanl7B3EhQUksKlheWaZEo9Whyh6JmL+wXc/WsH2C/rjBNUT9vl06fkl6c
	GEgSWynxO5yA4VubUYNE1MqntOFcekTQPpl1nhxjyAgGokFTrWp/HiE59TkcpZHIbxuI1xRUXgBJp
	IQR9+E2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1JH-0000000ACk0-0lWp;
	Tue, 08 Dec 2026 19:57:11 +0000
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1JD-0000000ACj8-1E8K
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 19:57:09 +0000
Received: by mail-yx1-xb12e.google.com with SMTP id 956f58d0204a3-67db5e13b0cso218534d50.3
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 11:57:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759826; cv=none;
        d=google.com; s=arc-20260327;
        b=F6hSLRtyRqqTQwb0ROtmoWdOk9cbaPo8MwkB0i6Obe+yI7It72AIdzVnFBrM1LPIrQ
         hCW6K5HR2dlc6ooJu2YJYTjDd3EqKElPeGsderNdVVcswDj27fedbp31UEBXspbZSVVq
         wSKB7A9YLGZ5nxCK0N2rK8AqxPBLg4XSEpLTmq7l9NkBLdppkeJxDss7SHprROuOckdQ
         rMW8FB+cc5jIpiJVbWCLDzNeFezRWz+xJvIxumvs9SPJXuFKvSP1CPZa9jLBqbL/lC98
         I9BivtqvYFHCzXBVrlvziWzDNyv73klGmAp48aUmNpkU9u+KWQmBu6t6p2K1RXiImiuq
         SKRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        fh=XT06aAEOdj0xqKtUJN7UOgRPvIsBvrO06amtvQKDA+M=;
        b=UiG09UBgXXw17tCxNRfqXrEbLB3jDmJnUF1nCQFle4joaaSN9KobWldlLVmPEd39X5
         163DoXCRPJWdSGNKe0y0LP/pxXlZLaNIT2kncsoOWepihKx3cEvnc+Zkw/NUv8Qg37+e
         YsYfaFt9l7bZWlRW1wuB9bJqOuX3/mQEjZ17LV5ugZnw6MvIAGBe4NEcWT+rd80xO/AD
         WJikDBE94mBhVRYqT9upxmP78mb3NuHgdGFBRsoCpCgb6f5Y9MeVmXEou8JpwDamr66l
         cj2Ssrit3QnI0EXavTmwz5vuo6hA7vezv1eTvNby6VKNn/nQ8ssECKXIqIDijq4qIwGt
         Xxfg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759826; x=1797364626; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        b=TnVwhjXYEHvtr7NLG8IDSvsFD1urLlfbkQp53YBfOErVnrPBgJ1GG/Y/XP42miWRFv
         DeIEFMLv63DTsRzlIyBlFYmh+Y52i30h/m1SrMV5TLiVQMEVPdi9YM4Jgfa/Mlf4WkcI
         Tqd6EW5mpVvTWD2tZ37319zxlUGwrH+oNyBFr7/6ZEjF+kfsZjnv4aqbSVG/EXtEE1ZD
         WPO5qsBzGnmzbor7HjSvdlHWF54szGOni5Iz8XGNEdNbSGR+V2HZSa92eJRZPc08exxc
         Lu6Qp5k4oGzu+163AiSEoGC8ekGqwHlm+ceEUKYnggiHwrz8z85LCH8iJGEskKGCEbbG
         VSYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759826; x=1797364626;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R5x3kvI1nQq6oVfyZJ7SH+xn8TqEAWeozcY5+fjqrNk=;
        b=jNnFGMTQ3QnAHAELqul3oNgkXqxnblOS/fJLytZFJLf6LQ2Gsn0RszwIMWCap5JfyW
         7E8KaCKIVMNsj/AZcBu6dzqPBLqMcr13RSFX75gmGT8iI5rW05lDR8iC5VbsPJKzVX4A
         Ko/p92HEGvTnfGGbTTmpoDudPobmmbAfdq2Leq7NDn91JsQmNaUItPhokRyYrMOTl97q
         Xzde9vhPj204xfCyAh6BmX0qCtVxSoO2wEJ2PMMkDhtKseQVVoV1u0DaZf2Fhb8XuDKx
         H/a5FgSEzhfO150ND4gioYShKdzUjKMVrlOenM25PoaU1NYOu6DLYVk9Ru0ttkqTQWEL
         WmvA==
X-Forwarded-Encrypted: i=1; AL+hErFVyVwoTB0nSz0Ak89vt9SDk0yDK9ediEGhdzL6d29RCRW8EpMf9KMk+z01FpB+IYtGFADfwTPjptwLxc2qMA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEWPX3MEAdHPNOwLi6SHoHq7vQ0e0+9qDQZh8Oov6fR1/42aKvI
	0wob5HybQHwkfCQ4J9SHKxnbx/KD+0fQqgZGn13dUknlNX1qPbJdbuH6ILo4Q4mAlno1tm7rcCN
	TuEXE0dmNHEcoUzGseUs1BduvJ/DF92c=
X-Gm-Gg: AZFdTZc3/vm9Jre3Gmff19h/Fw1seMXTvv/gpiUp+0+lrMXBQ9TvHULX8LD+8hAPIAw
	KWVU3SGN6c75Ghc7iJBYMYsOUYohBsyAxuW+knqwk5EAl85znvCSviW29iZxx6cXi9A8EkpAp8y
	6nclnq5yzQ08O4S721epg5Mxoy0ob/5CzDrK/eSxXtiUsgZw0oLPZcZ8pb0Pr1zLeMPrvK1l/Ee
	qIJ6X11zT8DA853KIALi0mjUfu4hIn4BceDF7PNCJpGN3A7qDSE8XCcpqJ+aA8wVA7jrpgCasfH
	2PZUseUW2tjjyEtx1o6zlcIXMBDjWOZ8viXAG1ZqKIjY9UP5stlyaIXygs208J9V94mmOcDzdsi
	rAMyPfJoUw/tmhj79Au8Koa+3lFMQUL1QeGT58MBsSsh5tjZfi/B/hnbITyK/pRv+JxAuz2+QUP
	X8jhzaIg2wNTcb1drVP89xXhvMABWZMcHYaxHPwoyQFRsX1/MwPTRi4CgQqN+y8KfcUuak40mWc
	53Z0i71H5wjx+QABLT2
X-Received: by 2002:a05:690e:11c7:b0:67b:e062:2983 with SMTP id
 956f58d0204a3-6802da7638cmr62676d50.27.1796759825870; Tue, 08 Dec 2026
 11:57:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:57:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:57:04 -0800
X-Gm-Features: Aa3M54rM2TpV_fGGnz_lbbdk-XGvmrI4Wrw0Qjl_jAchCEgw39JbECaK65MBZVo
Message-ID: <CAKb52UTMk-AeLoKq6X_djXhuOdn0sTL=aTg5oE9gTm+maRXWrg@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA bookkeeping
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_115708_117179_83DD1B98 
X-CRM114-Status: GOOD (  17.75  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie Feng,

> I can drop this from my patch series in v2.

Thanks for reviewing both patches and for carrying the index reset in
your RT3883 v1. I'll include my original PDMA TX completion index fix
as patch 3/3 in v2 for net. Please drop it from your RT3883 v2.

Thanks,
Gleb


On Tue, 08 Dec 2026 09:49:20 -0800, Jie Feng <hjf3108@gmail.com> wrote:
> On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
> <devnull+dormancygrace.gmail.com@kernel.org> wrote:
> >
> > PDMA packs two buffers in one TX descriptor. Keep the skb until its
> > last descriptor completes, match each DMA mapping with its unmap call,
> > and clear the saved lengths so ring teardown skips completed mappings.
> > The first patch also corrects the shared mapping-error unwind, which is
> > used by QDMA as well.
> >
> > These issues were identified by code inspection while developing the
> > MT7620 port. With these two patches applied to net at 06fe740f7bec,
> > mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
> > and arm64. The standalone pair has not been run on hardware. Earlier
> > WE826 tests covered a larger MT7620 integration tree, including active
> > teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
> > or DMA mapping failure injection is claimed here.
> >
> > Codex assisted with analysis, preparation and validation.
> >
> > ---
> > Gleb Pesin (2):
> >       net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
> >       net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice
>
> You might want to send this in too:
> https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
>
> I can drop this from my patch series in v2.
>
> >  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
> >  1 file changed, 25 insertions(+), 7 deletions(-)
> > ---
> > base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> > change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
> >
> > Best regards,
> > --
> > Gleb Pesin <dormancygrace@gmail.com>
> >
> >

