Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8C0606A33D
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 23:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UAZM2oZU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LeIvzdqL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5kT3bYEr7Z7X9riKet/y0D33QtxKDvIOk9Jukn+xOj4=; b=UAZM2oZUsRIao0
	KYWGyMQo0cYSHmH3nVBYc35SdaaQ+4TweSKdiEoVVcuO6fd4nGtIEG4RJbm5lmlpIn3Gpk1V4RmMS
	KdC+6bQ7wYEoUldZwBm7enHRy0OLlC/s/46G+5SBDn3RnLl/yMvEzdB1In9LQq1l58OPm08knJQKk
	Zf1jc/HCq2RtvRk+xgW9nnS17jgktGVgROukUP6tiITIanNWqZMH/0gMXtnOGXbYNsbokIVvBlY+H
	CLktlSEo8DzsBuhmZP9RsS+mHRS5fo+VrS/tLy6/2UAcWQmwHXFjroX+kaqd6gaQaR5cARXy6QTs5
	4lhC/YXDbpMQ3wP2xEVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu4b-0000000D1Yz-3sfX;
	Wed, 02 Dec 2026 23:49:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYu4a-0000000D1Yn-0pT7
	for linux-mediatek@lists.infradead.org;
	Wed, 02 Dec 2026 23:49:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B762843E25
	for <linux-mediatek@lists.infradead.org>; Wed,  2 Dec 2026 23:49:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ACF11F00893
	for <linux-mediatek@lists.infradead.org>; Wed,  2 Dec 2026 23:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796255355;
	bh=5kT3bYEr7Z7X9riKet/y0D33QtxKDvIOk9Jukn+xOj4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LeIvzdqLTdpuZQBGR1Vw62+k1bdM/FpDIroioYb5GbvBQjat0JVoGtugErUvQOgGS
	 2DNTeB2y+8XqwzjGwdDUSGf0MeGi+rqV0hJw11L3v9naognfNJBAMHr1qALDf9CAZL
	 evXs838/q3qsWfUj5g6d0joWmuNXRMrPDDXPHHUpIePk2MWGxXgKUQYBUyuSiW0k+v
	 SqvXUP4xx7BwWQMfS778eH2aaCrQqmxI6kSrjT+W4nXMAcofinwO9jPa/nNXeyoE86
	 O+jnSp3CP2ykn2g/Y7GO102T/BIt4JtJ8wq9Q2Y97HEq8NUw7if7yHQenenl2EQu1H
	 TtfAHCYSd3yAw==
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-170135e43c7so8000152c88.0
        for <linux-mediatek@lists.infradead.org>; Wed, 02 Dec 2026 15:49:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9wNmpREjdbMSeaHCAEU+2jo+CtkgSsQrChK9Avr33ZSToHWGJo9MD0W55UQbqYV2eMHNnh4oCvQ5PGVKwlw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+fTG4f4ODO052TXNbtypGxJvCSSMM8EkhAPGp0Ufg+PAOU7kyB
	TKdA71+xpsyII7PjYC13YEqf/e+XXVJNxvzFx1TZ4XiZgd1f4RB28JWMVasZOHlOMQEqtBAhxTw
	XISuImvbPecPEaTPfWP82setTA0FXQg==
X-Received: by 2002:a05:701b:4513:10b0:1b5:56d8:d596 with SMTP id
 a92af1059eb24-1b556d8d6fdmr40741185c88.12.1796255355071; Wed, 02 Dec 2026
 15:49:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119031734.2797802-1-haoxiang_li2024@163.com>
In-Reply-To: <20261119031734.2797802-1-haoxiang_li2024@163.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:49:02 +0000
X-Gmail-Original-Message-ID: <CAAOTY_9L_+AObLcx6R6ALzoTVdY7WjpdiS2RD_RBt1wV62nFjg@mail.gmail.com>
X-Gm-Features: Aa3M54qxjp9a_dOmSuksdL0LCW0FJSz3uloNqX-0_Kj41ZQ-KgKn7dYw2_kixLA
Message-ID: <CAAOTY_9L_+AObLcx6R6ALzoTVdY7WjpdiS2RD_RBt1wV62nFjg@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: mtk_hdmi_common: Fix clock reference leaks
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, airlied@gmail.com, 
	simona@ffwll.ch, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, junzhi.zhao@mediatek.com, 
	jie.qiu@mediatek.com, dri-devel@lists.freedesktop.org, 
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

Haoxiang Li <haoxiang_li2024@163.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=883:17=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> mtk_hdmi_get_all_clk() acquires clock references using
> of_clk_get_by_name(), but these references are never released.
> They leak when a later clock lookup or subsequent probe step
> fails, as well as on driver unbind.
>
> Use devm_clk_get() to automatically release each successfully acquired
> clock reference on probe failure or driver unbind. Remove the now
> unused device-node parameter from mtk_hdmi_get_all_clk() and update
> its caller.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---

