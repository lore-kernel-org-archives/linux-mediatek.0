Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D918606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iMtro+ah;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNzKj5B7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VZSQTUUq9PVR8Pk7A3Cv3/KRjRouPinkcxFnUjnREm4=; b=iMtro+ahiis/dyDorVak+F3hbP
	D5Y0drdvRqLIisp8t5HKtbKRNUoMPW1dSfeQ7XoBINfcNpsyeLcukU8QfuTLk3frx/jpBiwg1QFuw
	7oGk2X8w9j3iYzCyahWMBpaOi2F6pz0moCqSU4jwP4PD12xkRyWgXRwITzMFkRF/3lwSCkCHAnWZS
	Kn2MYOZyrVxze2wl/XjWkBDW9ABBeA9n27BsYNjzmPoKnJpF6wo46ydVyO4pk+0GMUNlLI31+/1K9
	pfMsLQL0qAkKG59NqnqMB4tdjBUJFMuqecMMprwsElW9ItE9x2HWOTZHSE75/yNeL+bbBAotcAx9g
	E4Tsr1Xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc47-00000007vVE-0fI2;
	Mon, 21 Dec 2026 12:00:31 +0000
Received: from mail-yw1-f173.google.com ([209.85.128.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc43-00000007vUA-3er6
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 12:00:29 +0000
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7d0db49c8so37012597b3.0
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 04:00:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854426; cv=none;
        d=google.com; s=arc-20260327;
        b=TrpcIIVZgfocMHXD9n7sCCl5VfFBrtEjSKvTWSuFYjX+8ZplAp+rNQFQV1iIITlygn
         njOMPbE6eh9qAf4y607ioMJzQUj69yax2cKdkCVK4PX0r0NK3xFvf4ZRgShyP0Jn/Q5k
         0DcZzRLLJwNNOvE3xLeTd5obhotes0W5Mm4byUVbz0YfHrQoSV1RPntDGCBENk4WjTUU
         x14kbEz4hxqO8UITFUtSOakxvhXdAEcMuYq0EaF6Lvg3f8SQBeB14R5btAUBoL20HEol
         /AIZCfiAaqG8yAxlcRQdn9m655VIG2MEWn/CBa8aRLDuup1367LpxAEIUl3vuLl7g/i2
         rYEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=VZSQTUUq9PVR8Pk7A3Cv3/KRjRouPinkcxFnUjnREm4=;
        fh=rL1+6+uEYDMH2nYpfMNo33vcIgQww9i6UgYurWmi/uo=;
        b=HtCI59PImhlf5/3scZDakOzb9peyfCcZhlx2uAsX4NXwCp0TaFzad37s/nPWwmABJJ
         lk8oF6bdD/J+4RfnCKzfG66AtjL+bZrjjOUJBAbxxsUNLRUE2uaYOgBA/+UfoQ5OlL3u
         OayMDvkLyOKOXQrTpmkrBlAYvxHrxf5XCXReXFBKvX0bZl9M0x/Tbg4i7eGfD6hh1eMX
         6VPjr+4XozMSjguO5eHFcEwS49xqPuu/17yhqOTdjdyK6NeCRvdf4Jj5eNEPqGOGNk1+
         eB9T4a3nm2Ng9ofq/lbHr+euEdG8ldddaj4VPtOtB/tu+LLr0TvWfZgtFjD2R+F8ULiX
         1xJA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854426; x=1798459226; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZSQTUUq9PVR8Pk7A3Cv3/KRjRouPinkcxFnUjnREm4=;
        b=mNzKj5B7tq9Uz+EQzHBjQze0PYroGLLx3Avil4CJ8PQppBgh2HR0vmEJKlgWUZGu8T
         kky6sIDC1SaSOdvYsY8gttQgKQPKnXsmlAn7O4lwYhkQVhXnAZnhIlHDtvxHDu7W/jU6
         XAmRberI9GZYw8QdOk8Flou2/dwoMSAD9ZIFyBYFmA1P0fVtDhqECUAyEBwNDIUrIubv
         7BngILPzUPLtWFgrUIi+gJyRnxsZR0BIHIQRjUdtOO3OOepG9q0UIzEFdX+4lKPmFO25
         jd8zknbMzTQ9ep0hsboRtUxvLJcjnPMM+t1qs8S8wvU2lOHo+wmSmYwpe7jFq61lF8RF
         n87g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854426; x=1798459226;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZSQTUUq9PVR8Pk7A3Cv3/KRjRouPinkcxFnUjnREm4=;
        b=cqY8IOvvK08Q9D3k+b0LCJlwK+a4nP+gE08GucI0orDakRp/8yc3YszVZzCbyM8Skf
         CVkXph5TnZFHnyaYswxATJx+UaX1k87EhExPWQZR0SuO8y/6cWC+8ZcgBZVz0smZpbJH
         3+bXwAYcRt6KEEjU3ahjs1kjLW+iAuw21pXVA9oEBtryxl98JspBZBUGZwSZn03QKf/L
         8rS7esgu1ZdKXf9tkiVjfMQypbAYzP1a1EY+IkmYJO58k/5QQxAjB8bC/+AStl7xJAB2
         Cj8HNv8TlcBqaQNHrWgk7irsihHJfD1AAIs0VFa2YZv7k/gUtna5jfdIS5Ilc9y7UNHr
         El7g==
X-Forwarded-Encrypted: i=1; AL+hErFL3VhPVN9j1mwQbF6mJsIsCgBMX5mBeHPsgdYq2D6QszQvOiEdTT7rRpvXZ++uRD2eHM2v9DO6si/tG+X2gw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFIlmuhTUbcLP+j29b68DD/KJhNuTzNr1F+4k3kpOLO948d8AF3
	MEVi6I0i6tbp8Jp45KuolZc+95x/CnYSPHjuBtU2+2TJzgw9QkLhpXcUiNqjgDnt7pM0cremrWv
	7UgzWe9HzQzaZOu6343Ql2aexCcDI8YI=
X-Gm-Gg: AZFdTZe9LS9nfT9jRtXuf2Hw88EHqLLvldR93FToRPzMRq8e/AMslndOdUGnOJ6TX8Y
	CrucWDDKQTVQXjYC64r/kHu+WPiHRfvLwJURAzVcOZhp3k8bP6uci+FzKSWfrnqL5CK4CjBBM3V
	0pDyA3uRZVDaFzmtRzaAB4EYIBCMcPfhntfTr6FPGGziIP6VmVN7Nng2g6gpdOXtYWzn6L5JTTh
	TqjOK6zWuO49KybY42NAYLAujNh267Yx1QTsdX02fgdLJUYwMWrZ0CpfRXHHIpf8QQmiEt9+5Gb
	wzAiAGBLVzqD9S7GrxyU33U8stSRPDKQfAAJ7/9kyZbs9OpOXzI8PDApw/HNJDoX7DwldufftbP
	gFMsY82pRzX+6twUo4NeIGTCbpxwUatWlxVKQ1dqVmKn4JHRMuKUi9WLs
X-Received: by 2002:a05:690e:b83:b0:681:ebfd:28b5 with SMTP id
 956f58d0204a3-681ebfd2c23mr1088200d50.60.1797854426037; Mon, 21 Dec 2026
 04:00:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220153805.26011-1-davemadmaxxx@gmail.com> <bac3374e-e05f-4377-b957-ca425a739d82@collabora.com>
In-Reply-To: <bac3374e-e05f-4377-b957-ca425a739d82@collabora.com>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 09:01:34 -0300
X-Gm-Features: Aa3M54pzfwYFzjmkvCHcDFHQ-WPxDFDTOqLqA7L5S8cHHPHdBq7cuw31pDbZPh8
Message-ID: <CADy8qZhmighhzdHnyKXJUO6DGKfqhViCAn0g80VwZ_dTiFJj-g@mail.gmail.com>
Subject: Re: [PATCH] ARM: mediatek: check ioremap() return value before writel()
To: linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040028_517993_CBE3A602 
X-CRM114-Status: GOOD (  17.43  )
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

Hi Angelo,

Fair point -- I actually received similar feedback on another early-boot
ioremap() patch. At init_time, if mapping a single fixed page fails the
system is already in bad shape anyway, and skipping GPT6 enablement could
leave the arch timer clocks gated without providing a safe recovery path.

Please drop this patch, and sorry for the noise.

Thanks,
David

On Mon, 21 Dec 2026 12:15:54 +0100, AngeloGioacchino Del Regno
<angelogioacchino.delregno@collabora.com> wrote:
> On 12/20/26 16:38, David Maximiliano Hermitte wrote:
> > In mediatek_timer_init(), if ioremap() fails and returns NULL,
> > writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.
> >
> > Warn and skip enabling GPT6 if ioremap() fails.
>
> How can that actually *really* happen?
>
> Cheers,
> Angelo
>
> >
> > Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> > ---
> >   arch/arm/mach-mediatek/mediatek.c | 3 +++
> >   1 file changed, 3 insertions(+)
> >
> > diff --git a/arch/arm/mach-mediatek/mediatek.c b/arch/arm/mach-mediatek/mediatek.c
> > index fd3a8834f..b3d22eb3b 100644
> > --- a/arch/arm/mach-mediatek/mediatek.c
> > +++ b/arch/arm/mach-mediatek/mediatek.c
> > @@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
> >         of_machine_is_compatible("mediatek,mt8127")) {
> >             /* turn on GPT6 which ungates arch timer clocks */
> >             gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
> > +           if (WARN_ON(!gpt_base))
> > +                   goto out;
> >
> >             /* enable clock and set to free-run */
> >             writel(GPT_ENABLE, gpt_base);
> >             iounmap(gpt_base);
> >     }
> >
> > +out:
> >     of_clk_init(NULL);
> >     timer_probe();
> >   };

