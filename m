Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109B3606A325
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 20:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wpl5H7cV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP4xxIj/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hM/N7OIzJy7W96t9t/k/UjxsnS+mGevYeMsTCou/8ss=; b=wpl5H7cV2pKW4P
	qXlB1vmgx6U1GwxXvZjB03B54qP1dILDKWuL0CVtESvAuWrCRcLp6CuaYAIJJ0A2w2eXgu7OQycHt
	v481C6Wl96NsFbRU8tuL8r6kvSS+pOjlydOCI7GJmyh+JhJfx430hFe6cERgeZMqSIdxaUjdnv5M6
	ZaYxnarAcoLj4gwE51G4210lojSB9m+GZrHmiVZ+zOHKMLcDMzN7k1sWoMRfCYNjKl84gHGN224Y3
	TheTDgvwioIVhbnK4FDRdFEp5X3ZfytmtP2JlVlIGBp0SMxjVRznvg7vflvHPLS+NTuc/C6ftsysu
	nDpzOtWJQkQLtXzObm7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8DF-00000005p5d-2y81;
	Mon, 30 Nov 2026 20:43:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8D9-00000005p5D-2MhH
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 20:42:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9445A61DDE
	for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 20:42:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CCAC1F00899
	for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 20:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071374;
	bh=hM/N7OIzJy7W96t9t/k/UjxsnS+mGevYeMsTCou/8ss=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hP4xxIj/jXDIvCcOdAhtiW8aDwUO8u1LOgbIY1YUAGT4rNf8TzvwUKOCUTULgJ2pM
	 AXH+C6K+J1aBAGVw4fchryZfCQan059fPjNb/KWQlmXG+T8YkvhgH6mzO+mXWP2/oj
	 kL7vGV0F67u4SOHbgd8BcSr4KnjU/Xhtujk1j5c/Va06ER8Ag8X5WouFSV9AjDy/R7
	 Wxb2ZraKf7/4zTMJ9X2CIz+TNMKmx5uTMBSRfyPrdTet3aX2USNT4s+Gdgf34qEk8T
	 WwB98t40GtxQ5QVM6UN2C+W8yhkZ/MssRQKJMBl682v3IGYtd+DrWfwvD5UsAP1+xh
	 kONPQaSV1VPJQ==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso102015771fa.0
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 12:42:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHa4ibOAULAErkBZdekCuULb1Pv0YRKtDCbXKCP0UUB9lwFZuFIgy+piFXp4H95F5ap0MWccEkpixHuH2f5Bw==@lists.infradead.org
X-Gm-Message-State: APuU4Z99k7Xm+ZJoesqfwLcqT47f7kVV3zUuZKTI38YhWAZfRn6EgXZK
	oZk2agYMz9wXMUBLiLW3nrVG8GMcDuK1CJ2V6TCTreVWeobvYoFEg4etMMVJi8jt08tUCzeWz4c
	n3mmyW3oYstk3AisczUBAJIIBl8yEQI4=
X-Received: by 2002:a05:6512:114c:b0:5c1:4bb3:afbc with SMTP id
 2adb3069b0e04-5c1b7c42d53mr9310510e87.26.1796071373067; Mon, 30 Nov 2026
 12:42:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-pinctrl-mt6895-v2-0-0728c4eddcac@gmail.com>
In-Reply-To: <20261118-pinctrl-mt6895-v2-0-0728c4eddcac@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 21:42:37 +0100
X-Gmail-Original-Message-ID: <CAD++jL=XK=V2vVO=HN+TtAcyC+spXTsGFJWCAJ3o1D8x+OjBMA@mail.gmail.com>
X-Gm-Features: Aa3M54qfsERzy2BsijqfDhWihIu67gF80I12Gtc7imuF9axRXafVJE0WuWfO0Ys
Message-ID: <CAD++jL=XK=V2vVO=HN+TtAcyC+spXTsGFJWCAJ3o1D8x+OjBMA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: mediatek: Add MT6895 support
To: Alexander Letuchiy <asalde.le1@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 5:17=E2=80=AFPM Alexander Letuchiy <asalde.le1@gmai=
l.com> wrote:

> This series adds the pin controller of the MediaTek Dimensity 8000/8100
> (MT6895) SoC: the binding and a driver on top of the common Paris code.
>
> The pinmux macro header and the pio node are part of v2
> of the MT6895 / Xiaomi Poco X4 GT initial support series [1].
>
> The tables come from the MediaTek driver in the Xiaomi kernel source
> release [2]. They were checked field by field against that driver and
> against register dumps from the device running the vendor kernel.
>
> Tested on a Xiaomi Poco X4 GT (xaga) on top of next-20261117: pinmux,
> pin configuration, GPIO and EINT.

Same story here as for MT8163: no review and the driver looks
OK so applied the patches so it gets rotation in linux-next.

If someone objects to the driver or has comments it can always
be dropped or augmented with additional patches in-tree.

Yours,
Linus Walleij

