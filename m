Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A22E606A680
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 13:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xHzRwqMq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzYqLqWW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wI+KDn80Xc9ZeJvO3hAAFLm1WyoBIF8PZw8vspO3t+w=; b=xHzRwqMqAFmS46
	Nx0xqakvPJWygikniNgQP0lEhvHOzqAv8GM8XzQrP2AzoLUL/aP5bApZo/zXjZ/agxl27ZiHkFqYo
	LZmdYGhxTqKolNI4tqk4OH+AzdA1TajvgM2zyZ/CNJFZl90HyU02BEB7Aire6qe92wYv3QIwqKP9u
	0JxRQNTSM/PycEKQBqbsjhyU6WYRqgT56c0jkXNCqCIE8LttQ26WfcY6Ci1Wj9AdZnkNPZsqAXLki
	Ea1u80QzAppsqxEIiIQgu9zaHvQRyw2qN4P6rjxCh3M94ThaS0Dy8kBw2LbYEDgkaWgZFrA54d8Ui
	vejs16rkV/yWmv/6DlLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdvd-0000000FCVJ-044b;
	Thu, 10 Dec 2026 13:11:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdvc-0000000FCUf-0SOf
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 13:11:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A794627F5
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 13:11:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019E51F00A11
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 13:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908279;
	bh=wI+KDn80Xc9ZeJvO3hAAFLm1WyoBIF8PZw8vspO3t+w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FzYqLqWWXSJ9zW01f4UGJTXCQzOZGB/hpKaNUHcxuFrjD7Ld5z7cCJEPoNFFlRqta
	 6skFlrjaXKMlrxyHGQ6zjE3nUx/pO2pbLb0obUGiY/Co82IWpC40t8yHXKT77excx9
	 UNU/nOHDXoc6e6QVf79QzNpUF21Sbq+sR+si+qqlHIQ8hb90rEKDikMrSW0PpoiNQN
	 6SN3y/hOb/XFizvMAToFDWTEK2a6+VNLKCQIaMhCg79IfWp4a4uYYOQnXMcJqlznbi
	 wW8+S4e2z6YDiurSqRt/nmNyA4kB+pk+qD0CoWPw9I29fQW7a6q6po+GkI/y3PwqCT
	 X0A6dSp32SWlA==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b035644debso22054391fa.3
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 05:11:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEUcpEIwxvQ0X/P2bB093deRs1gXQqJq8j2IANfWQuTWsguLV98j0OIn/c5XHkL4U2HQgpUefdGMW0euJ9gTA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFopDvO9aKNTpMQc4R9+WsZgMke6iZI7EjBnp/TvFXYl1pSPM/5
	Lj7QtPzF01BEBAzrxMQEadq5geCBlNjyGEoW5MQmDmODitFbYXldzlWp/151ePyQgIXWFYjbC8k
	t/FsxSpMW/tNekb2lHvGZJphDkksZMzY=
X-Received: by 2002:a05:6512:308e:b0:5c3:3b2f:dc6c with SMTP id
 2adb3069b0e04-5c3b4b33d69mr1721221e87.16.1796908277776; Thu, 10 Dec 2026
 05:11:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:11:06 +0100
X-Gmail-Original-Message-ID: <CAD++jLnrzzQrZ-7gNKwnWk8ZxG99Bw8u7+1MzN4miCc_j21qVA@mail.gmail.com>
X-Gm-Features: Aa3M54rKylDFKWp7pR8my9LGaXqycB0-8QD-L7E199g-2EOyYqd_q844mCyzsW8
Message-ID: <CAD++jLnrzzQrZ-7gNKwnWk8ZxG99Bw8u7+1MzN4miCc_j21qVA@mail.gmail.com>
Subject: Re: [PATCH 0/4] pinctrl: mediatek: Add pin configuration and EINT
 support for MT6797
To: bengris32@protonmail.ch
Cc: Sean Wang <sean.wang@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Andy Teng <andy.teng@mediatek.com>, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:47=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:

> This patch series completes the original MT6797 pinctrl driver submitted
> back in 2018 from Linaro [1] by adding full support for pin configuration=
:
> pull, drive strength, input enable, Schmitt trigger and slew rate, along
> with External Interrupt (EINT) support.
>
> Existing DTs that do not provide the "eint" register base and interrupts
> are handled by Lee Jones' recently applied Paris fixes [2] [3].
>
> The associated device tree updates (adding EINT registers and interrupt)
> will be submitted in a later series that includes many fixups for the
> existing MT6797 device tree.
>
> This series has been tested on a 96boards Helio X20 development board.
>
> Link: https://lore.kernel.org/linux-mediatek/20181107174844.5381-1-maniva=
nnan.sadhasivam@linaro.org [1]
> Link: https://lore.kernel.org/linux-mediatek/20261119204748.2558209-6-lee=
@kernel.org [2]
> Link: https://lore.kernel.org/linux-mediatek/20261119204748.2558209-5-lee=
@kernel.org [3]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Proper ACKs and Tested-by arrived so patches applied.

Thanks Ben!

Yours,
Linus Walleij

