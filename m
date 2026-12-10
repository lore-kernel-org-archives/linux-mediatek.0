Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713E4606A327
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 13:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pkh/3Zwc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yf5oVoVE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mV4nMSg3aGGra8GZNDgkwCUCTk3J8dAKP+k6MfgLNAM=; b=Pkh/3ZwcYz/tdv
	7P946O3s3DkAnS5hz7TOY8iOF9YL1qaaTE2KaUc/GgzBg0a+J4EcHdb6yuTzncfeH1lIqSGHI48RM
	t9CsMIX13MvP0LQUbf0t33BLmvlwJAgSoOkMcQWXOaMZA/Mc98bYuaylqITf/ofyqQCqcfapEAkW7
	PGsSCcvUDIhb/n1A82lFF73HRzjzjfIVEB0jU7LMhGBinsZOpkYom+KdYyG7JDZyS5++RmeJ/c7mm
	/Kwr8LAy8YK8ay4Zf2rWcjyN/mVQvuueLGv9ctZ/PXj9/7x3c91q5deD2K+Mme/DXmUlFImbCuinI
	DsewCd0+kxr3fL1E2uRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeT7-0000000FHe6-1vAG;
	Thu, 10 Dec 2026 13:45:57 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeT5-0000000FHdS-3xTE
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 13:45:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8136840E07
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 13:45:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0791F00A13
	for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 13:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910355;
	bh=mV4nMSg3aGGra8GZNDgkwCUCTk3J8dAKP+k6MfgLNAM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Yf5oVoVEA4sp3hwxnN11Uwqw3YX+47FDrX8rknJvlKvdWZLTSYIQbZRZguI1BbhfV
	 m/hAPO/n2tYLHiryl9CQ49FArNjn69Tx9NEN2+c8Xi5tnsTta2xyrkoxKH7g5ZTvdw
	 zGFCGhZWXbmbGWB+lru7a2EM4x5Fzmk8G3sd8nNFBBc/EnFu29TsetQzifuinYZ4Xi
	 lEleUVPjpI9k8au2oRxi6VLDxLbyH/EITu4N7fEtIaF0Gb0Da3DZMn0pHoQ0x/wkYd
	 Kscg4cugvqHgeUyA8PKzlW+QOaeAw5/+H3hHNfth/MaFBt0Piu2ZVZf5ZmuASwItwi
	 2TJcbQSTstJfw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso1834620e87.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 05:45:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYAX+X4Cb+JipNV5ckrTz1pyLO5dgUmtCmjH2yUjDeqWZD8R5LeI6cysruZsKzYaShse5j6cYGttA+xIA/DA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGiam7Mi0oZqwT8Wjvl6I7S3wW05iw45oGBu335qYwvSo8Sc4+u
	tejzNVkC7vYkMSUfGpjbixTZlCnhygwgy2vbVHt+W6D4QCeBdP6X7y6sFltXdTxYDgLlHhisEOm
	fNPySQD3VF3iUUUSaTNp6nNoNgpydyB8=
X-Received: by 2002:a05:6512:2353:b0:5c0:d78:ebb5 with SMTP id
 2adb3069b0e04-5c3b4bae999mr1566895e87.66.1796910354168; Thu, 10 Dec 2026
 05:45:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202130845.30868-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261202130845.30868-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:45:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLkD4FsHFhwpTBg342EiyoRn0sofx26UPaz=zos9+fs=AQ@mail.gmail.com>
X-Gm-Features: Aa3M54rGKt7_Rg2Fj5AYl6yAa6w5gtXxYSDKyNF1FSMUmO3XBrGuijsE4B_FETQ
Message-ID: <CAD++jLkD4FsHFhwpTBg342EiyoRn0sofx26UPaz=zos9+fs=AQ@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: airoha: fix parent IRQ vs gpiochip
 registration order
To: Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, john@phrozen.org, 
	angelogioacchino.delregno@collabora.com, benjamin.larsson@genexis.eu, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org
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

On Wed, Dec 2, 2026 at 2:09=E2=80=AFPM Vikrant Yadav <vikrantyadav4802@gmai=
l.com> wrote:

> The parent IRQ is requested before devm_gpiochip_add_data(), so the
> handler is live while the gpiochip and its IRQ domain do not exist.
>
> On unbind, devm releases resources in reverse order: gpiochip_remove()
> runs first and frees the IRQ domain, while the shared parent IRQ is
> still registered. gpiolib does not clear gc->irq.domain, so a late
> interrupt makes generic_handle_domain_irq() use a stale pointer.
>
> On probe, the handler can run before the gpiochip is added, while
> gc->irq.domain is still NULL.
>
> Register the gpiochip first and request the parent IRQ afterwards.
> The IRQ is then requested only once the domain exists, and freed
> before the domain is removed.
>
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>
> Reviewed-by: John Crispin <john@phrozen.org>

I already applied v1, I think it's fine.

Yours,
Linus Walleij

