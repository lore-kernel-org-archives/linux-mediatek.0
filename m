Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C3F606A322
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 11:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZL0fXwKl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dmvsNalT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=; b=ZL0fXwKl582Ifz9crspYju78iY
	EnVeQoexymyZ8mT3mhiz9yjUwbVyzyscIyXs9hYZwzQO1oP1mO61W0QzVTJRUAKD/R5cp7Cjl+MGJ
	d+JSlt/3Vk/942sFiSGZ1Gsi6ihgdR0jXXxCO/wLm9lxm/fvbtUBibcmmruLHQw1KQbg23Y6DatSW
	kF0/hZLSd2imU2cMGecI7//Swribxk3KPfq8wIwZsaTdVg6m6vh/In+Y2jc+eOvJbU0Q37bY+re29
	X2tv5zSvzlCe/ckC9iT0O3xSwd465CJTmexfsDCiUtdFCRLqlSy5pfbdZpoZHpJYxGxPoZNEzlI/S
	4MziQ+0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQLV-0000000AIAO-38mx;
	Tue, 15 Dec 2026 11:05:25 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQLR-0000000AI61-1fyZ
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 11:05:24 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f066274caeso4178885ad.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 03:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332720; cv=none;
        d=google.com; s=arc-20260327;
        b=rIh6wu7G4VSfgQiLVO3DrcXPP4YhBfC1Sso7Tf96lxHrY3C4UVXfPn7iDh/J6K9juX
         k7NWVJz/qfhlGvNk4S1pGOIu7Tjc7rne+bjVNBF4bB9bqUDYt/HLOZ6zpEOumpFuj7PE
         wR3f/7jTIct0SRCYvnDq1sx1qzyZAPacDj94RhwrR9XI/zdacd6Jn3uXAp/dsSbgEwyK
         zdLKaQGxLYBjmokcHDfMrixSelk8oeEa0eIl6N1EjqmZ4SDqRdKGbCLPzIb2nUrXPYy9
         h1mthxHk+ojFiSGFyGMt+AN4+GPxsmVXhs5hdksAApW8GBURQzh7nHWjOgwxbRQwsD1t
         eS2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        fh=6mvQ9WdRrcld4zg/wLVdcauoe+K72KGQyRl+dQ8Cugs=;
        b=QEl3UwrEk8R4NLmCBOpIxIaaF+6nCXQWj4kOIxVHqAH07XlBD6v1z3u5heXmcXjrqT
         UTn6u6KvoYDpk0Kf5fhcZvthr3q/9bHBq0P5cppylZLSw6+YdsVdY0NglH/+dpwbxkvM
         hSh4N6BqxPFURyAJ8Qztk/fsiILQFYFivgkPig4+WGqJbzXEl3VSbcBM2MNe5GL1K+cT
         u1gluTsqvUTbn/WwOF9r4NygYwOWMalqu38se+cEJugyeNf6/DVXfbazCDMygDizR2ZD
         sm+0CSMUyPGLcdNxBC3XZEuGu0xNclw7x3l68jUnDXSIJno7CYytwbjZWuwAQyHcd4h2
         zkhg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332720; x=1797937520; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        b=dmvsNalT5p6dDN3/sgENpXZ7ZQNXkWJGYnEWnmMqmNuCqeNCUX3khbUe4fGu2JAEcd
         pvB/ZDkqIJuM5szPZzVKFO6QlxmndlIrrDOOnL8gky2B1BNheWlpLV9advL6FmfBq4Ww
         WIaoRmEt3CzF5VsUDQYurelTno80F+Vn/LHOBNvm9bMatxajoNtAJ7SPyuAhw+4xi/c8
         w9JyGLTeXu+49jOCSZpIP0jbZmWtpkmXQ3tpukJ8ZJ97lfnXPv5s9P8OrmnDwxJE7TfX
         ycuTt45/HvFztMGv6bUJI6tas95FE02RGHVlT0fsazTD7Xw4RHIwHKYpYfc2fWYW0slT
         urCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332720; x=1797937520;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        b=nHPx2zBm1rdOItrmecF42TNLej08GPzaNS6TzHv+mJJYlQFlCAZzjr3Bt1aL+Eg+iF
         ijHk6NEjHQPHLBC/wCY38mDf3ieuAKvU7XcsoZyqlGFjoGEgxADrb6jo4FxMs4DojkKo
         SiR26YOfcAC537pqMws/YgCv4yISuDBHIczulErrhSAuNgyRq91BUfhV4Pj/PJw+wHMK
         m5oHld9oUCpXtNkCA96fqwWA2ujfzIxPUZeC6T0ChJc4sfb/kjik+CDFZeft6X0JfVen
         /szOllGVJ3UPqoR7/y86O/VzlL+mlBqXMczEjwATPz1ax/UxLQv+qa7O5c+bcJtzfLm4
         xQTg==
X-Forwarded-Encrypted: i=1; AL+hErEIMkq5vmzdufPVZ+u5Plx7fMQZad/2onXJazLecelvrea3t0IcnvxYsrJ31blnMG0zS6uRVE9V5j7kkW45UA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFN6pXe4FkX0+hq82HJKAgl0cyMRnerizLGB+xEfipTPcD0LAnO
	3MPdHrrmZj/fONewdVBSAG57Z731sZsY3FdpASTSK6X0BDM+itPeahSyO4mOru3f2gepn/cjQIi
	9Z3Q4QpOa/KkUOQkHJdL/VDgAIHW5YBmi2ygm76Lbv7hc41CeO1pHeW8=
X-Gm-Gg: AZFdTZfGFgPyxUTx1/aXCGy7RIkH0LXcRt8W3TIZgQXyjIotZQzPnyYRyzRzLWuNDmh
	BnCRvxFfzAwH0pyO+kMq7THC6pvBQWgWn+QuwwaaOSOcMAahkkEoxsYjV359+d19vB1CTiVzALQ
	p6dcbeek5huEdDg5b1boFzDWEG01vLRwGU2NEvuYH3KfjSola/N2NvihNYU5zSnJL2PpRvE78/l
	NcOkkvUIqokQHM2ZURnY1Zum5L+X7LdxhmTa46FQS5SDgjA2GvzkzuJHJrbPH0zuql8DETgxw3c
	qrcrwhtfng5fCkvrh++fEVlEJZcsbeuo1lq58h/3/tmKsP8OcCyEiPcPddsRQFEwAcYqHIDFlGc
	aiEVyhEXVjSYrQGI7sPwzqnLj3fWhPBiU1pD700QASrWPG1f2RXrf5Bl3
X-Received: by 2002:a17:902:da86:b0:2e2:d09f:d770 with SMTP id
 d9443c01a7336-2f4a92cf467mr82361575ad.26.1797332720264; Tue, 15 Dec 2026
 03:05:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com> <87pkvlovl5.ffs@fw13>
In-Reply-To: <87pkvlovl5.ffs@fw13>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Tue, 15 Dec 2026 12:05:09 +0100
X-Gm-Features: Aa3M54qx6g0D-TiSEE50J3VGtW9JhUz_0kk3h1FVu5-svJNqwBhSUZhmILWrkvU
Message-ID: <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu Rendec <radu@rendec.net>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_030521_454776_1C3FA23F 
X-CRM114-Status: GOOD (  12.10  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Tue, Dec 01 2026 at 16:43, Thomas Gleixner wrote:
> On Tue, Nov 17 2026 at 17:31, Alexandre Mergnat wrote:
>> +config MTK_SMMU_WP
[...]
> Please put this next to the existing MTK entry.

Done for v2.

>> +static const struct irq_chip mtk_smmu_wp_chip = {
>> +    .name           = "mtk-smmu-wp",
>> +    .irq_ack        = mtk_smmu_wp_irq_ack,
>> +};
>
> How are interrupts in this domain masked?

They are not. The wrapper has no known mask or enable register: the
interrupt handler of the MediaTek downstream driver only uses the
status, ack and ack counter registers.

The sources are latched edges, so the driver relies on handle_edge_irq():
a source firing while disabled is acked and marked pending, then resent
on enable. I do not see another way to handle it, but I am open to
any suggestion.

>> +    chained_irq_enter(chip, desc);
>
>       guard_chained_irq()

Done for v2.

Thanks,
Alexandre

