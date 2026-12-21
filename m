Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E7C606A334
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rUGUUfpH;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e7JVYjy7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nl9Q+sJx6OUUaIyl3nAqhkGt3MiwigG9t74utKMLE7w=; b=rUGUUfpHf1v0S5
	HkA/fUwkjjE7PL20X/xm595Xk3hq5k171RXGr1zeRIT7FOUWwIT0cRBqNtyXE4YsVsQfcoC2XooOH
	alZ06NIDpZOAICzQ41wsS5/2kubwKlijoe58kzCI8ygVyHgdYZZBoOTRRYITnWASON/5NEGx5MGO5
	WPbwlKCwmVGldv6TbSX1JOu5gUQROMs89yimu1EsOG6YjedGDotUYFSj7v/mJKpuQ8jptYbbLwQUA
	/pZc7wVfWGD5pAn1rs2I/Ar3MIQu/7UCnwCShoXW3UQKNrJV3GHBiJK9RXE86SE4Qhc1VaOWqWGbq
	wqLWfUMBE0FfFcmygsug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc8v-00000007wXx-2HEI;
	Mon, 21 Dec 2026 12:05:29 +0000
Received: from mail-244123.protonmail.ch ([109.224.244.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc8Q-00000007wN3-3MuG
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 12:05:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797854696; x=1798113896;
	bh=Nl9Q+sJx6OUUaIyl3nAqhkGt3MiwigG9t74utKMLE7w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e7JVYjy7O1Ha2UyYULgK4ivfFWmABQ7//uM0DXm2n06KlR1/0Mw/Xj6NbWvRQz49D
	 fINIIJ+HQ4gy2dOrdQcFEWKFuesBUQD9yilz4KE5rAttlQT7fRapBcDF5vKbX+WFiD
	 92uuhp98hbufUnFAdKEZwV3t7Iv/qrmUzVDNJxt59BBu+uX9z7N1MI+1/n91kqplFe
	 KE4fSPB0ji/NQ1Ct42zce4aaE18QAf44SF5qY5Yvc25oHPDCTpGhKDUK81vwk67ZYL
	 MMNmIu3B7Y2+7xdJ2QkzU9WbAMt9wvpwyWD9KfOLtP88Ar9/UHHo1MOJzW6lPiiZcG
	 DgkKVLhszBvPA==
Date: Mon, 21 Dec 2026 12:04:50 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
Message-ID: <z8H_7NNeeshPlh2dI_gORI8dGCSOq3YlBWwlNF7VGMEfz1OWFFzUAP95USwKzye8xPK53kA1k8Z59cLuqEfgOP58v9s4m4jKshEc-reDUcY=@protonmail.com>
In-Reply-To: <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com> <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a47b904548bb960568f96b733499e833eb8ee88c
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040505_300191_268C779D 
X-CRM114-Status: UNSURE (   9.64  )
X-CRM114-Notice: Please train this message.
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

Hi Angelo,

On Monday, December 21st, 2026 at 1:57 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 12/15/26 20:54, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Add compatible string for the mt6572 MMC that is compatible with the
> > mt8135 IP, but doesn't have a source_cg clock input.
>=20
> I bet (and I'm 95% sure) that it does have one and that you did not find =
it yet :-)

I'm pretty sure it's correct and this SoC has no source_cg. Unlike
newer SoCs, topckgen muxes are pure muxes without gate. I have checked
a lot of downstream code, but I wasn't able to find any topckgen mux
with gate bit.

> Please add it along with the other ones that have it as optional - you ca=
n thank
> me later for that :-P

Do you mean add other SoCs in the same series instead of per-SoC patch?

Best regards,
Roman

