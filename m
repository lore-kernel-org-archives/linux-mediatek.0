Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE104606A322
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 23:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zcsju5q2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jm1P85AF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UTe9gb+C/W+zKjlAGPxf91TYUy0vCtRN4Ct7fyewFyw=; b=zcsju5q2nJ5jk5
	DuK6uJblGUtZBziRQrvo27y4SKiXoSDBZEmyC6Wv8e3985NScFyAbg//u5Hw5CWVRGTowULrOmEFZ
	tVcjFzq/WhQEEJKaYIbUnDDPQt3xHtsdLM5bV2EP06CWthAKCYmlooqAyiDM5gTJPjuL5EjLdg7pM
	yvUvNy1XcTMUJc2hi8YvvMZT/Bmoob9GqqjSDSFQuuFzXq0ZiYaXiRgvMfZDa+Z/MCXY0VdL1nCNd
	RGokFA87D/URuScMLaLbjZorHPhgxyUWBDJA3e/G2apdb3W9AE5K0CVKS3SYEb+CmMwzW5MlZxtGN
	iUKen6B7wuFljNounPhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuDP-0000000D39L-2Z1X;
	Wed, 02 Dec 2026 23:58:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYuDM-0000000D38u-3Dbv
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 23:58:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B39462036
	for <linux-mediatek@lists.infradead.org>; Wed,  2 Dec 2026 23:58:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87AB1F000C1
	for <linux-mediatek@lists.infradead.org>; Wed,  2 Dec 2026 23:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255899;
	bh=UTe9gb+C/W+zKjlAGPxf91TYUy0vCtRN4Ct7fyewFyw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jm1P85AFRgWSEVlI9cuCkl17XXilTeSCR1ZZXbn9ei4ySamWZno5Wd5JX2B/KEcwd
	 VcYb2Qxsku32pwo7JZ5q0oJSmFvjSySl2h4U5dxCCbBlohbsKs7sYEKQgfApQvGqRc
	 6iws53/Vqkw04Pgp/QCjNnT6grLF9PpS+UdO+pRBNHXSa2sE0x539d23svSSuekhGx
	 QjesgBWYZH6EQfIFvLNlLI2uK3+KRvS5IOIW4YaSmOGkWbTC5HkUICpxvnKMnE8rGI
	 m0sp0W9LwX4i7HYXJpObZdyamzkBSieOQaAGsjYsYVrnjDnQHR9cTApAmtmky9nQqM
	 1rpKAJNyWz5PQ==
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9303833c88.1
        for <linux-mediatek@lists.infradead.org>; Wed, 02 Dec 2026 15:58:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHmvANXxmpY2inMbCB7b8tGUih0+Y/1Kje7SKnyM8Uf0RdNu9Ue9tY3uAIlaTder9492sirpGKSFrbdD9LU4Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z9CqkzSvBLp0i8pvKQJTo8NSv0uEMyIXYS0yyQCKkWkgDcCF0oz
	St+UKzwJCqsIj08mCxpUxVv2QjT4WyxYR65weQn/ZzLJNL3hkKMHj+eaktwhoyZzJVIHJyCbdsf
	SB/yQAyoQ2gitpFGn/A1zBHI43CWc8g==
X-Received: by 2002:a05:701b:42c4:20b0:1b3:aa92:b183 with SMTP id
 a92af1059eb24-1b556898c1bmr42042608c88.15.1796255899401; Wed, 02 Dec 2026
 15:58:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119171053.1537233-1-irogers@google.com>
In-Reply-To: <20261119171053.1537233-1-irogers@google.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:57:51 +0000
X-Gmail-Original-Message-ID: <CAAOTY__rOx4L3Ta5q9PMZ2_XdNxQ7KDWxov-ACxPrGFaRPOyyw@mail.gmail.com>
X-Gm-Features: Aa3M54oGpVJjq_FhI_909e4W8rQYCQ1Gbv1B6Tt-YytXq7STHZvNbW_JQOXzZt4
Message-ID: <CAAOTY__rOx4L3Ta5q9PMZ2_XdNxQ7KDWxov-ACxPrGFaRPOyyw@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()
To: Ian Rogers <irogers@google.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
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

Ian Rogers <irogers@google.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=E6=97=
=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:10=E5=AF=AB=E9=81=93=EF=BC=9A
>
> of_graph_is_present() returns true when a port or ports node exists in
> Device Tree even if it has zero enabled endpoint children. In that
> case, for_each_endpoint_of_node() in mtk_drm_of_ddp_path_build()
> executes zero iterations and 'if (ret)' evaluates an uninitialized
> stack variable, aborting probe with stack garbage.
>
> Initialize ret to 0.
>
> Found via Clang -Wconditional-uninitialized on an x86_64 allyesconfig
> build. Verified by building drivers/gpu/drm/mediatek/mtk_drm_drv.o
> with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialized; not
> runtime-tested on MediaTek SoC hardware.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 4c932840db1d ("drm/mediatek: Implement OF graphs support for displ=
ay paths")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

