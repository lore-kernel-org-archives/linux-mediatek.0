Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C21606A683
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 11:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SAsYZg1o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYTgMP5t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=; b=SAsYZg1o6hSlvG
	JeYaXmtEyB3nREeKj+8WrKco6QNRMDl6D9ZNB5EJ0Vm2uiJCO/wwb1LL465sU1WVT89SfdwBTWMIJ
	BNCmOhvDkqr9Hmf7wHg/9VdX8e79v+0cmNCBgJN1qtK1GoON34x6rjSMvxdrZjv5bpUHEW4juGev4
	dnydm8jijTHgqGE8lsu1qWOd4bbmpvW9iJ5Ql/9mWkBNzHtLatm9TgBkWMVgZpD2qtUZOUWVpcgjY
	RYC6WeHj6UBcfiRlqSBPupL2UFYEAqzUoLzELHy4wq0+Yl1PErKjXj3jJa64y49BCBiLCogL00mp/
	cg5syjvBlkWFbJB/hIsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggsU-0000000Exn9-1yNJ;
	Thu, 24 Dec 2026 11:20:58 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggsS-0000000ExmI-0ejZ
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 11:20:57 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-865e37abe77so1881789a34.2
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 03:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111255; cv=none;
        d=google.com; s=arc-20260327;
        b=ZKRW4WFdeSrfNxd8LsQMygZTtvwsfvSARIG0WFepswhe1uYVl6aatIHUnQiAWtF3C7
         mPAiBOIQLDExFaBt5/Q+ZYT92pqKFOyRBW0U599RqUzV2Az96ErlANEsWUoayXLu9pqz
         btzJdHX8Ih1Ltn4TJNxAENHDRxNGu8fjWhhMmHO++I8M/jaU8cnEp3LfA0/WZRW7mAXP
         m6rW4eVKvxJgJobyS9/duLKcWoMUfQvWqfziJQe1ujofmt27H6gme0hLARhUCwBsO+U2
         LzrAfeQv5ezru1UacryDnswykvVhQVZZd5Zwhd6eWp0S8eURtMlc+75ZYxOJ6FO9lCN1
         /hHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        fh=1k0+MHjCO+ZvPoRtbneaTDbJLV5BXcfEtMrcPg5MBg8=;
        b=WDb0J5cn658DoIzPTHinBOpatIqpvChg9/85AaMkI8ncSAZkgFJb52UoNhkgKrcQ6a
         JEB4Gn8EbBbXxr6nB4M+ioPKNEp1fT1TIqg70kPxbYvlL0STOhtNrBhIc4u1fMx0A8dT
         8xHjAZAjJylCgccamMXPDW4TGeWMTSiB6lJOq9aXHcurj5fbN51qb31jtf4UKJ/oQ2tA
         8NuMHP47j/Guzz3YuqvTfu7VCgxZ+5X0FTSQyhZ/Xm18DiqjwYJBKRaNZV2MA1zN+dvD
         fRmm0haz4EpIeZCG3YytDfWGBB/8FYN38YtsLpnJ86cjikBBtj4uYaKoe4EUKV/QBNNK
         cVqg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111255; x=1798716055; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=SYTgMP5t5MvQPeW7Om7cHDkO7oxAoFD/Jv2wg5RxKDUsd1d0GVHJOEIeP932IbVR7w
         u22EDbCD2Jqt69Ln8+VWECq2BqA89venb7piua2YtNMQqALiqYW4qvyjTnCkuQQmbdWj
         B9PafA0lh4++kgIFVM/NPVb3tKVtH+zRhGOxAaZ9Wt1YF+Whmn0BMAOr8IuCGsPfEqFI
         vSBOYLHOLsM7BApkLbv8So3WUGWh+SKGxh2OmU87ik/xjTV54wvWCRr/t1uofJ7au2IK
         vfCQxfSJ5uyPhN6jzv4/VelLtgW2cAh+mpLY7D5DPK2kwvsmUBTlS6MWD8u86GX3whV+
         f98w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111255; x=1798716055;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVE7xvoOwLexrFYML4hvmOP0zIU4Mfeu3KlvmgCOoDQ=;
        b=f8Mtbw2nwWTR4Jj/z5LhQrCxoR1cGv8HJTJNPP0Xcv93dNtYsTFhusp3fthTt95VBD
         yHrXPjN8ajMl28I0eF3kcM1ZER2vxVdyzP1j9AjmMb38J2IXdCTx5JkvB/+oGlKx0xro
         AVPyaMgwWYdQWBGqbhVpRuRWzh2bk04zPCw+VZwMuvTtya0Ev8Pm/Cy+1NICUd4T3H/N
         Moa5QNDofzGnwQvXGt1iTh9vmtq4RLhZAoojgHkAnnMizU6+OEgiriovJMyZQoZVBgII
         AvEAkpBweyj8yAqkJyv8S1BQX/VklPk5MJSRWfoWAlN2KIMlzuK6tkHwN+/UBe/YU3gv
         OD0A==
X-Forwarded-Encrypted: i=1; AL+hErF/PmAFGXHbE1EKeZuJFsHa3Yu9iyAQ4GYbuyjHPVZg4n201UCc93H7RKSGFx7WUxRFvq79P+N4kTPdfLJzdw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFkBRu8igS8aMLlsF/7klAQ+g7Rg8ZFDkWyMa3lSt44iYP3e9rG
	hK0BHmWQL6aK5zClyd4UN8X5kRrh8XiFW8u2zKaA/f3wCU3X3XlgzBixRyjkFZai1RQC+MDW5y+
	nMYZ7bBpELzyhC2u9B+Ems1KHtC3E2Oo=
X-Gm-Gg: AZFdTZe0QgYIvpJpYA542nHWeZvYLNSZu+bE++06XfbADQeK1LyO60i5q8CNniL9L2O
	U5ek9tVak1Ldr3AONanKavKVuGY0Mc01tiKErJ1QEMAX/vZkk0Hm/SCNgD8RUH+H2AZHY9rZfhw
	64WiYv7st3+lAvBoPaK12LnXA4KI/X8St32II7DkIg/hdrQW5Nkf+KXDph5hj5w8MrNE9X4FkAR
	SE+PbbSWe0XApxko6yBmqEUr/kmsYS1E2iebbgIEhqjzNrlaN4IUxcNFrDvyj6XsUpqNRdDYKq3
	3xH9ED6VBkgE4Od/bYp/XfaukRa7v8bJZRDlsMRZ4gITLcoSzil6XYWjJt4cCAE65W68xPZdJvo
	3UPFiS0lfl6EneCnRwp/111gg/sRkvzHtT+verxPk0E47xaVJqV9CN5qxuYcXez+xvn0n4Asmg/
	Iq/GMPboWgXw+8jbf/OBxoRZKU
X-Received: by 2002:a05:6808:164c:b0:50a:6fcf:d287 with SMTP id
 5614622812f47-589a3345400mr8465557b6e.37.1798111254896; Thu, 24 Dec 2026
 03:20:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com> <20261223095529.953352-2-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-2-akkun11.open@gmail.com>
From: Chuanhong Guo <gch981213@gmail.com>
Date: Thu, 24 Dec 2026 19:20:43 +0800
X-Gm-Features: Aa3M54pW6aKVwwCkbC88rTf9bUIib1fhc3GSKQad7_dTLBRljciQF4VpxZocFxw
Message-ID: <CAJsYDVJGSQSTKX+nzA98CZMzuD6CPSHzOC4Ngsege-+UJ6_3og@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629 compatible
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Ryder Lee <ryder.lee@mediatek.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_032056_234990_D2026479 
X-CRM114-Status: UNSURE (   9.66  )
X-CRM114-Notice: Please train this message.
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

Hi!

On Wed, Dec 23, 2026 at 5:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Since MT7629's TOPRGU reset layout is not compatible with that of
> MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
> controller support") added dedicated reset support for MT7629.
> As a result, `mediatek,mt7629-wdt` is no longer compatible with
> `mediatek,mt6589-wdt`.
>
> Move `mediatek,mt7629-wdt` to a standalone compatible and mark the
> fallback as deprecated.

I would consider mt7629 wdt hardware compatible with the mt6589-wdt
driver, as everything mt6589-wdt has is available on mt7629.
You just don't get to control the extra reset line without the new reset
number patch.

--=20
Regards,
Chuanhong Guo

