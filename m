Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4029D606A33E
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 13:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xa1yWINd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4uFjqwN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8lBmvY2YWRa9YLfUunZa5hS9riwQub5ZpqOj/YdSUKk=; b=Xa1yWINdqNU6qR
	7WqHC9JCfc/qBhj728QmUN1++xBmr/elnBTLJf25oZIJdgcz4KBEEwbTyC7m0daT99pqItSXLCyqC
	v5Tx1XFDvMJ9+69gURaq0wnNdubsIwt2yiAPr2E/kGJQ9TCW9sk91bLBBM5KysOeaNJuYP2XCYvAR
	oHQvI82T/UBE1+tUOxQ0OLi3S1KNspDTjU4eAFEkd2WG68+cVP1pPLAOYInPS7SIpng+yx3GILt4+
	Vzvhy5zEbBmYeTTLM+Vf9+hk01cpzdP3ZkpAt9Oj3ozwKHgbbb1iIrbtAhZKnHOU4PYoUgdRvsLDb
	CbBZyiFlJVfkInYwJlhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sb-0000000EjGW-3pSe;
	Thu, 03 Dec 2026 13:29:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6sa-0000000EjFL-1Xi0
	for linux-mediatek@lists.infradead.org;
	Thu, 03 Dec 2026 13:29:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD4DF42DD6
	for <linux-mediatek@lists.infradead.org>; Thu,  3 Dec 2026 13:29:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946041F00929
	for <linux-mediatek@lists.infradead.org>; Thu,  3 Dec 2026 13:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304583;
	bh=8lBmvY2YWRa9YLfUunZa5hS9riwQub5ZpqOj/YdSUKk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=b4uFjqwNJKJPxYgfV4BJOJhoBMPHliEJP4TP4HawKzRuD9/1gfCeZAbbC89ZlhF4e
	 gP/m3l3sJdrJkVAK6MFtMK7jYJ99uq9VOm+K08y9l1G3TbZthKNRAQk+jrTSKySB3Z
	 vJIGP60vKw59Qr3QAC5Pc1kfKIGlm0PuIVbqRlxunvzdOk4uqzLLQn4ywXjrdn/flC
	 aLsS49xXpnTN6aGcETzPwx7v95lEO3MJHf3JVyAcawwVgQ6OD57eWU4wQRC44C33az
	 S1sm6tgy8RrVBgsjGIkZI6mM9FGdXu3OSRHIV+edLO3wW9HXvbgUQ2ElrmXEP7Kl1v
	 /whq7AU01O+tg==
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b59e19b33bso2388787c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 03 Dec 2026 05:29:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE6EdeDTTOnqNljZcVaaDam4JwOeeFEO3Mk+xOOw2flIudlmLcjNLLISralAerT+1JJ0jwF/Le4KFZMHjuPAg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9Qjg5krNsEKAcXLR5wsp69s0kliRgRPCabvdLbMXRRMuyxIS45
	ehPIlCqia33vSjJT9TVyOZVFFYiNH+X+asxSfPm4MAORb0XuLIqnHAGYyN4zBVlLUQ4tTdeEMnK
	56p05R7pVGjZ6GVEOppt668+/Y2yrTA==
X-Received: by 2002:a05:7022:1717:b0:1b5:b911:d048 with SMTP id
 a92af1059eb24-1b5b911d15fmr8935931c88.34.1796304582941; Thu, 03 Dec 2026
 05:29:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-rbrue-suez-mtk-ovl-coverage-v2-1-4149e2ed5fee@gmail.com>
In-Reply-To: <20261123-rbrue-suez-mtk-ovl-coverage-v2-1-4149e2ed5fee@gmail.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Thu, 3 Dec 2026 13:29:30 +0000
X-Gmail-Original-Message-ID: <CAAOTY_-NY1-he6M4Y3juxc2LEag8PFymRTFxhVpJWp4v8_ORAA@mail.gmail.com>
X-Gm-Features: Aa3M54o2d4L_hO41iCbT11Zsm0qwER3eP-LrJQAyYHfbJ9xH4fEBCjsIKsJ0hmw
Message-ID: <CAAOTY_-NY1-he6M4Y3juxc2LEag8PFymRTFxhVpJWp4v8_ORAA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/mediatek: ovl: Report coverage blending on older SoCs
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ryan Brue <ryanbrue.dev@gmail.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8824=E6=
=97=A5=E9=80=B1=E4=BA=8C =E4=B8=8A=E5=8D=8812:36=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Since commit 860e748bddcc ("drm: ensure blend mode supported if pixel
> format with alpha exposed"), every OVL plane on MT2701, MT8167, MT8173
> and MT8183 warns at boot:
>
>   [drm] [PLANE:37:plane-0] pixel format with alpha exposed but blend
>   mode not setup. Please fix.
>
> These OVLs expose ARGB formats but don't have blend_modes in their driver
> data, so no "pixel blend mode" property is created. They can't blend
> premultiplied pixels: mtk_ovl_fmt_convert() always selects the
> non-premultiplied color formats for them, which is the DRM "Coverage"
> equation. Since commit 9813e158d13d ("drm/drm_blend: allow blend mode
> property without PREMULTI") a coverage-only property is allowed, so
> advertise it and drop the comment saying it couldn't be created.
>
> The plane state then defaults to Coverage (1) instead of Pre-multiplied
> (0), and mtk_ovl_layer_config() enables alpha blending for any non-zero
> blend mode. On these SoCs that would set OVL_CON_AEN for XRGB formats
> too, which they can't ignore the pixel alpha of, the breakage fixed by
> commit 995d4d558eea ("drm/mediatek: ovl: Fix XRGB format breakage for
> blend_modes unsupported SoCs"). Only look at the blend mode on SoCs that
> support premultiplied blending, as mtk_ovl_fmt_convert() does, so these
> SoCs keep enabling alpha blending for formats with alpha only.
>
> Tested on MT8173 (Amazon Fire HD 10 2017). The warning is gone, every
> plane reports a "pixel blend mode" of Coverage, and the OVL0 layer
> registers are unchanged.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---

