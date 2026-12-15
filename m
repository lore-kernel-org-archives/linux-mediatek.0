Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04051606A321
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 18:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0niUjWMs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t0xEbgLu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=; b=0niUjWMsB08/Aj
	vVrphEtsuqZBthg+IuIHRSBBq8X1tWTLlHPo/XZWDEeuO0xiaxLJIPdamikQOGzartx6P4EeegFyr
	E2YCEoxEnuRv41Dar3498DJ3z3cxxIPy9HqRETt5M7P5s37K1WLJW/srGGNF+68hge7N+u2XQrQ8Z
	LEIqGndzh8qAtBXBL1NTka+CLGTXqfHJ3q9qzc0wI5uewLkMSQMz09GZzT/JjEq+Q7l7Zz/w58ll8
	NWCFZWE7DQLFbt3Hxg9vTCSwEx0AnrDtondhsgaQMoUpsB8Od4lCBv8jJZJL9RUPktIBCcGglYrZG
	sRzHbcsI8sFTVspIhZmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWyh-0000000BM3v-2Be4;
	Tue, 15 Dec 2026 18:10:19 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWye-0000000BM3H-2maI
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 18:10:17 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-94c71ef500aso78059385a.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358215; cv=none;
        d=google.com; s=arc-20260327;
        b=dfkSbK+G0dOybLdnWoZiAoheaZTCITE2NQI6vjE1ftGf/OcmmwZ+Da/DvvYKJmSSLq
         Kys0dL0I0rN97rjKksSP1S3qertSoD1qT2lrnxUJgbEoBxWrGSFz9/hJHSdHb0Zb3DDg
         Gy1D5HxdB1aiC2Tz8qJ6cc5Fx6ZVISfDfvEEQiPUOurDPp0jpPsvGrZ2ibnmNt8KwUus
         NmcLSD01kr70OyNFSd7e71vbImh6aRg87Tq9gHqlxjqtGD9WomD4CJqnCpbM7RNdGgZL
         Tii17XDyHpjv+zjX2kpEwD0W9w/stSdNZW5puLL6Pi0kv/7r/0bnPM5+p0siwj1DCxs6
         BH1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        fh=JcWExelOpGT11/H7MrYOf0c768mZCxzBpFeRFQwNvsc=;
        b=Ob6FYEY8YNoIOZhbAr9isPsLlPMaoHtt31gh+XvbUfqtgXdibuGnNmP9DXpyoUUiSU
         K8LCLY6kBGyHPdM0mXSAv1QuBK7JPPr61CEjnFwStU4LIj2jI1wh9rzeBf7n76Bs0ULj
         nEfPXEdZHTA1JiLzyrpMiiouT9yyvr9I2pTFHK9L8IUsUtOEZcoXC+opGBWjPMJjAqN8
         pJfVdcvw55dvfQwTXXF+d5BZAJLqqyPUqa79LX7WEcEKG/8RLjADMh1oWygKamkaNPAa
         UwSvZ1BwX/5gs2KuyhgD+CvbCBqlh9DL4kwumxdZtTXHIc2YI+LHx6Ir9ytbRhWkfdg+
         UnIg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358215; x=1797963015; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=t0xEbgLu5ogi4CDoSCW8ethmTwjJHTXqtL+gXnA/OUZYkwtBBAfp67dbj3q3mFpUV5
         GEidEt51ee6e+Lk0FRtdCYmxsYDGSyxMmmXT7kCkqi3Gk2gHDYO3SNKE421LYHmND/qG
         Hwpr2wTelRYrdDm2g6up7e48yftgHHAvU+l5fp2qpIB2TEUCHfs8+eK1I8R4+cAmDmyk
         2f2QbPZo5zlr4JB6ECLmn+ofDYo1ISHPlgVgPxXOgYDAGzXF7Jc3BH8vmWnpBWcFpMm1
         XpAbsCHF7RO3Vt38QPzaT5e4nwWOuWm3BDc9FIZ3aSgaWh7kDlesenKe15twOEhZtHEd
         Wenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358215; x=1797963015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=u9zL8LbxnntoNOYziTk6+m9a09KnotXznWSvLIjTB4U+QzO47goFHKtWLu+dVSbBRX
         02gBqxB0zVOUB+AuTSqx30VXER6aWvE963i02ogjYdN4bZT1NJ1l0XTNnPdHA+lCfCEs
         35ksAPca1tq1pAWIMg/O4ESqpVvXN/o0KGMiGIGtzUe9oirMJECE3OzFseNli90nZokq
         0l41KEzG9sfZYevzzozL3S9UPaT6cCUWo2uGxXgsKHG3RiS9bO4LKbwFmJW6EuVJ6hrY
         QmOLX17W2nJYbPxhfnInSbiXM+P5R30AqUjgVSOD5+8kawegibNiXHvlxuBh6syhFVCz
         EiSg==
X-Forwarded-Encrypted: i=1; AL+hErGlJ5EjdDIy2Cda1diC1Tviifq/6VcHxextgoGKWCZeWsAfxASon93E+B2BuoX87g9Cyn7TT8zbYHS0dBQmwQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFlB/BxVeQSFfjsx3fU40pZdiiWWvmpM3oQfdwY+VWrA793qf5t
	7uF0M3/USLBJW6E66RjatbGfw82fy6inXzPvny/eW4n0Zf8jycs/PZ2+tmUvajWXFQmF4txVFOm
	4JnwLTxU27vIrsC23jr3H4LHMD9gOsSc=
X-Gm-Gg: AZFdTZfRsZ/DP0vZTmPXUsuErxOGc6UrWrf02kudg7GgRIUXux6UDLHsPrv/V5Tqy+l
	HVlXJuE3V41vonM4FBqhjtJDkwANELoWEvjmgJOXhxyoWn+WNb7ovUY24/l2gcYTN6UBPPTKozY
	bnBQYvfWicsVXcw4eQN9SgzMC+3Ih8ra7zLorB8g2v6lqCwzl28vx3n5Mp8PoRa6z8f3/dyEVeD
	nda18ossZMqebHA0gWsR3asSpd3gHY3uh9Njg+7NWe72MUFs5RoclSz82SXFt8I/QcRY5bCDGnt
	MifNKdFZ/mf9uPfrdES7+gg+J0Yv5YwiGvvZ2VYJTgdlisT+LjV96DSNaLbUSYMDZQ4vMJ798GJ
	l7rrlWTPqnPUdNyxZuGX1zfeP83onY8hInB31w506SrlSdzjpMdY1PB0=
X-Received: by 2002:a05:620a:4505:b0:943:e946:8c6d with SMTP id
 af79cd13be357-94b00314657mr2031829385a.72.1797358215157; Tue, 15 Dec 2026
 10:10:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129014745.3375923-15-akkun11.open@gmail.com> <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
In-Reply-To: <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 03:10:05 +0900
X-Gm-Features: Aa3M54phskGHR5hJ_avnYX5sRs-bHJn9FGUUcVOW9WtTwIlpHwXb2bECodjWnyI
Message-ID: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: angelogioacchino.delregno@collabora.com, bmasney+clk@redhat.com, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, jbrunet+clk@baylibre.com, 
	krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com, 
	miles.chen@mediatek.com, robh@kernel.org, sboyd@kernel.org, 
	wenst@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_101016_702805_B1FEBEFA 
X-CRM114-Status: UNSURE (   8.92  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 6:56=E2=80=AFAM Ryan Brue <ryanbrue.dev@gmail.com> w=
rote:
>
> On Sun, Nov 29, 2026 at 10:47:26AM +0900, Akari Tsuyukusa wrote:
>  > Migrating the MT8173 infracfg clock driver to the common probe/remove
>  > helpers stopped using CLK_*_NR for onecell data allocation, causing
>  > a out-of-bounds registration due to an missing dummy slot for ID 0.
>
> Tested on MT8173 (Amazon Fire HD 10 2017): v7.4-rc5 with board patches
> and the mtk-clk-for-v7.5 tag merged in, KASAN on, two boots each way.

> Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez

Thank you very much!
I've added your Tested-by tag to my tree for v2.

Best regards,
Akari

