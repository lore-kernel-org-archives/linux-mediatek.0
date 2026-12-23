Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52269606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 08:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KhRhZCfL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sd4Z4tIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=; b=KhRhZCfLOekaXf
	gUxP+dMqbrU5WomTi4Mtuw385ORYINIUG+GbGre5UJtrpbSs77g7LBfaXBhBmxP4DMXbu8vxCg3qc
	8EXKIBDGH6cQjjRYSQ3JcpUeBbdgFYPnR9GByLWXKcP7N+ByJmy5iCs2oXcaboOYi6+xIm2Z3YftO
	GycjigIIgTEcfsmHLdIU4jebsPYuHu1HHWYOU668Tnvte9nvgYCnItlgV3BFMNuZ/Tf+7LGVMixN2
	t6v88h8WvdniBIvjO1QF04Mgz0NKRdIpyXrKN/0JtkFXqh+sCDcphUj6i+Sb47RzjTk0bMiriCC4E
	T5/5HT609cl+tKJRVcIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHuS-0000000CpIG-419l;
	Wed, 23 Dec 2026 08:41:20 +0000
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHuQ-0000000CpHa-1CgG
	for linux-mediatek@lists.infradead.org;
	Wed, 23 Dec 2026 08:41:19 +0000
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-5602618c178so15209881cf.1
        for <linux-mediatek@lists.infradead.org>; Wed, 23 Dec 2026 00:41:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798015276; cv=none;
        d=google.com; s=arc-20260327;
        b=n5Uf6pFUUr8UHbhi1VgddRppdxVxJdwbb5ZlBCSRIOsUBtmXf4Ku4ZJyJcv+NRsMB9
         Ae9nmbPVOeaMG8Lwz3DtAZS6Ou49LHwM3wMXBzMu9ltBIY5K9v0o08siN/L2Z7Bzcu0A
         HNpATU4bI1hNObmHCbQ0TxIxnFhbkB3Crt42KVxOdlvIpq8FAMXkqSNfEqOnUg9Hpud9
         6pnc3+l3zAMTscThYy/UtWgLUwsbs8URbnmPoX6Yqr2ajqebzzCJUqsRC+YxmHtVQmDv
         AMJ/vp+iKbSkkgoiq6duHkENlldqROW8r2E/kYurRmTri3UAZY+lS26sp+QNAxjaeham
         b8pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        fh=1mfGJPEYN+sTnC9NT13EtdzpxdubhuRz8AgURHdmLYI=;
        b=fjKmbdDRPzs1jhsYd0HxhuKFK49VDuRYDB3A2j1mbzIMNgM1Tl0irew2T1osDDg/2Z
         ST4hPFsAzfZBc0Z8ERWbGCx/92lf/+EfsGmgLXYWK7U5bcqMhi8ET18twDIuIFE/OOFw
         r8C0MeVSgnrAx3lJWmWT6rIunGUqsvauinoxYwUZidBI7QYvV5pzyOG1pUXLFukUIRAt
         jjQQ06aIIlovZCqQz2YTkgDO8ji4x2RVY9MAJHhiko5dffH9lHBiBv+bLacRJkr/LKPS
         yhpR/wB9U50fKQxL1y1DVLhQd4ZgecKS6WoGMn+a3U/MV4kAE/jOljK6gMbzeuZshZ3P
         GE1Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798015276; x=1798620076; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=sd4Z4tIBmxK4w8uvjAlXuE+XHzqrDyDgHBxcvRMF9wZX76pbpHWttuDxTZHu5Q04Qh
         dQHCrMphYlLGEBn00CxhdJpWPlQEBNyA3+iMbnnIy+5A/DftMWQPxk0RrtekJt2TusEC
         is3pa0a3jWONLMxBp+uvYippUxcjolsWu1XgLxAU9JGY25/BZd48Pbp0bhwvd/1EJW7X
         y6jUNnHsyOIz9+MnTkQVnD4u9K9okmRei5Syxqj76evEjoel248ubfFXSRMk2NfYXyG3
         kyfSt2A4+E2gVdjQ0Yb0R3TqxPnNX5chqO8gHx+rozZNGcpwSl1HAnuVWHLEDoUlPS9H
         DUlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015276; x=1798620076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4OTv+LegNyQKA9ClgXtHmITEgh3pUasJv3UAydMPQyc=;
        b=IQ8INCocqmcN8Hnr4vWvlXxiXR/8n9XRHimkNa6Veol65obbhbEAwuyxqXmC/5bOXQ
         pK76dQ8mEK+wvOJ0Dql5sdmm//LzaSM+Fux4STb6gnH7NTTSmmaFEoHLI0E0Ezwn/rRT
         p58BUIjReOMqiBEmNeF2M6WY80OhOqGbrBJi3JTnCLhRTY+wAGMdiOB6ZMcicemHx5ME
         /kdEUxiO7kUgShRgEhyu+Lxpwp4vGI84Bd8UkjFg+QWrFY8GRmGg/SZhblEKxM8HU9cw
         Fhw9jzTYc2Yc/uYdIvvjazgBWotuj/AX401Nyhc/06jGLORW5mzgBh++3Pa1CJQfAYyy
         ICrA==
X-Forwarded-Encrypted: i=1; AL+hErHKeqfMXic2Cglbniw26XrdKUAcdrSoCNlJMdg8kIIReEzeoDNnmTiO7+l0IYjGFzhGt3i/f13Txq1sa9AM5g==@lists.infradead.org
X-Gm-Message-State: AB4q+uEe+RKAHlkDxLS5m7Io4Iq884Uoa03c6Fp0B2imFdTEQ6iFgZ/o
	7kQg4EVQMwTq4wq7kPdq7k6SJDNi0lYZHlbMCde6kRykE594UrCpUg8voQyQ/JnS6W93wUC4BDe
	8BbFVd4J7rApxuF4Lg/X+fg4+00Py/uc=
X-Gm-Gg: AZFdTZcHP4eZ5itOoUD0Wkd1fnvCOiIxHs34CsHuAe4EfWO5UiboTqpS71TkfavIuDM
	K5u4+YKvsha9C8y/+sm+CWZGorIgXQc7JSYfc2N7Pvkago0sQlo/AM9w+wFnWwiTq4hnMPCzh+E
	jXuzs2yUl/QVuKf6MvhTWi/GD2D5rV52XNxMl37r2LIqn5coou2Za4jwThEEwT1zG0NvIxhuG5d
	+vuEAwdkDaJZvD4Lv7jJmDTka8wqO4ClHAl1Z/yckK9VCOXnB1v7TByJup5vpwd38mB8eiRBzjw
	a746kqLs4SlyJPSJpLdX0kfWvX0tk/6bfDBvDKo45jYP6NXqCMod9OWhAZeG/8QHBTOuND7a8RK
	6z4TMz5SeRbSUYzvngDfIcPwGB0io/LXPH9k6EGRJUp1YNi/yEP1KVGm09L1OHHHOox3p9m5oPL
	M=
X-Received: by 2002:ac8:5f82:0:b0:55f:bbc0:7d22 with SMTP id
 d75a77b69052e-5608f525c8emr92473731cf.61.1798015276636; Wed, 23 Dec 2026
 00:41:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
In-Reply-To: <cc09e1bfb22d9a78df97889ccced0fcb39903305.1798009238.git.ryder.lee@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 23 Dec 2026 17:41:15 +0900
X-Gm-Features: Aa3M54r1JH_EmEgsPOatdAkkkP4K3N4fLkz9ByWqdguP8cxV2nz-xJ1YJE9eFe0
Message-ID: <CAKr_iV4Xb+yB=UP3sq_Jdut-pxSFeuT8Yf=aLuJFLJ6Zc4-FKg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] watchdog: mediatek: add MT7629 reset controller support
To: Ryder Lee <ryder.lee@mediatek.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Sam Shih <sam.shih@mediatek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_004118_338397_CA5147C3 
X-CRM114-Status: UNSURE (   8.21  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ryder,

On Wed, Dec 23, 2026 at 4:10=E2=80=AFPM Ryder Lee <ryder.lee@mediatek.com> =
wrote:
> @@ -68,6 +68,7 @@
>  #define DRV_NAME               "mtk-wdt"
>  #define DRV_VERSION            "1.0"
>
> +#define MT7629_TOPRGU_SW_RST_NUM       13
>  #define MT6589_TOPRGU_SW_RST_NUM       12
>  #define MT7988_TOPRGU_SW_RST_NUM       24

Please sort by model number.

> +static const struct mtk_wdt_data mt7629_data =3D {
> +       .toprgu_sw_rst_num =3D MT7629_TOPRGU_SW_RST_NUM,
> +};

Best regards,
Akari

