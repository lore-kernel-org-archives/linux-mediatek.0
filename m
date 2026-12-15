Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D55606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 03:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yCExVxsB;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OuEQE2J0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:From:Subject
	:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=; b=yCExVxsBYb+LDnMnF9+FvwOUdS
	XZgZKJodZlBf9/+XyB8GyvKibCJCxBzmrdv8xD2Zuloc67VkHIKc+88RURLTHf5dvzRwImPPRHZDZ
	lqNR74CUaXQbJ/kmrRO56S7duShRabBaEUiGNGXJ2UljS8j3fyOC6hT4SCIeJIvf5xS06LJdq6IOF
	mwLm7YbMQz7T6qhrDarz69oiK3KFTjCm9U24rVHTottaC+lLiHlaPUWnsXdHgFrTbttJeJITxCA7o
	Wx4gGVjn1zgJWopZJ1Sp/zeMnsIqWy99WvhhPGX9k6sk3ra6cWXR0tZwWpAsE+9YzP8lE7VPdn+D0
	jkMywLdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJ68-00000009WRy-317T;
	Tue, 15 Dec 2026 03:21:04 +0000
Received: from mail-qv1-xf48.google.com ([2607:f8b0:4864:20::f48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJ66-00000009WQT-13xU
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 03:21:03 +0000
Received: by mail-qv1-xf48.google.com with SMTP id 6a1803df08f44-923e8c7d8ebso3119026d6.1
        for <linux-mediatek@lists.infradead.org>; Mon, 14 Dec 2026 19:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797304860; x=1797909660; darn=lists.infradead.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=;
        b=OuEQE2J0ESKJ9KyJMCjVF82+2WniBtAh1belei0ZyFzmRtb1nOXO2TURf/Q+ztY4Ls
         kQUgXJZG0tJX4ziEmBXz9PrUALwllKleTzA3yIMu9opcQIc3u9kIw5DOLYYAIp5LamyX
         2LsyAquATUTugxm+VSyDv2EBnKcm+wSmD4Ow8cs09dN79HVc/N1oFRKF0HHZ5HeGEexG
         B3+8d+H1QY+encVSMKJvEiic3RWRu7S7GgFumegvZEePAJgzfFXoBHGbQQ2MixAZ7CtG
         k44L/MYkRm6uTxFHWjL4Ds/z7/9/tKmLTJSU/stsDwkHp9H8kfnO4A5k3MgjFjrC50QZ
         MsJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797304860; x=1797909660;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qLltzFKHehPbvenoUVxj1tKS7LOPB/yGJVCyiitmqU=;
        b=QiOgnnUw5K76y9R3YYRKLTvO1q8IkZLwEnvLf/lJJlzJDZfKQBBILdtYGqFczfFg6o
         z9Pt825MCDnhEw48ZLfW92Z/6K8gCO8P61NPqRRPlzxg/Aey8UjR4AQjv8+4Rlh7asX6
         DWRFLo35dvx8DMi63jIv7a/nIxD5PxLGISRkbVW3iP2yyYvB5SsVVm6fnPoggFIoTC87
         37i9CL5fsr8Dxo/JVX8q8H5VXjDKCCnNbizXrsw+FOaIydQwfoIZzOxHnuRDqkDOB09M
         Ljiz77a5UlrAKoCryjA0CHqYY3fTHUH4NINjYxuKaRKBQHWFaU8KDjJ1Q48KFno5Ya8K
         XABQ==
X-Forwarded-Encrypted: i=1; AL+hErGX3gXlO9vz53Hk09x6jW0fDIQ7ZVhMBAB/jSfofnD8mZ99q94PwSn2euDQDaYpfz2yLSDh9P8r5tPu7WA8bw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8ThZyGn785numtsF2NTUyHTCdLq09JeeSpUt2tpyFeOqJlZZpR
	MB8IE4R7xIbFmBn9kK2DdIWJpyjFaBz7+nQxQHkMTRxaauL6RAXBFIoIoxvjtXdO8kWH4waF5LS
	sI50wS46hEA==
X-Received: from qkf15.prod.google.com ([2002:a05:620a:a20f:b0:94a:efd:c4d7])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2984:b0:94c:b1d0:3be9
 with SMTP id af79cd13be357-94cb1d03e36mr67151785a.32.1797304859926; Mon, 14
 Dec 2026 19:20:59 -0800 (PST)
Date: Mon, 14 Dec 2026 22:20:59 -0500
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
Message-ID: <willemb.16d57a3650fc6@google.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_192102_302568_A8FE8C06 
X-CRM114-Status: GOOD (  26.66  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Christian Marangi wrote:
> This small series adds calibration support for Airoha AN7581 and
> AN7583 integrated PHYs.
> 
> The calibration logic is quite big so I decided to split
> the driver from the mediatek one to keep things organized.
> 
> Minor change were needed and just additional symbol to use what
> is common between mediatek and airoha PHYs.
> 
> I followed the naming pattern of mtk by calling the new source
> airoha-ge-soc and related config.
> 
> The calibration use lots of static table and software calibration
> at runtime instead of using efuse to calibrate.
> 
> There is one pecularity where some register and calibration needs
> to be done on port0 first and then with the related port.
> 
> This is O.K. as port0 presence is mandatory for the functionality
> of the integrated switch and it's assumed to be always present
> on the MDIO bus.
> 
> MAINTAINERS is updated to reflect the changed code.
> 
> (this was tested from a long time and also verified by Airoha for
> correct order of calibration)
> 
> Changes v7:
> - Readd missing patch for __mtk_tr_write
> - Better handle EEE
> - Better handle master-slave config
> - Better handle locking on trasformer selection
> 
> Changes v6:
> - Fix deadlock with phy_package
> - Lock the bus when using the MMD package OPs
> - Better clear and handle cross PHY register
> - Fix non negative offset in calib table
> - Add imply for Airoha SoC DSA driver
> - Fix wrong documentation description for function
> 
> Changes v5:
> - Add review tag
> - Add additional helper for phy package
> - Use __phy_package helper instead of phydev_p0
> - Better use lock and unlock for phy package
> - Configure base address for the phy package
> 
> Changes v4:
> - Fix typo in Kconfig
> - Prevent out-of-bounds for zcal_ctrl
> - Protect concurrent rext_sw_calib_done
> - Validate port 0 presence for calibration
> - Correctly set shared local variable
> - Use phy_package_init_once for shared tables
> - Better handle early exit restore
> - Better handle phy_select_page
> 
> Changes v3:
> - Address comments from sashiko bot
> - Apply review and suggested changes from Airoha
> - Rebase on top of net-next
> 
> Changes v2:
> - Split header register patch from cal_cycle part
> - Fix missing EXPORT_SYMBOL_GPL
> 
> Christian Marangi (7):
>   net: phy: mediatek: export __mtk_tr_write
>   net: phy: mediatek: move MTK GE SoC registers define to dedicated
>     header
>   net: phy: add additional helper for PHY package
>   net: phy: mediatek: split Airoha code to dedicated source
>   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
>   net: phy: mediatek: add calibration logic for AN7581
>   net: phy: mediatek: add calibration logic for AN7583
> 
>  MAINTAINERS                              |    9 +
>  drivers/net/dsa/Kconfig                  |    1 +
>  drivers/net/phy/mediatek/Kconfig         |   23 +-
>  drivers/net/phy/mediatek/Makefile        |    1 +
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
>  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
>  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
>  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
>  drivers/net/phy/mediatek/mtk.h           |   16 +
>  drivers/net/phy/phy_package.c            |   59 +
>  drivers/net/phy/phylib.h                 |   78 +
>  11 files changed, 2686 insertions(+), 531 deletions(-)
>  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
>  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> 
> -- 
> 2.55.0
> 

Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
drivers/net/phy/phy_package.c (missing return value descriptions), which
failed the kdoc and contest gate checks, and repost as v8.

Also, you have 22 outstanding patches on net-next, above the limit of 15.

pw-bot: cr

