Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEC5606A31F
	for <linux-mediatek@archiver.kernel.org>; Sun,  6 Dec 2026 08:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I34IC4wu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACM2kRlp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y5f8iZFZLefiVSwxcRaJUygVKPFXUBjF6kcuNIzAJXQ=; b=I34IC4wu7oxVii
	ta5RAweSdIZXRVtRBi/+cUqQQPyMSNZjTIYFa+w3+bl+V5O/+pd7++lLQpwaSynhz30p9HNkAYL9h
	JvGBftG4erD950p7Ljs3tmqUNKjAvvARCSWIDm5CMgpBxPVCyoUjx/Retp4QPYPIx/xSg/6apVSxF
	eaMUhgfxo/xNih8zudgU/I4biZWoGuMtH629SgV9VpUIBKPOQdB8SzKLUJpBwQNic6Rarekdfhqgy
	QE+31+0/w872d6WrO+3zZVVxuX54kgWkTh0mOrfy3+bvm3Ht1aAqBxWTF1Jph1tml32Qqg7Hw69FV
	z7xlQ4xLU4IRsx8x4Avw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7hs-00000003Pjp-1STN;
	Sun, 06 Dec 2026 08:34:52 +0000
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa7hp-00000003Pj8-2WYA
	for linux-mediatek@lists.infradead.org;
	Sun, 06 Dec 2026 08:34:51 +0000
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-451a49abd8aso2343631fac.3
        for <linux-mediatek@lists.infradead.org>; Sun, 06 Dec 2026 00:34:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796546088; cv=none;
        d=google.com; s=arc-20260327;
        b=IbqsbhpbLpiFD95NJUpItIlPpKkhrut/Is+EaHSQiwWP45FnjsyfbT9u9jMoySux7D
         nZZR9vol9+369vWCmBEFgx3yEcOWmfyKw/dQE+P1c+/D0PQptTAyiJLYN6NfZw0NQ5d2
         pK9gwe7qPsLMa7QUNn85ZzOqY1X0qreAzs6ekaKuxaIdoMAzZQmDvqnGK7SinshhQhWz
         qkmVBpbtdRj7dfek5QA29SkdR2F+2emx3S3f4i+ywuc6jo8etIjxK/tchXoSAncZdJV1
         PITDG2q2J9iE+m0kPuzUbCtsxromuwYRr4hUkIvxP6xd0nrA6dKMscjmpevdyWJBdK7M
         ebMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y5f8iZFZLefiVSwxcRaJUygVKPFXUBjF6kcuNIzAJXQ=;
        fh=fAskNqRx05bGKeMp7mzSKxMnAR0z5+iaEqhaX/ygqhg=;
        b=s0TZcALTSy7xpiUp5uVKw/4xjIiNinAiLSrN8ts4k5MH9pRFjuuA/4nx0tOuT5X7kE
         v6EnW6dJGqGFDaD27iAUwp0epL04nON94BC+HA5LjeI68NfgRhNaUhP5r81tcxIuSQyj
         ew5Jd8zeOldV2FFoA2ilwHyZS/eWGGBK939j4HBPc2V9c4rcWtnaIc2A74M+mSCbBrmZ
         qx8b86OjFDfc0aRxBZ1LlYIm9RlHX+BUA8HRmjwXHlv0iXhRLI+QNix0Ov5/fd1Vg/9s
         /KgsigZXW04cZHeCY8K7nfWMY9VJQpVR0VrEahb+MIZM+tOy4RWMuA3ubltIrKtI21Qj
         EARA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796546088; x=1797150888; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y5f8iZFZLefiVSwxcRaJUygVKPFXUBjF6kcuNIzAJXQ=;
        b=ACM2kRlpsqWY3vSrs43D6jA4Z983ASroaGgpVMBCirXSIxKHqG3ZC8/aCktLLQNSYF
         6zr+TWhjp8YelAY8XWUEa+C9GIU6MAnOZTpnxhtX/3lj5HdOT02Try9AJTiaeM2PXMFa
         QzSMr8FZ4A14V5q29CDcx4NxTVtZCDemzbwZtcDHSaVDBVqfd5aOtl2cImMz3FPMzarC
         xYjix6XOlXyllXSijRqh50GFaKff7rphmcLXNAjgbzSUqCGrGK/qPv8pIsm/nU9Nf7Ms
         Lk9kLwdycRhvYUCseS5jjRkdoUQn0YWHmyXGeacr1acMu7fex9hn/mPkV28LTz6k+k/W
         wvpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546088; x=1797150888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5f8iZFZLefiVSwxcRaJUygVKPFXUBjF6kcuNIzAJXQ=;
        b=SEBpTg4itFdDa6uk3RFSLWu9PolgZVGx1ShMzuG1bGLpOvxRTXg1TfXCOd3hRKD5YW
         9gAYlb5bG8jFxDhoQfZEvd0H/eSQVQpa3n3RpvO29BQfIJzAU3axpgxSJbcCD6Q+APc1
         /E2EyKaNgz2dci59X6YDKTGRFcQNTaEeiUfqm13pjtWdBATMwn8LL6g3Q4Y0oZfVaKps
         BVeDuXTaSzJRem5rsapmMwQz0nkTDe6VAWzph9X6vWE0/vpgzHTwE58ksB2PBlMvhSe6
         pd46E7P2AdksqSYiDqiSnEOLkurFDBs3jcVa7FsF7Wrq3q4PU3nNLHPpG69HOhZBp6sO
         N0wA==
X-Forwarded-Encrypted: i=1; AL+hErHnW0SiFG3oOK1lpYJtxwC9WCPZ1YsQTndQZjR9GqMl09H+Mml/eD+Htz8EtxMwUdnT0EN7iBer6zXDOn5nqA==@lists.infradead.org
X-Gm-Message-State: AB4q+uG7UuN0Qsx8eKXretRY58JsSYK5bvKGV6Uie7EbyhRatOrp/x+o
	29eVTb4svtSHb5DTa48KRWHpu2KagEaF6LFlh0HYsr3rtrsCi3IvQ7O3Y2zFZ3YEAMuElL7fDxG
	6t6O4OAEVLtdXFhSYwo0R71ZwXu3gkJw=
X-Gm-Gg: AZFdTZdAiOsMhaK2VBX938mG81QyKiY3ZQ2Krdn2oaUrAXXAjmHCe3VSflUrmnQamUx
	mRuzEmJBysj0EnZ+k+nTc+h5QR/LN8t9K8estuR7Y94a2L7txlXNK7CZb32TWzehmPWMJsvUOZ3
	jJyah1vLtP82eocGkKDiwFaqk9IQSiMCbUXvvSUxhuu27JpqUZ5e7G4aBji6LBnOEXMbF9kmGpf
	pTw4s4mrV2BT69Zqt3lS+yOb0SqpYi3jJspUfekAiSoWf4qU9f1ts/cSDJU5KN9zGZBewOy7tVn
	BKkfr/fKhr3ufqgtjWY75wBWYQlKCEW7szR+xA4mfyQghXh5vWtOTg9NsiFvsdV177nv+K2q4QF
	WvaieNhNbMn0ekMEH7Mq/LRHRnNsk+fmq+23hW/YMxELp6DBPsBfpxBimew==
X-Received: by 2002:a05:6871:3321:b0:494:a340:b2b5 with SMTP id
 586e51a60fabf-4e3d5e2beb5mr5707058fac.15.1796546088236; Sun, 06 Dec 2026
 00:34:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204020518.10166-1-lucid_duck@justthetip.ca>
 <20261204020518.10166-2-lucid_duck@justthetip.ca> <179639218196.50044.14470548991559937611.b4-review@b4>
 <20261204235906.40978-1-lucid_duck@justthetip.ca>
In-Reply-To: <20261204235906.40978-1-lucid_duck@justthetip.ca>
From: Zhi-Jun You <hujy652@gmail.com>
Date: Sun, 6 Dec 2026 16:34:38 +0800
X-Gm-Features: Aa3M54r84uwtJg_rhGemk-fqlDwZ4KcRX7PQi2SBZgjTUcoY4QWo0_lGj4dheL4
Message-ID: <CAHGaMk_Nb5-Yti0vXAHf9q-hVFWiOWfv=KMKg7pd1aT7z1Vp9A@mail.gmail.com>
Subject: Re: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware handle
 TX block ack
To: Devin Wittmayer <lucid_duck@justthetip.ca>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Deren Wu <deren.wu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, JB Tsai <jb.tsai@mediatek.com>, 
	linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_003449_649868_C39C4D8E 
X-CRM114-Status: GOOD (  16.88  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 7:59=E2=80=AFAM Devin Wittmayer <lucid_duck@justthet=
ip.ca> wrote:
>
> On Fri, 04 Dec 2026 21:49:41 +0800, Zhi-Jun You wrote:
> >> +    MCU_UNI_EVENT_BA_OFFLOAD =3D 0x2c,
> >
> > How did you figure this out?
>
> MediaTek's vendor driver defines it and its three reports:
>
> https://github.com/MotorolaMobilityLLC/vendor-mediatek-kernel_modules-con=
nectivity-wlan-core-gen4-mt79xx/blob/7f93dfc5b08f/include/nic_uni_cmd_event=
.h#L2194

I see. Thanks for sharing.

>
> Tracing then showed 20261126 sending it, and 20260813 and 20261016
> never.
>
> >> +            dev->fw_ba_offload =3D true;
> >
> > Doesn't look right to set this with every event.
> > Wouldn't this always be true with latest fw? Maybe set this somewhere
> > during init?
>
> With 20261126 it is, and the flag is never cleared, so setting it
> again changes nothing. I keyed it on the event because that is the
> firmware saying it runs block ack, with no version check.
>
> For init there is one candidate. On a Netgear A9000 the capability

Which one are you referring to?
mt792x_get_offload_capability or mt7925_mcu_get_nic_capability?

> reply differs in one byte between 20260813 and 20261126, the first of
> tag 0x48:
>
>         20260605   0
>         20260813   0
>         20261016   0
>         20261126   1
>
> Two loads of each gave the same reply. I can't find tag 0x48 named

That would be preferred if there is such tag.

Best to ask MediaTek people about it.

Zhi-Jun

> anywhere. If you or Felix prefer it at init, v2 can read the tag there
> and keep the event as a fallback.
>
> Devin

