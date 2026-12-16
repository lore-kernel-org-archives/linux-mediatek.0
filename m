Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0DB606A32C
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 00:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qA4/Y2In;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CuutmWH5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R6cmpAqiTER0uYZYIamltvveHP72dF4Sdal8z+biGZE=; b=qA4/Y2InOuy537/YdS6oyv+0Tz
	0qRvT8hPt3kZslmfJ0SRpEwg4FxqSI/tFdtajgSGpokZLkhJk6ki+42BHKKuP9YI0S1N/pnp2eHR7
	qV4OH09Wi8+rlR9vl6xfkCajU5dSCW5huA0Z01g2/DdyZcL7kOuKk6iHGxkKfSdYYdsjE4+fsxM8T
	iGJhp2ghjmS280XBl5N90yhgaINefZkviNYiyZG3pCCCngZttCdW5ylBKRRdio/CGwXKsVSbUe8q+
	iLJGR+PhAXbs+tzVtQUVoXFTHhddI2/ySWciyEUsY0I5FxBf9SLb9hu5fBd20nXnTU2tB3iUysv48
	PwfKrZJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdd0j-0000000BxES-0Ib1;
	Wed, 16 Dec 2026 00:36:49 +0000
Received: from mail-yw1-x1148.google.com ([2607:f8b0:4864:20::1148])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdd0f-0000000BxDO-2eDB
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 00:36:47 +0000
Received: by mail-yw1-x1148.google.com with SMTP id 00721157ae682-8b4fc2d32caso21695337b3.2
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 16:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797381404; x=1797986204; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6cmpAqiTER0uYZYIamltvveHP72dF4Sdal8z+biGZE=;
        b=CuutmWH5wxRKquFFjyT/dgP8oBhsoWY4EVok78V0RtJd6+osOOvwc964Yi4KYbeeVo
         /nlECZAlURxmAuCQfYlVvYCd4Y9Rnyk0tRJUpTQDfbdX09vR6XHK5OG2UB4g2YMQT/4h
         +GKwMJ2k8P7JRFditQYRHKSAo7av7u+ZJ9CMhcq0l8X7N6RYQHwzAnkgt4rn3+V0VYwW
         uH90TTclS9pEI2wBlQ93ugJYcf+6TTSszP/vKjCqK9zbk1wEIyD9+0WnDD09wljJ9JlM
         WjGhfIYzuqsBsUXbl8u4kOsdSmzBH4WFuoprCGjdK9JQNaJ7sSG59BV+um5Xj5wX5UyO
         4BqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797381404; x=1797986204;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6cmpAqiTER0uYZYIamltvveHP72dF4Sdal8z+biGZE=;
        b=y5MITwX3G229+Pbh6devsGkutV+UVKPV+f6vtAtZqxX4W8VjyWMnDOJVBrrjnnLZc5
         EgnzALXwvLz03nq8prLVNLZ3Vphai//godXAlDxdd2kEJx7uiRtME8gU4l2XS3m7Dk+4
         4aO2qIZxtsRiUYcBCz8d8mIA6JBDBqvp/+s+uIAZe7NUcD9dMfEJ/bqSAu0EkiDB5Eva
         aUaxDuXGP+P9bsfu+OPL55qibwLifyRTD+NGvJNSlu2GPThtA6Y/NjTphbFSumFdJH1u
         2U0Ka0F7aKbIwk76K/OfUL7sGM9tA5SuSFsymCRZ9d0rH3FDBHE5oFeKytObkn3UEE/k
         0Ydg==
X-Forwarded-Encrypted: i=1; AL+hErG48CIYbqtekbgQruTqmiTEzUmq0QygX9bboOA/wFkWTX1Vxv1lTiRoqwWVwt1r+tPYkjh29AE2GXxkTiqczw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGKzONXV1yHxadl86duGPBVh9IVXYbLxvqTyRKA6XiMAjtoMFUU
	7FHAUrALdMWOg9isfJdU5cbmtFlXXUwktjWwZzIIQPda30zP8uBqnfB+9Li1ijCDm0cso9rqDt4
	2Bdpb4oy6tA==
X-Received: from ywg25-n2.prod.google.com ([2002:a05:690c:a0d9:20b0:8b4:f811:cf45])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690c:e184:20b0:8b5:5b0b:9061
 with SMTP id 00721157ae682-8b7bf2b6a24mr776467b3.98.1797381403612; Tue, 15
 Dec 2026 16:36:43 -0800 (PST)
Date: Tue, 15 Dec 2026 19:36:42 -0500
In-Reply-To: <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <willemb.16d57a3650fc6@google.com>
 <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com>
Message-ID: <willemb.35888e0882403@google.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_163645_690642_B7BBA729 
X-CRM114-Status: GOOD (  41.76  )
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
> On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> > Christian Marangi wrote:
> > > This small series adds calibration support for Airoha AN7581 and
> > > AN7583 integrated PHYs.
> > > 
> > > The calibration logic is quite big so I decided to split
> > > the driver from the mediatek one to keep things organized.
> > > 
> > > Minor change were needed and just additional symbol to use what
> > > is common between mediatek and airoha PHYs.
> > > 
> > > I followed the naming pattern of mtk by calling the new source
> > > airoha-ge-soc and related config.
> > > 
> > > The calibration use lots of static table and software calibration
> > > at runtime instead of using efuse to calibrate.
> > > 
> > > There is one pecularity where some register and calibration needs
> > > to be done on port0 first and then with the related port.
> > > 
> > > This is O.K. as port0 presence is mandatory for the functionality
> > > of the integrated switch and it's assumed to be always present
> > > on the MDIO bus.
> > > 
> > > MAINTAINERS is updated to reflect the changed code.
> > > 
> > > (this was tested from a long time and also verified by Airoha for
> > > correct order of calibration)
> > > 
> > > Changes v7:
> > > - Readd missing patch for __mtk_tr_write
> > > - Better handle EEE
> > > - Better handle master-slave config
> > > - Better handle locking on trasformer selection
> > > 
> > > Changes v6:
> > > - Fix deadlock with phy_package
> > > - Lock the bus when using the MMD package OPs
> > > - Better clear and handle cross PHY register
> > > - Fix non negative offset in calib table
> > > - Add imply for Airoha SoC DSA driver
> > > - Fix wrong documentation description for function
> > > 
> > > Changes v5:
> > > - Add review tag
> > > - Add additional helper for phy package
> > > - Use __phy_package helper instead of phydev_p0
> > > - Better use lock and unlock for phy package
> > > - Configure base address for the phy package
> > > 
> > > Changes v4:
> > > - Fix typo in Kconfig
> > > - Prevent out-of-bounds for zcal_ctrl
> > > - Protect concurrent rext_sw_calib_done
> > > - Validate port 0 presence for calibration
> > > - Correctly set shared local variable
> > > - Use phy_package_init_once for shared tables
> > > - Better handle early exit restore
> > > - Better handle phy_select_page
> > > 
> > > Changes v3:
> > > - Address comments from sashiko bot
> > > - Apply review and suggested changes from Airoha
> > > - Rebase on top of net-next
> > > 
> > > Changes v2:
> > > - Split header register patch from cal_cycle part
> > > - Fix missing EXPORT_SYMBOL_GPL
> > > 
> > > Christian Marangi (7):
> > >   net: phy: mediatek: export __mtk_tr_write
> > >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> > >     header
> > >   net: phy: add additional helper for PHY package
> > >   net: phy: mediatek: split Airoha code to dedicated source
> > >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> > >   net: phy: mediatek: add calibration logic for AN7581
> > >   net: phy: mediatek: add calibration logic for AN7583
> > > 
> > >  MAINTAINERS                              |    9 +
> > >  drivers/net/dsa/Kconfig                  |    1 +
> > >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> > >  drivers/net/phy/mediatek/Makefile        |    1 +
> > >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> > >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> > >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> > >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> > >  drivers/net/phy/mediatek/mtk.h           |   16 +
> > >  drivers/net/phy/phy_package.c            |   59 +
> > >  drivers/net/phy/phylib.h                 |   78 +
> > >  11 files changed, 2686 insertions(+), 531 deletions(-)
> > >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> > >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > > 
> > > -- 
> > > 2.55.0
> > > 
> > 
> > Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> > drivers/net/phy/phy_package.c (missing return value descriptions), which
> > failed the kdoc and contest gate checks, and repost as v8.
> >
> 
> Ok but it's getting quite annoying to post revision... sashiko signal a
> single medium problem... fix it and they magically become 14... and on
> other series you post patch, they are ok... then after 5 days magically
> "cross-review" and you have even more problems and you also have those
> review embargoed (for not a specific reason since the embargo is to prevent
> user from spamming net mailing list and wait for the 24h wait time, so you
> have to wait even more days to check what the bot imagined as an issue...)
> 
> This is personally not working out at all.

Sashiko is a bit non-deterministic in this way.

The cross review is the important one and cross review generally weeds
out false positives.

It's not perfect and sorry if you're hitting a particularly bad cycle.
Haven't checked that. When that happens speak up. In the end a human
reviews and can overrule Sashiko.

> > Also, you have 22 outstanding patches on net-next, above the limit of 15.
> > 
> 
> I'm greatly confused on this now. Considering the patch gets flagged as
> changes requested when sashiko found the minimal error, I'm not sure where
> the 22 outstanding patch are. To my count it's really 3 pending (actually 0
> due to cross-review) on net and they are some fix to phylink.
> 
> Also "above the limit of 15. Did something change and now the 15 patch
> limit transitioned to "from each series" to "globally for each email?"
> 
> Last time I checked the rule it was 15 patch max for series...
> Would really appreciate if you can clarify this to me...

15 patch per series and 15 patches per tree.

https://docs.kernel.org/process/maintainer-netdev.html#limit-patches-outstanding-on-mailing-list

Against net-next you also have the 15 patch series
"net: pcs: Introduce support for fwnode PCS"

https://patchwork.kernel.org/project/netdevbpf/list/?submitter=172773


