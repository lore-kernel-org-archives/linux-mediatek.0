Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D49606A68A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 14:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SIDUoy+o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZb5azvi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TS9aAHAYn3kN7cgnNvWsJQ4B3QEmKZGVjEkFQlxwMHQ=; b=SIDUoy+oHygtcG
	8Fn2EqDfoljgNQUEpHdFFTVtGTXjdWQD1d052iZqaJAbt02Ut8jl2aitjJhNcVWGbAecb6YItAEuY
	fr9kh6cLqvy72UzdPryzd2GTKQe4qX5SePAWxxbqyrmpVrLQlV/Nb/w8BMsTyXkGgEd8k+axIin8I
	uhwNgw9mdpvMc2sG6rPlN0kdaOc2FhpR2bArqg4PfBgRa1dzDM4MWxs0Ds5mU3BCOhK/UJIaZiAi2
	5O4kce4LwtUBD04fHs0mJF1QcZt9yVKXiFN6GeAjQLm8iQB0G1gYKkfAo2+UC235wCq/qKkWVmfEF
	vNAfqVWMwaWwFDcH/bOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1JV-00000000vAp-0y0U;
	Fri, 11 Dec 2026 14:09:33 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1JT-00000000vAU-3BVj
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 14:09:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF9DC62816
	for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 14:09:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9721C1F0093B
	for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 14:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998170;
	bh=TS9aAHAYn3kN7cgnNvWsJQ4B3QEmKZGVjEkFQlxwMHQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GZb5azviC05MP/Iguw/haCXXeQ1jMfwNlkQcmylbM+hQ0kM+VT/5puo8BqECsWDBe
	 8v9FMVzgoHXHCLPJ/yd6IvRSXpvJwMFz/Wswkt/gJLWzZVnYnGfwFAwNYyCCkcf2Ot
	 ER4YfXG+viOQb6ndfkCbC2xhkNVJziyA1vGLREBPBrVEZzEFtlQWZe/LCPOAQA5N0i
	 nlVImZDKgdwfs4xN0Wfx0mBELa2arO2C1OtfVMZbST88oAovxhwuLRIdQC5dMOUrC7
	 JQ792xxP/rstyrsBedvsGFU4XdPFpeBZhLEYc7GXmRA/lpg6+DflNlM5wKqdEl5Vfr
	 R577MHddcWiFw==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so600348e87.1
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 06:09:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEG9AX0j/n9ouPW6bKZvTeGZOcSaADeyJHzV6bE3aC6aJVGLOVTYS/LuVjx12domEw0ELKd2T4fZAXKf67WbA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGhpCvH08naArciGOCaR7zKEIhz1EN/is5IWFGNkbbaupC6QELZ
	LfQ0VoTUMDJjTZsS/2BbXxqCUKVRO6oxwWiUmW4PQa70LE85ecF1Mwi8orsdWwp/rYOe+oez8Ry
	vcyWuezDFqKNCOrndqJhcOK5eKgtFaMY=
X-Received: by 2002:a05:6512:3c92:b0:5c3:ab7f:4bc2 with SMTP id
 2adb3069b0e04-5c50555f237mr731706e87.55.1796998169420; Fri, 11 Dec 2026
 06:09:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
In-Reply-To: <20261130142053.189002-1-shubham.paralikar@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:09:17 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7gXmdxE_f9JpbDtOjr3imucymZopgb7Za6fqiJRjG-w@mail.gmail.com>
X-Gm-Features: Aa3M54rcyvUCvU0tsgC2kVVNYJmK2h_LbpmnuPw6luWUxvhDE60m22MbD24KscA
Message-ID: <CAD++jLn7gXmdxE_f9JpbDtOjr3imucymZopgb7Za6fqiJRjG-w@mail.gmail.com>
Subject: Re: [PATCH v5 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Shubham Paralikar <shubham.paralikar@mediatek.com>
Cc: Sean Wang <sean.wang@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Fred-WY.Chen@mediatek.com, Arnab.Layek@mediatek.com, 
	linux-gpio@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

thanks for your patch!

First: look into what Andr=C3=A9 said: split up the patch it is way too big=
.

I have some overall comment as well:

On Mon, Nov 30, 2026 at 3:21=E2=80=AFPM Shubham Paralikar
<shubham.paralikar@mediatek.com> wrote:

> MT8901 and MT8971 boot with ACPI firmware and both describe their
> GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> SoC gets pin control, GPIOs or EINT interrupts.

Is there a version of these SoC:s that do *not* have ACPI support
so the drivers should actually have device tree bindings and
.compatible fallbacks for that as well?

Yours,
Linus Walleij

