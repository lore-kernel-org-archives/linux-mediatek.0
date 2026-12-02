Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4B2606A333
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 17:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r4wspse4;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XLJFsZxK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qdc1wS3MalzsknHyhmTzCnySUbliNvSzUjQEbIEwwqY=; b=r4wspse4NZOqEx
	NaQ4JVh8LemTlt1suhfNwHThKEs04S23tuhL+PblhAwQYK5KCbAEXAU4VADkd11Cc9+1UAxLWpw5t
	YEUFnr4PL0jh2lIoQrXcPqG5+uSP0l3F6S3tbsw8UCLBeCXB1AOAhzgVh0nc5P4sUVXe42c4ByBYJ
	+et8AYpYjjceo9sr6EWR4l6TT5e/Uy+5GzyUOR97pXRKnwkt23kl7FteyK9F6OAV/2hJL1cqU4yjw
	JNi5aK6G79df9qpqEAbeNS7ZcGFOKT/86QyD86c5IIJphRZmmW34XHdaGJdKchNmcabqBp1SGNI/4
	VTIQSbVk6vwiEPFLJbTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoRP-0000000CQsR-2cC9;
	Wed, 02 Dec 2026 17:48:27 +0000
Received: from mail-10630.protonmail.ch ([79.135.106.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoRM-0000000CQrl-0OnI;
	Wed, 02 Dec 2026 17:48:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796233700; x=1796492900;
	bh=Qdc1wS3MalzsknHyhmTzCnySUbliNvSzUjQEbIEwwqY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XLJFsZxK3raSw0W+YlB69nsxZLGww4jtI2TnCxjp8iXNSs1xn85BDE5pmRrRaZN37
	 zHRyd/FkwdGRKXTvb/7S65wh6zruJnfuMUaSkQDYoGnnxi572MIacS843rswg6QVlh
	 q4jjUdVl+1SHbdsKIX6t5TKDlAnw/q6DZbq1hktiRmm4juU8vj015SAkXuI/Tp0glu
	 YYR8jYo42HYYECBQjMgF8cHeFz9GOnuGF3XT1L9wncpfF4b5hHuvwhr2qUcw+a07Lv
	 NhAU5RJtkbc87Fn1fbdV0li8zw1US8mh+kBrgGrRkeMQ9CBaZh5VcjCl46OfKOEhjc
	 xwY+yF6hxkc7g==
Date: Wed, 02 Dec 2026 17:48:14 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Sean Wang <sean.wang@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Andy Teng <andy.teng@mediatek.com>, linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 2/4] pinctrl: mediatek: mt6797: Add pin configuration support
Message-ID: <BKEX3DsmX44SzwILvrST0ZaEmP_fJtxW6d1WnracnEbqaJjGoH7BfQnuzrrt9qyZm4OtjZh76Y3-8FVjk7VJFOwF91G6TKlfCpWQPY37K_k=@protonmail.com>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-2-86e87235fcb8@protonmail.ch>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch> <20261202-mt6797-pinctrl-improvements-v1-2-86e87235fcb8@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 7bb9d5ec089dcd436c1e50a99f9cef91fe877bfa
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_094824_300587_7F70D73B 
X-CRM114-Status: UNSURE (   7.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, December 2nd, 2026 at 6:47 PM, Ben Grisdale via B4 Relay <dev=
null+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> The MT6797 pinctrl driver currently only provides support for GPIO
> mode, direction and data, whilst pull, drive strength, input enable,
> Schmitt trigger and slew rate cannot be configured.
>=20
> Add the IES, SMT, SR, PU, PD, PUPD, R0, R1, DRV, TDSEL and RDSEL fields
> of the four IOCFG banks, along with the pull type and drive strength
> group of each pin, as described in the MT6797 register tables [1].
>=20
> Link: https://www.96boards.org/documentation/consumer/mediatekx20/additio=
nal-docs/docs/MT6797_Register_Table_Part_1.pdf [1]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)

