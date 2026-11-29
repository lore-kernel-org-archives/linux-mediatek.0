Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA72606A327
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 23:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2K6Eob/R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZBO+hgF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=; b=2K6Eob/RvGaXtM
	ixMcL9drap8tTnJcSMxrz+JABgdBJn75qZiyuGDiJ1dDeYX1Onsvkgf1/bQ5QlcOVp6Bba+naqOeE
	rThWaXCS3XjpuD9Mn+MEbGLkDUGJMzw+nnzrbAucJetDMiQTdz5tvWjGbEiaSGMzIqIvwrSMUE4iX
	22fkLgO5VmmdlEgUDImX8RxIMUsgHNNC7yMjG86qZNHfe3jZHDw8sZ/wL0069zqnpQKIw6gb3j7ph
	Zy5u3EHRhf8eV/x5VAs1M4o3GbO+pRn0UEq8dkHDRulTSbWdnimGAH3NQ4ygb2jnJY8ACflEzl64V
	NlZ8bvq2ShrB9Mh//kyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoDX-00000002buM-3QEj;
	Sun, 29 Nov 2026 23:21:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoDX-00000002bu8-1ReX
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 23:21:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F14661200
	for <linux-mediatek@lists.infradead.org>; Sun, 29 Nov 2026 23:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB43C1F0089F
	for <linux-mediatek@lists.infradead.org>; Sun, 29 Nov 2026 23:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994518;
	bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kZBO+hgFl64DFl4lYZzo2v1WYtcVIBcNTZHyWvOQMjv7addbcdsRkBj9kkDLuiXgY
	 uuZqPKy+O13tmqz2cVASflG3NAKV3TwrUgwuNrTl8LG10c4NiPGCQgB60noDTS/sF6
	 yehURCzTRKagKNH0M+3vgSqy8zo5TFBps+F0YogYTML4ooheUeDjobAmptrbkmBsi/
	 xfUdpvUacHgct7Ci3OqrGQ8zCyeYrSD8ABdNuPVGcXN9l8OBjNq4D9LQpBiCAhpjUR
	 S9tGi5hZQ06OL4K9l+qPwrto/rmzfXUpiy5I37sSXmwK7M/IuQG6t+a65fuMp3JmhR
	 JQri/hysVN1NA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c14f7768acso7926300e87.3
        for <linux-mediatek@lists.infradead.org>; Sun, 29 Nov 2026 15:21:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHDAlMa/prhhjhTXme3NJnZCxWnuDgLPsRdRnQuO/B6pzWxCGffnNHPVQthf1svd/CTVHZekcj3fejnyxX+8A==@lists.infradead.org
X-Gm-Message-State: APuU4Z/yWHi7+oo5RTX7VLb7O/gbbob+58FkR2ZCwPTMPTEHdleCnwgE
	SwFJayOea5+uZcW88PgAkX/2uoYz4KAbxCQ1GiT6rX58LIAiu1vJDAzk+d3nZIgvu0myVE+c4qG
	3gbfK/uf1PhQLZQUDfcTUktY5PyNoldY=
X-Received: by 2002:ac2:4c54:0:b0:5c1:4e18:39ca with SMTP id
 2adb3069b0e04-5c1bc7cf9a4mr8893066e87.21.1795994516748; Sun, 29 Nov 2026
 15:21:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
In-Reply-To: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:21:42 +0100
X-Gmail-Original-Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
X-Gm-Features: Aa3M54rKipmwODXkG2eqJnb7PR3sgsBeen-4viaBsOyOw8DDeasb-NJh03P_c5s
Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: mediatek: Add MT8163 support
To: bengris32@protonmail.ch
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17, 2026 at 10:12=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:

> This series adds device tree bindings and a pinctrl driver for the
> MediaTek MT8163 SoC.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

No review for almost two weeks, and while I know people
are overloaded this needs time to sift in -next so patches
are applied because LGTM.

If people are unhappy the patches can be backed
out, and incremental fixes can be done in-tree.

Yours,
Linus Walleij

