Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1178A606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 00:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GG6mpvKM;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=n1wZ3tod
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F3NdrjfaAto6zBuMO34I4noB4CCXJ744ZCcBnunrPWE=; b=GG6mpvKMF2e0LJ
	oPibwKGcrPJ6MXIkPYDTA9znWe1+1nYEXvtsHY6yGKtyq5uxpGGysLgOh6dSDDsZ+RGtnE7wBIebz
	2oIdDUBolq1I/gsxh4+WZL4+3tA2l7Q9Prh4/F2xPIcv7fMLih73zBoPsQTA8UgcB2Lj5dx7Zssfq
	cft9Fj1eGEAZT5RBrEsrxfAM3sVlsL07cfgRYJfwIu8eYyhriWQxv+dQbrCZf05Qs/qOoXPfIBycR
	tCQOvXtrpJDNGURBl+tnms5HFJdzZTHJMVPqnte+7vKEgPmtDKCDItBmRKF0R4HvYPAwR2A0E0apJ
	a3LvVfvPXwaS+6jDdLTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiVT-00000003ql3-2KkW;
	Sat, 19 Dec 2026 00:41:03 +0000
Received: from mail-106121.protonmail.ch ([79.135.106.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiVO-00000003qk7-2wXf;
	Sat, 19 Dec 2026 00:41:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797640848; x=1797900048;
	bh=F3NdrjfaAto6zBuMO34I4noB4CCXJ744ZCcBnunrPWE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=n1wZ3todA1e8INEpLAWwi+6BWVZIGqbcgxXX4A20Pk3Avm7sDKhlEqfTLGgSfSdsK
	 CBh5530M36wspydOCvaF06zgMqFcrugMjSzkj5NEhx8KcCbASt4vtUoqj8UK5Ju1N2
	 FEr8RzFoQBZsVObMKiqUjAvVK5vvyT2Vn8NLW/QqnMhFQVKjG9uQGihF07+bpc5p30
	 KEEgAZj2SLbYXUuRjTlThaUNs9a1vuodBSVTLnZOP9zjL5zkOPIgiQU9lx22Y0kg+X
	 STjT78sfMgM7lCbLq75IAF1lU2NvjmrpWZgMH0e0M9DW06GjweR7A2nB3pYEVYXkxq
	 Js8NaRsVZJTCQ==
Date: Sat, 19 Dec 2026 00:40:43 +0000
To: Haipeng Lin <jimmie.lin@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 0/6] arm64: dts: mediatek: add MT6835 and Motorola Moto Pad 2026 (sycamore)
Message-ID: <J4KznNfoXZqlq8TaP8EtFQe5R24p9Bop7ioXXUJ-4_U0ALppcZ7bsIZSfTkQGm-9GTGBrHKHdLB4qg5h3yyJdnsPDVCwi-8hYupDVyTBIBc=@protonmail.com>
In-Reply-To: <a9a96817-cd7e-4e33-aa98-c434373901b0@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <uVxkJ1daXO59Ijfx6RkVn1sB0MmJF5gIKpwDC-XbWAtZykHkui4Y-WvagOhKJrIg11DdJM2aNlfqVYFHfabZYm4-JXYpF6ev4nngi9wBhB8=@protonmail.com> <a9a96817-cd7e-4e33-aa98-c434373901b0@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 12d0cedeadef667b210a1668be5bf8483239c3e6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_164101_252147_5A9B7EB5 
X-CRM114-Status: GOOD (  15.64  )
X-Spam-Score: -2.5 (--)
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

On Saturday, December 19th, 2026 at 2:11 AM, Haipeng Lin <jimmie.lin@gmail.=
com> wrote:

...

> > That's an interesting way to test things. I wonder if simplefb works
> > for this (unless you have a command mode panel).
> [...]
>=20
> Thanks for the suggestion. The panel is in video mode so simplefb does
> work, but needs a non-upstreamable patch. LK reserves the framebuffer
> as an ordinary reserved-memory region that arm64 refuses to ioremap(),
> and LK halts if the DTB adds a nomap reserved-memory node overlapping
> its own. So there's a hack early-boot patch to read the range LK passes
> in /chosen (atag,videolfb-*) and mark it no-map before the linear map
> is built. All of this is of course not needed when there's a display
> driver but that will come as a later series.
>=20
> The interesting "headless" way to test probably is a remnant from my
> frustration where LK kept halting until a specific set of things were
> in the DTB and so on, so I asked a LLM work it overnight autonomously
> by booting blind and catching the device at preloader to read the LK
> logs, and flash a new boot image to keep trying.
>=20
> In hindsight, many of these quirks probably were already known, just
> not to me :-)

Yeah that's pretty typical for LK, and it tends to get even worse on
newer SoCs it seems. This SoC is not really new, so replacing LK might
be an option.

Best regards,
Roman

