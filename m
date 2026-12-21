Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91911606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 05:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sU0nnB0X;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5mEy+5l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=; b=sU0nnB0X0/IsVXiR1QK59Tn9Z+
	ghHOlmSMMgp4Hfpv+4V/T5cQE5mXvMWJnhCiqvGUx7R+NMBg7AyFPJs7BD8Ovmcqs+4blhH4LmwJf
	8OH9RU88q8QKw8yk5uCFcnP8Nt49uBBxR9DNCo2qNLAPvL0YEuaJGqnho88GgS1u6LqzO8Gq5AyZw
	K+N884issXO5/I3GpLlz9U8PEmdjskb0yYvBBZg/YoInsLU+dBCHLdw+ArIm1vqx/3yUiStnKR4I/
	TKcLf8e3YFMr4vhKDTCSOiJ6chgE8uZeUZFwvDuzimbN5pUi54zoqmSqBqE8qg+4B14Ggd/bzBm0G
	wcY05BqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVc0-00000007BmT-16WJ;
	Mon, 21 Dec 2026 05:07:04 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVbx-00000007Bld-0quO
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 05:07:03 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2131691a12.1
        for <linux-mediatek@lists.infradead.org>; Sun, 20 Dec 2026 21:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829620; cv=none;
        d=google.com; s=arc-20260327;
        b=ULaTf3sNp4LpReA8uXfCQ28anZnPgcoPWubQ7dBbj62kfZ5Lv8rdun1fJGvvVyFvGC
         boMrWc8sCK/TYappgy135OZ1A59uX3xjIy50/TTZ8TwVTm9F+efEBdBjUqctCpfP7j6h
         4BbvVZHU/UTfS5Wes7VjP9TWAEHfovu/L8kc9RtLdMwOylPAAnUi4/cgVp5ATK7emhTx
         ecYjT2AtUA7BhvXQhsFkgll0D1dtzjqERiM9UAt85DuSIsaZJplY8FprUOXe4Xjy6eC2
         bYiY0UL+AgXd0WHUBZnR9sFtIE5TXfArkbOo83U4gOWSYc5A4lZ5L2UbvTPxJUM/HTCy
         T/0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        fh=Fl7VTyrv53j7VV8q17zj0+FcYEAaQ8UDVbUPVF0jqyQ=;
        b=jtbnYLQyWrDV4crCQkP1IdhDfDZX83ZeHGDB/+FXYl3DRaZoRDTWxp9oFhqe+xv0tr
         IhZ38D45XPDb+KGka8LxhlrbomNCXh9T3s1n6etgcdCX3IkxAymnMzu1Fs5fZ7MDiQB/
         WZBm3zhMTGRJ6rfIuXhwxp0pcMRY1ONzEbzx2ckIBBM1uyl0e9zqqeMQHTDi4/hP2k6Z
         fd0CO3dPwdFyGZtJj67SLayFDe1UEQGIdGyQlPJa2U3UXlaJjK6lPpgBQ6+x9zint7PW
         KQEBU30wx1a9ucaWlPF9kNJOPJhcongWCzmu5iwQpP/F/kdwlENGK3i9j363EZFEvFtf
         Iwxg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829620; x=1798434420; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=U5mEy+5lM/LjUaWxIXtsya3CdZWkp5mtSEq0jt21ANJkkjWPb2IxOEgikSQooje8Z0
         1CWYaD8Vva3D8Guzv0L1wUWwtkN2HpyzL/FxXQ3FSAiaQ3MHJP18dtqaflawQYbShkiM
         P8CF2nbAgqT1Axtvs2MCXYJOmiA66Kicen0sdnGL8yndhsdzHOyKciTejgVsXFyFJ0gn
         j6o6JWTZCoNRPUxGMYrxuowQzqL//3ZGovH1UwvdDDlte4arYv7QNXOnoJc8PRybROE1
         ibJwniOP6g60y5H7X3GRPhe/4ABnvhbaWr5k0k+hu2Rx7x4E66kVSMADdG1JgTE5+GIX
         HmaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829620; x=1798434420;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=Y6PW0AyCSI3DgBXTKubdTBN8G7weilUikY26OaFZYjFBv9E1GrSe2LxSd16/dIKCss
         ATAuG4ds1+aMKLuHdQDc0qxjDGPKSjsu+QMDMxCYAtxbUvIysodwyYt51IkLprvpUz4d
         K/y9dkOLPPrEboca8eNkMfXsQeet2CKBUtvxhA9RWIKE+h2m4E4IOs0HVOditcvsziLp
         ZsZof4MEPXsAlxnqvXYKOEyYi6m8Ytzbu7PnF/k3gpzco5mHltubbatHPT04FLkhQL1Y
         sKEXhalvj0UDXtSJFCKF2GHpA+lzRzHMaP5uhWXisvZMtCQZfPR1hfvSp4/xzmTFL3T+
         vDXg==
X-Forwarded-Encrypted: i=1; AL+hErFrBD/uxWGfcjWnjt9Ft4zEYsso49QJiYoSQSac27LRs+XMKSyLgtQzvwxmwKFaP3Sa6ey5lrDiVUApM+sx5A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEPeDB+LjuamIfH0T1ks9mhupN0QossV7Iha8CGLE3FbPQVvqWy
	LRFpXKEU5JLrIR87lgKC7FRwb10dRlYObJSZeS7nQFdASjRx9xuEUixnHx9wEqGfrBVy53+XBr9
	xbIbgs0nFPSKfxBppj/9FhMWOI/KzGYs=
X-Gm-Gg: AZFdTZd8/2USvYe8NKpf+IeOKVa76oyaFHGgPdXFCil4BQPxOUVunEx40ApKM1OJCb5
	fpY1bSbLgwiK6RaBVoB6R03lj7M0FbOm8GYdCaySKpGpK5dSuxDtTskDEXSIps1uvtrV3Xc6l7U
	kbs8qPZ0P4x2AJAds7yngQoABfLsnaWTLJvPotarVbmbWm+s/0xnoQJNjMwmlNYNVhSZh0yoG5P
	dPaGJ4ZLnqdkYGc28IGgNROSjrNn+IrE9gEq7Z11Z8AmM0cm4ICkxODRIFSrlx0Dn0Vz4dCfXqs
	CsnpCP4RDreGHofI9mpH/fM1amfrdOntMiKRZnAvf1+rQwNPi3e2Lao8Y28AlwWbiBERv4xo2js
	BCl21kBwRflaVMAEzcEU8is2VzOMql8DxKCgQ/eMRptRGHAxRVQTaV8v3KGAOI2Up4mencPrsLS
	YDzu0CXp4K1pHZuAHj3Rp1a8p79q+BYlhmu18AsDBJj1EYdCwKrD1PS+E1ZguYJta+T+Lhrg==
X-Received: by 2002:a05:6a20:10e1:b0:426:56f3:90a with SMTP id
 adf61e73a8af0-42cb399a957mr4945480637.2.1797829619950; Sun, 20 Dec 2026
 21:06:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com> <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
 <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
In-Reply-To: <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 21 Dec 2026 12:06:48 +0700
X-Gm-Features: Aa3M54r8ioGfjmdSd6dcQH1b4qys2k_QjP9hTMuxtMdeopIchIlmUscqmfpusrA
Message-ID: <CAABR9nF6EEUwfVK62T5nqZy42Dvur9u23bFYq1Mo+gQjmVJJqQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_210701_247588_1E0048E8 
X-CRM114-Status: UNSURE (   8.27  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Venkat,

>
> For v4 I can catch a typo where it actually is, in pinctrl-names: at
> init, dev_warn() for every entry that is neither a known audio state nor
> "default". Would that work for you?
>

Sounds good, please go ahead with v4. I'll review it after Sashiko
has had a look.

Best regards,
Phuc

