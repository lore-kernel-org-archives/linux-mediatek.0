Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4AA606A32C
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 15:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qxm6fd0u;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTr0T23R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=; b=Qxm6fd0uiXIgDz
	bmoGKk/Xvry5hoXS026hPK49ad1e8Mj+e3x/9AbmbxjiyXIxqwx3cIklqNBBFPU8I/fVmYcGostN0
	6fWo24ohaoFGnHvpr/iUyugnwIwJg3hAnJVlQozg4cZbFWF7tqrYZFybtp1D/lNan52DGFXu22pr5
	TVfmsJtsUrLu/QyZFm7b+dFxFdqS8HtoF/J5Zh1WyXUYQAmyc6NLJz7hkMtwvPP1YRQBFPZFZehJU
	PfbO/wMAiKdreqTL/mbgKT8mllsJ2og0Z/GcrN0gzrdo+qRE7JjB+xRNUn8ku4Sdfh5MT/KfgZuQ6
	S62hy438oPlzF0GYsXTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr6e-0000000ED7X-36to;
	Wed, 16 Dec 2026 15:39:53 +0000
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdr6b-0000000ED6R-3xEa
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 15:39:51 +0000
Received: by mail-qt1-x835.google.com with SMTP id d75a77b69052e-55eb0cae896so18698791cf.3
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 07:39:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435589; cv=none;
        d=google.com; s=arc-20260327;
        b=ODACZH/p25Vf+QXNM2navSk0q+BOdaffBul1XcFV6rqH8urq03djf6p1JQ8d3P+Mku
         BPIsO6FLJDYmeVSSNp9Afjeq2c2fC5jhlkeMGHV/shRpDB7uQVuuoFvL+9uni64QcZ6V
         FXmdxKdLRma+gXPR21Esrgn79NouB6NcxeutCaimkGC2+ombRHDhblDMEmZcYYBZJUyV
         W/rQqmZcroFKjq2iYVI6YRFHi0uam7nutZ7j4uyg8ltI8M4ISDa48AcXjtK2wkRg3avc
         vPvFna6MXYCkKuBXAyBhUPFOHCHUY198kbDMsEGbj7x56QT03U1/dTWtzVCrxGRjhwW2
         d/rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        fh=UXzgaEVT0s9NElZWE/Gg5nFfBLOKSua/NoFEhHuV3q0=;
        b=kwgrSFVQgk6+NWXNerb37nseB6N5ylbyjTeUe5vVbSeFmKjbKZwSgRfSSLNlWqMbP8
         5s5PM46zjiT5Nqrg8hrFvC/Rkw//rEQGhMCgTGRp56U09HxcgIvCLDBnW8quaFnAukrA
         1rXb2uWgMtDIvQWHzazNulLsYQ2Qty+YUXd6PzzhqRHz6zmv13xOXo0W/DSKvA+peuu/
         LoDHS08hURPMT9fdXpqemhg53Y6eeP0ME86e3YMkVU60oWfvWGrXWNnBtJ1IahlkCbvU
         fnIoDGpkbumCkF/hl2BC8MN+IhxiHrGOH4aEJ8ivbFYq55ElqUxCbX9ScEVsZAZGgK34
         I3Jw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435589; x=1798040389; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        b=CTr0T23RPaeTF8JUJ3ejcvL36PWZ0OZDINoWpcceKgI0Ny+QHekNILqWxk2Q/mxKbI
         HJfm6BiI8apkLHcLj2SzXuHmKdDnM10jHwlnilhjVxplP81M/jSOnf4OP7Sm0Gj6Du4L
         xL5nnSc4vH3tBFHadlUEiboBvnnrI9ts+0ChWTj+B96DQ4HTotppKQpnc42YbzUTaT4k
         Rks6HIgGm1hncM5p61fLzgE6Icxq8Wuo92Y0okfD+5jo9+ahyZMSaCRaOhVFl3oQXU9a
         NWJ1hkbUtKZtxQcVbWfdK10Frkc+sHybywKY6ZGuqeLUBsyYKqFWmX7e96HosSf0/k6/
         iiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435589; x=1798040389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBjhSwoOaoqCPSPKv8pZLXrwft4eQFoX6tEFxib/bgA=;
        b=jykwYNL9v4pnEGoPRny+2uw+zTj8xrh1srEa9UKfcfGMCC7dKcNasCfrEOYDPUBA2e
         ppGr9MreIF6AdM8SUZ3g4J1SXMaSuZYaZCRNSl2aTjHvyYYFncelU52vYsp5cdZIjtb3
         FAqrMV6LX3Q4Zeh6BHtwKq9L0c7Ro9gUc6rR4FHZWLmFONFGr3PejEPzwBkMpGFHbOV1
         sp2aX/WTN2Jm7jyGvDb1BLO2anw20/ZjcNKQUeYqLUXURcvbKJfK9BcnNP27xgkiW38v
         TnacZMYtMxhWKUfFsf3qp/zoHQeqWuwXXXcfDjzYZepBESmUQG8VyVA2r4ekREJf3UoW
         BHZA==
X-Forwarded-Encrypted: i=1; AL+hErERMoADIP7n1sFMqf+jjhetHpuSvFj8bzXLH6mVoCJzn9raakuJc1vksQtbn+s61LoO9wyFljzDwNlIJ9Z00g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHx10y4/F9w7qL7bJzzhbaB3Evy+mtZA3BSWljiF/Sw/4V7KMBV
	K88Ap23cV1wn7nhlQzWSokVOztZmVYETd2Xn33jmdLCZXCfqz5d5tC1hnz/sVxNORK4zsBvsIye
	vSndiGT8b+jyL6xJ3WoKO/2ftWyz0R7Y=
X-Gm-Gg: AZFdTZfGPwChk6sjNtsmIpgaA6s3PN/8sdIpn71uaQb++Up4Ig4Y2BQaqAm0m5w8JQ2
	DTxq87Fy3FJjyu6sk9ZGOODhqd8lnEKmcSSDCHJYgtEVgiCAyROcFs3VBDgpJmR+v5VP7U3WXFY
	xPaKgkUL2p5jbr0dCAVUomqweTKVrrjoEvH91HjrQbgKqc+X7ZdBEHZi5tk2K7tVGyeIO8onHmN
	zABQWZBlChWVcWNi+cTL9wTpMfDuhUAOfICEQa6T0eLgq1OGUVxz2h4+39i2JzIIn534QQNfZp2
	p1ppAqqVzsfNNaFvxQNwIwBNJLOxwjCMmInf+tiRlhh0E0BFhlMaYXk0HJlmsHccJbT5yikXqw6
	1hLyNTWRTIXLocTQI2v/2aqaDudLtK2P+GfW8M2T/je3+Cv3yTv2ScKLwK1ehzIHnnh9BIPbl/x
	c=
X-Received: by 2002:a05:622a:8c9:b0:560:4203:6aab with SMTP id
 d75a77b69052e-560420373abmr30296731cf.15.1797435588586; Wed, 16 Dec 2026
 07:39:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 00:39:38 +0900
X-Gm-Features: Aa3M54q7HcmIQoXwfecjmM-p8WFUCLY2t2wnuDm9eUEzGF6aTmZwgruBp1pHysc
Message-ID: <CAKr_iV7VU=uwkZMZ5f9c=431DvgAd5yRMwSfpec3tqj44tEc4g@mail.gmail.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
To: Trevor Wu <trevor.wu@mediatek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Weiyi Hsieh <weiyi.hsieh@mediatek.com>, 
	David Cemin <dcemin@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_073949_990147_E0D6F5BB 
X-CRM114-Status: GOOD (  11.52  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Trevor,

On Fri, Dec 11, 2026 at 7:03=E2=80=AFPM Trevor Wu <trevor.wu@mediatek.com> =
wrote:
>
> This series adds audio support for the MediaTek MT8901 SoC. The audio
> front end (AFE) is described by ACPI and its memory interfaces are
> connected to SoundWire links, so the series adds the AFE platform
> driver, a SoundWire DAI, and a machine driver for boards whose codecs
> are attached through SoundWire without a DSP.

This patch has been applied by Mark Brown [1],
but I have some questions for you.

1. Why were Sashiko's comments not addressed?

Sashiko's comments were useful. Some of them point out potential bugs,
while others suggested code quality improvements.
Have you reviewed them?

2. What about S32_LE?

NVIDIA reports that S32_LE causes severe distortion [2].
Have you tested it on your hardware?

3. What about jack playback routing?

NVIDIA reports that the current DP allocation breaks jack playback on
single-link systems [3].

Do you plan to send follow-up patches for these issues?

[1] https://lore.kernel.org/all/179735671902.5619.17136034217708297842.b4-t=
y@b4/
[2] https://github.com/NVIDIA/NV-Kernels/pull/567/changes/d6c46e9a934ea2356=
80dafa13ac0f132afe60ae0
[3] https://github.com/NVIDIA/NV-Kernels/pull/567/changes/94e6c7676f41c6e76=
025b9e0fb345ba807fb6853

Best regards,
Akari

