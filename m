Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3665F606A332
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 19:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qV/aq6DR;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HLthoaKC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:From:Subject
	:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=; b=qV/aq6DRbl/nt25qE9DxIRJvkS
	l6scUuYOLr2v3YH1gql8jon6yN0CZeogLMIuGXoJUrLtSl9VwVALWjPKh+VQZHHnavlUtesREZpMP
	iehkPFcN+e3s31XFJ+FThjRbZqkZi4vHPfvc6ri4wm+akEsqMm5rjkbyIkkJhl2bpe5oAsBZY8DWx
	EoiS8glktRhBCYO7gxzt6hG1ZtZtn4wu6FmqX7kVF/T0TDQMj/inAcMTlGCAfPUU/SMlE+LwdNAPW
	+x/Ns6K7L4v+4Nw+3kIjO6zydmeBxZ8HibLx5CMY/1dJzDBjKOk5OuVrUblYHvDieKaVXfySUfvRY
	WVWDTusw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf08f-00000005HJq-2Ibo;
	Sat, 19 Dec 2026 19:30:41 +0000
Received: from mail-qk1-x748.google.com ([2607:f8b0:4864:20::748])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf08c-00000005HIx-3AFj
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 19:30:40 +0000
Received: by mail-qk1-x748.google.com with SMTP id af79cd13be357-95266775625so87565785a.2
        for <linux-mediatek@lists.infradead.org>; Sat, 19 Dec 2026 11:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797708637; x=1798313437; darn=lists.infradead.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=;
        b=HLthoaKC+XJ3NRtm0ml8cCbL7l3UBe0jbEH1g0YH9nqFGnDMYjFNFbW/FCfW/HoMKp
         E56kz6vs90jq4TjaEgt9havyD0WcNLBY3LupNexV8L90mLgaJZ+1C82X+MuTBcHzMaj0
         oAWo7T/0OOX39vToD1Ab6nC0DtoDfVFgkc+YB9i3ElI1RU007my7K54TB7VVZ28RdqLI
         SXM8lC3UUL2IjKkUDGx2LkQ8PbmO373cN8jQGtUwylMX7aIwt827/LtDUEBUY4aIDMCQ
         W/2U+zyO9Jbz0Qfe0JPhgAMfsdNBMgJ7PhP0smycHVT7zDFJu+9BW2l+hWqR+/ker7W0
         Mx3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708637; x=1798313437;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8xIKCdxdsay37sMTFp3ztEgvz/dW4Jabta3cdzP0c8=;
        b=lAL1XEIfzWj4eJzPDFeKu5iVuEuukK4lqst6UtAUxeqIDCRfGjjkQ5krKLU3abAurN
         TkMuykIry2rKaFt2D7sjzU7tQ0meRVXuohP/m25YOSIgkeIadhF5ty4eiVgRd+dwYkAw
         OCNBJbR6EKTUXLKHFm25b8kqC8cM6xV0boCU1Y91oA/C9NtrIA6xUNymT1Uwx380Fn5t
         Aj8dH8SaukYKcQXWVVpLuOjkU9vYEFUkFIzZvwTrc2YPyFR6dnyeG+HS8tv7wtoQsdST
         Sjz5YAvopKAom49uKKE0AjTrxAwMOs8CthdUJKuIX9Z7SeXFvKroo30o4DoMyUJbk6D1
         4reA==
X-Forwarded-Encrypted: i=1; AL+hErG70usFvwLM49l1+F1kZbuACbN7WHt+qT8EzDqGCBObsSWVGX8TYJ72krfUO31sOF1z24RmbgNDzPukVffjaw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGBDlJJqdWD7F0taq0TneN9N+Ep/lK4Xk+yhFqvDmgV9Fvxn2tj
	4rszDd0GK4+j+6qE2aAWGb3juC+YM2eqeaArsAL02HDKbYUJN3P2M2nzTmS2oW1RoAkGW/WhrPz
	xk9VdikUVkA==
X-Received: from qknwb4.prod.google.com ([2002:a05:620a:4d44:b0:94a:ce95:3f95])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:28ce:b0:949:733e:ddd8
 with SMTP id af79cd13be357-951de5803c8mr466878885a.54.1797708636643; Sat, 19
 Dec 2026 11:30:36 -0800 (PST)
Date: Sat, 19 Dec 2026 14:30:36 -0500
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
Message-ID: <willemb.4ab64c3db79e@google.com>
Subject: Re: [PATCH net-next v8 0/7] net: phy: mediatek: calibration for AN7581/3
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
X-CRM114-CacheID: sfid-20261219_113038_855210_CE02522F 
X-CRM114-Status: GOOD (  26.50  )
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
> Changes v8:
> - Fix kdoc warning
> - Make the calib table const
> - Reduce too long lines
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
>  drivers/net/phy/mediatek/airoha-ge-soc.c | 2065 ++++++++++++++++++++++
>  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
>  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
>  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
>  drivers/net/phy/mediatek/mtk.h           |   16 +
>  drivers/net/phy/phy_package.c            |   61 +
>  drivers/net/phy/phylib.h                 |   82 +
>  11 files changed, 2701 insertions(+), 531 deletions(-)
>  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
>  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> 
> -- 
> 2.55.0
> 

This series fails to apply cleanly against current net-next
(drivers/net/phy/mediatek/mtk-ge-soc.c:1179). Please rebase onto latest
net-next and repost v9.

pw-bot: cr




