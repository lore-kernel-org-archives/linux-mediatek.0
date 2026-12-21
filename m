Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F56E606A333
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=odz9v+9R;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=DdkwTR5N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0fFpujH2m7iEDSi5JD2d5uIS/sXCHqoZTXVAsEAQpqU=; b=odz9v+9Rencq9J
	Xj8yTFj7cDIhk2VFj/wts23mjiUy4eaKhftNCvI8/wKfjar+t7SHxXZlxNokzU9sAKCvveTKffeeq
	+6gylw7bkdJh9JvWXmpaLkZ4J4AHnymLJABBgGl+EargPZLKrqg8p8VMG4yKpNiXOqFQnF4t/Etpl
	AYmC3zzSOrsGlJXH4Z53G0acuLuTv9AHOj7uhclKXgATMm+1MtTZ7vvjO9YDu2QfSVd5cwIuAvhje
	M4UHXz65ErqBhO4oSVyOk5qHg3d27US1iHNlfGBOAKr4C3oQTW8aAuQz6yHsNN8yfLjLrqy4IP+vo
	6c22dxXe9qLfQPGVKJgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcUA-00000007zmM-3XuA;
	Mon, 21 Dec 2026 12:27:26 +0000
Received: from mail-24417.protonmail.ch ([109.224.244.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcU6-00000007zlc-0VqK;
	Mon, 21 Dec 2026 12:27:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797856039; x=1798115239;
	bh=0fFpujH2m7iEDSi5JD2d5uIS/sXCHqoZTXVAsEAQpqU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DdkwTR5NuArEvFjPevQxQ1lbc4Erz9h8n6SXeluAlAWwSdcGtxjZMA38QVsgICUpr
	 oLesiArBSJiCHDPaq9CgrUPIy7Ce+vFjKC5/5VgiZa38VdLovHThp7XsqihM8MUow+
	 SlIAplMxpkQlkAMvotggsW1NwIsKfwo9EQ0Hn3f5zZd0T303pG1DC9uGBIK48MoPHr
	 SW80qn+n7nqQvvjsOS3zneEqdqTnrlb/99qWDLDCnSAgnwDij2rD90YQFkh9oOe+MT
	 zZCyE0XFW1DsWKjmxoLc9sxW1d6sVRKeaPloWjlFQhNlzk7ysdIyFQJUMA9TflI0Ix
	 tIS21mvooPCzg==
Date: Mon, 21 Dec 2026 12:27:13 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 6/8] watchdog: mediatek: add mt6768
Message-ID: <NMotS2Ysd0W5xktPFfXfoy-qWZpyv562Xr3y8NJ4K_nSolPFA_Z8t_pXi7_SeYKjo1O-B1m1VIVoORVeXePG4la6nD_Y-zYRXjJMYwuIzmg=@protonmail.com>
In-Reply-To: <c7fb410c-06b7-434f-8823-ff429f0d080d@collabora.com>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com> <20261126-6768-init-v1-6-abc364a2447e@protonmail.com> <c7fb410c-06b7-434f-8823-ff429f0d080d@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 19f7f7586368c592fa2161edf73957bc675f3a3b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_042722_513815_6A405094 
X-CRM114-Status: UNSURE (   8.38  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, December 21st, 2026 at 2:11 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Add support for mt6768 watchdog, which provides 12 software resets.
> >
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> This commit and the watchdog bindings should go in a separate series.
> Please split.

This commit depends on watchdog bindings. It already got applied in
Guenter's tree, so if v2 is needed I will drop it.

Best regards,
Roman

