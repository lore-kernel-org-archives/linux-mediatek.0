Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEE2606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 10:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l4kGNs+a;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijqQ4OKG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=; b=l4kGNs+aWGuYD4TIiIWSqh9dXU
	ogEuHmQOo5x99V11wHrJs3uUnOCjx6DSDiCVA09iPLoIQ0YFbGpo3U4sGne4lT7eBcKyq4lTOyxit
	f46Wa+0BK0r9shd7dy268MbZwAfeowYWPoRN7CDbBNMpm6GDSOFu7PUKe/KEUeEcYM/uWQcsKJyZK
	9dYyTH5RRKL5/hM5Lm+ksRxNfr6X5Rfsm/1tsVctmjhczz/bARfxv2SEMja2zhKs2XKpJ5qfWK1gg
	oKfRYwzbAPv+S0pPw348rRgFhL0aczERz8CQRJaeY1iwYayRSKfLgjr8W8F22Tjr1eHuSavQXidBx
	p+Ja9Dzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPZi-0000000A7IR-1WOi;
	Tue, 15 Dec 2026 10:16:02 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPZe-0000000A7H8-2glu
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 10:16:00 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38a456f1491so956080eec.1
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 02:15:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329757; cv=none;
        d=google.com; s=arc-20260327;
        b=n+5SuPH4Kz03OSQxn/18lkDIfsN+RnZQ/x/pw3IEmAqu0GW2ku6pl6RZuKzu33pWFZ
         yQv5oiYGPq/fjvqjLsU/6b0/5IyOkRPtlF0HhSwOnX0rm0FRzu+S5ELd0pUsZNCxlEkl
         gHDLm3fMW7AMhY/T8Z2KosmOKvUUGkWMcuYjjCsUCLQUlLSQnD+eQC1epD7KJZhJ2AwW
         scVc6Qa8E8iyB58O6iREeScrnMrhihuMdCFXA1vnpl8m/NAug6UInURIqSBIA0o87xUD
         Y/eN/9SN+CtVg1bM1MsCC9LIYVcixoob43aUH2GNvNL/B9uN/FO+etmkYIinQqjEQHuT
         wiCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        fh=sYjO781waDgV0dwPyfwWZU0Fc/vvquT3i2H5fFXj3Rc=;
        b=ht8qnVLz440Bmr9zaA50m9ZSPnKRTmNUYN2nUVIi/ejPMhPib9lKWHMAvS0AFe3vUD
         NDhUBbTp3n0SLgMSQqryfpN78TeNFc+Kj3DeQ7d6kGTXNfO1MLmInTPTqBuMejF1mXlT
         nUCZ032P77YJmNyx2YzCL/jGUpInSBwKQZVy286b+o3un5ztSC9bjuZTbL26AYIiGE7f
         mYhNHpNpjpcAVq3LdWbpkwZ11898GX7yrUhU7wjTkU4wE253ppxSGg5aChO7p1qp8uOX
         RuElxgPx7k3aS8Kq4EprNa9+ibME+RNR7Kuk/FryR76d7NtdFNd9nw6dd+O40NnZ3fcT
         aaEw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329757; x=1797934557; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        b=ijqQ4OKGm+uLhJCq18XDMEo+3ErIpBHD/sJSLxd/ih1MAD2nvUWb1osXfFE9qiZmuT
         zCS6pBJ+/YQ6rny7WddWQ2P8sXsg3iGJpGC+EkP4N+VvxEBWJY523UWH0z6ZgoRNkqnW
         pyxyItmDqmsTM7vUNgIhMhQftubu5oyh/zevJ4tUcmxZCOS8PUjvhRvaDNYft+wFKqNn
         SOFsXIQr1oHiIkoaVk2z3ET2ApY2n/Yu+2pVo+xI0v+sfn43gnWpq65Zv03HlyaqWQZN
         2Wp0Wu6aceBLKMfPjP17+jFbl0zDxrmjX0OGbD/x5AY9+N7vVCiVkEt9Qb4r3CFKhwii
         t4Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329757; x=1797934557;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        b=uqgnkwb8CvfC1he0T4MW72wkUBvhwVpea6kh3I8RXaMK7wA/Dm9lZrgulzVLmfAX4Z
         Mob1nuAiiDlosNmASSWcUv94tivvQi2Fyd0alYW4IK6UkEjgbc74a6VU7ig8xF6z390Y
         ndHorLxN3hUJVbuW05g8uRKuoso1VUYNXvgqvoLEbtNc2iQyveWNtu5hT9G5GQndz3yR
         Vu2X3/e1a2Y9yYUqoYu8Vw1CcIrERap1Nh/6EfKZX6vpPyncBBAAXiNvMNIyNuDBRd7e
         oP+lgwkT8VKyL29XHeD9PWWE5OlrlULAFCB1372yIEDhxQq1MLVtUPQm7rtl/1TvcNOh
         WvcQ==
X-Forwarded-Encrypted: i=1; AL+hErE72uOBFApxRCnddNZANj2XQoXHQ5iHpYY7IPxBmldHJKFEOXMXAKi0BCzrySdWHc6a7Dge3UnSdqesh6Aolg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEeVp07lZmz/LsvkhLWpjKeGFwWjY8MwfyVsXBqcvOdrOpa233c
	Zoos79rxU6lXklApCS3ZP0XWQ4MhBiLl+vEvL9U2t8aISdb0RDBmblmdBT1PUCU8JYEg89+kjlA
	BOUPy3RCCoCmhgYdpuDaXR8E6YNnm3Ik=
X-Gm-Gg: AZFdTZdMOcTLWc+9lrsHMvjcIzFiHP32fXnH0SipAcjg5EEl86ZbHuB7K4GYt3aiXpD
	Hj7RGoZSfC2aBlpSHwDoHs3VH4iNdRgPvbiD/5d5p5e+wZ+DChfN6jSPB9rVmqgoZTZIkNXvnsR
	+fAJI9Z+cSKOSblWp8VZW3mjJoCNgsXigjVFQV6+v+jHtC+K7+chn7fi0xr1hIWGyzCU+MgMDPC
	Tvly7IizwJjPtd4sSR6WKwSUDAmJ4s4UPx7Ig0t+mFdj1tupTbgX2LfbwecCaqSJLVKqx+83PNV
	/1vxnE74Kc+S8j6cZ9KELRl4EJwCsMUrCEnq5s63SfwP08+w31pAhdkLi1Ghjz6BQn2bPRbEkvK
	eVgJcTNBwTcmwS0uwVShgwKmV9BpmIrESVn3cr+jYqs8YhJ+c9/tFxXJ9kui/UJcZNZ8=
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id
 5a478bee46e88-38a40ad6d11mr2438303eec.20.1797329757332; Tue, 15 Dec 2026
 02:15:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com> <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
In-Reply-To: <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
From: karpacho o <karpacho8@gmail.com>
Date: Tue, 15 Dec 2026 13:15:46 +0300
X-Gm-Features: Aa3M54ojI3tOZQCbO8kcfLd26X8XtjlBogGdbHU_qI-xazH5t1St7GSUe0Y6OAI
Message-ID: <CADnuhziUd-xozvJ0tf0nRt4pSoi7SNvUAHxjsmBh7X6B8+Kntw@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/mediatek: Two fixes for the bind order
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_021558_683575_6A41B93E 
X-CRM114-Status: GOOD (  11.93  )
X-Spam-Score: -1.9 (-)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:45, Roman Vivchar wrote:
> There's an active mt6768 effort [1] for more than a year, with initial
> support already on the list [2], and display support in the fork.
> Before sending any mt6768 patches, please coordinate with us instead
> of duplicating work.
>
> [1] https://github.com/mt6768-mainline
> [2] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2447e@protonmail.com/

Hi Roman,

Thanks for pointing this out. I wasn't aware of your series, and I
should have searched the list before writing "will come as a separate
series". I won't send MT6768 SoC patches on my own.

What I have is a port for one phone, the Samsung Galaxy A13 (SM-A137F),
booted by its stock LK, with the SoC parts written for that phone. I'd
rather build on your work: I'll try your series on the A13, and send
what this phone needs on top of it, after talking to you.

These two patches are about the drm/mediatek core, which is why I sent
them now. I'll answer the review points in the patch threads.

Best regards, Karp Arabachyan

