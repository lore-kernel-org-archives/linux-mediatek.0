Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053C7606A32F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 08:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T+vUK4JV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MeIySUbn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Subject:Cc:To:From:Date:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=; b=T+vUK4JV2f1TiAwUkmEOa6PD5N
	MPbsn5hmKjGVR9V9F1OAhJyP2fbIPOdFNZ9CrThlEikKZa2WaAPBJd9A7nd609eFkewMzm6M9k0sz
	vifzvyw6qf+uTsBKb0fekkIyVGL7Mt5XaN7wuKTq7pnaAK5ne9EVk2JYxL7tvSvDtUIdgL92cgFl0
	WuqbwWSBqLRzE9mcbbpdvJRNG/5nGjYvqOuXAEC2a/ktz8YZ9j0g04ZGlm6Sntioi5b1R0ARYUP+3
	B/BD2kMQJrIFrNr6ZwIOv6wAdWdO2BYIi+CkzivmXDdUurSbM0+5sTBSQi+hIy8PFyyrWJ4n2eMNg
	NeYdA+mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO5x-00000009viL-25ip;
	Tue, 15 Dec 2026 08:41:13 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO5u-00000009vgo-4BC5
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 08:41:12 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so370819f8f.1
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 00:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324069; x=1797928869; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
        b=MeIySUbnRXq+SC+k0cHNau88vt2ickdBVR7gFNiW0Cee57a7FQBTqcXy993snJ856t
         QJA/MbibbxCFtR78Ps7kbSPiIDp/fVRGEItKmNavzAUai8G5Hbps14FIG7iGQSbk4laf
         wdFkqrEL5omtZGRXrMT258Z7CeCviTBcnDKlQrGSgw8kqlckAGOduNbKtj2lgkG9wCRu
         lWmgNu6NgMR6HtQAp1Uzo+p8BtS2yMhY4DjwljSDxiLOA7bb4s0a6aXKFRImmDVey5Vk
         uCzeAlX1tkvcKQC4mrAvwrHS9RHIrxH0NYztEJvybNib5gQ3n5sHFld5ZlxHxiBb9MHI
         qj8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324069; x=1797928869;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dVibm1WDBUHFBewpUfG1Dq91TATLOHARkyfHuVU/XPQ=;
        b=B6AkZvRdnLAyCMeWut0hxux3iIs92/BnaouFuL/Lhty3OE22DG7LHiuJAfQXpsnL7D
         oF29hdE/fIRPYRKiTqltTf6oSL40Hnobzk+MqaLfaptpLQbz8ozbrTxWxlQFK7PpXtJp
         MgwTM0Ydaw7jpRP2obX3t47kqhFzabKoNA5kShDv2F2NnA4NMKx8xqAmjwQ8YDL75UD/
         aZToTg8lD1vh5wBhkreVI741u9zwWe7s/SvTxWCXOh6F44EI0Db9yNO4/wL/Ti4ALuNk
         7C8yy2m8nMv1cO5VcjAag8RxyKrisx5acsLiyyyH45qVsKvr3eBgfa3Yul2fUd4aYjpr
         LtOw==
X-Forwarded-Encrypted: i=1; AL+hErFRfk4M53XVXPvC1LnzQWNCZyquqk5B0g+vlhpJTKIaqjjdKlN6UAypMrhVC4Iq/51Fhh3xylsLUFV7jKlBkg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHoRQa+JsMfAoT7TWjXOLZ9ESJL3yXTzU3H1oNZ30Omu1D71B8y
	YtiPNWW/v5Eyf41XLo26buyYj0sb2I+UdVrFYCcgNpLezPzXoFtNvBj3
X-Gm-Gg: AZFdTZdXLro00gokULzMiCHwwpNquQ/+SCvUc1PxvQNAYGrfReaaBXaXvf4mln/hvo+
	Lut9vEX6/lX7HnswVDnnqZM5MYHach4BePTuFAXoy09rMsaA5/kOv3CK+J8bmbpuwBZbXJrQvWQ
	0N5vuXfXNdn+B3vwYA2zdp8BOQLtf7i84bvOlz4LXavYYGCegL8XxHhSOaQ4FRq6P2Tq9S/xbia
	Id2dxyaETtuG+C7X8TltluNvJl8QmfE65aCsqoenYBHGf3Z+LkxjJY2Kxbx1hfYWrC7Wv4OK1IC
	ZqWiV0RWQA9beRyoGrsrNzyQJtoWaZxp7QU8tWlQE00kinIVHVFFiFhPefL7y/YW9jxlMk+jYmR
	N2/+xVx/NZGsQtGJ5tLRp2YxNPZPQGq6ubzN9lc9yVsXeyd4zjh5inO8CrnsEhsv6gGYyDlY74h
	R1bFM80faNlPR2M68PuM6RaibnNzrUFw7D+qwnjuvXptCt7RlIQdERI5o3skmtCNUDu3PtaSFzw
	JD4xzCPZlYb1nrrVSYaVVJdH+8GE47VdTYTQT1rqaFbpwnrQqa+c04UJyvHEjfO6AeNAcgV85mY
	QsdGocbBZAIGdIjl0YtdPnjfgH6izk7jLdUGMLLP0xzgjf+FySIwdEwU2lhUxjne0V8Xeid6igt
	9/YrMOqcQH17kYV3YHtZ3MiMNObhcyB8z3OqXUA==
X-Received: by 2002:a05:6000:4285:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e5599705f4mr13804080f8f.27.1797324067838;
        Tue, 15 Dec 2026 00:41:07 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fde7sm2156824f8f.7.2026.12.15.00.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:07 -0800 (PST)
Message-ID: <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com>
X-Google-Original-Message-ID: <ayD9ILxU8_16T5GM@Ansuel-XPS.>
Date: Tue, 15 Dec 2026 09:41:04 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for
 AN7581/3
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
 <willemb.16d57a3650fc6@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <willemb.16d57a3650fc6@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004111_075893_14510757 
X-CRM114-Status: GOOD (  37.55  )
X-Spam-Score: -2.1 (--)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> Christian Marangi wrote:
> > This small series adds calibration support for Airoha AN7581 and
> > AN7583 integrated PHYs.
> > 
> > The calibration logic is quite big so I decided to split
> > the driver from the mediatek one to keep things organized.
> > 
> > Minor change were needed and just additional symbol to use what
> > is common between mediatek and airoha PHYs.
> > 
> > I followed the naming pattern of mtk by calling the new source
> > airoha-ge-soc and related config.
> > 
> > The calibration use lots of static table and software calibration
> > at runtime instead of using efuse to calibrate.
> > 
> > There is one pecularity where some register and calibration needs
> > to be done on port0 first and then with the related port.
> > 
> > This is O.K. as port0 presence is mandatory for the functionality
> > of the integrated switch and it's assumed to be always present
> > on the MDIO bus.
> > 
> > MAINTAINERS is updated to reflect the changed code.
> > 
> > (this was tested from a long time and also verified by Airoha for
> > correct order of calibration)
> > 
> > Changes v7:
> > - Readd missing patch for __mtk_tr_write
> > - Better handle EEE
> > - Better handle master-slave config
> > - Better handle locking on trasformer selection
> > 
> > Changes v6:
> > - Fix deadlock with phy_package
> > - Lock the bus when using the MMD package OPs
> > - Better clear and handle cross PHY register
> > - Fix non negative offset in calib table
> > - Add imply for Airoha SoC DSA driver
> > - Fix wrong documentation description for function
> > 
> > Changes v5:
> > - Add review tag
> > - Add additional helper for phy package
> > - Use __phy_package helper instead of phydev_p0
> > - Better use lock and unlock for phy package
> > - Configure base address for the phy package
> > 
> > Changes v4:
> > - Fix typo in Kconfig
> > - Prevent out-of-bounds for zcal_ctrl
> > - Protect concurrent rext_sw_calib_done
> > - Validate port 0 presence for calibration
> > - Correctly set shared local variable
> > - Use phy_package_init_once for shared tables
> > - Better handle early exit restore
> > - Better handle phy_select_page
> > 
> > Changes v3:
> > - Address comments from sashiko bot
> > - Apply review and suggested changes from Airoha
> > - Rebase on top of net-next
> > 
> > Changes v2:
> > - Split header register patch from cal_cycle part
> > - Fix missing EXPORT_SYMBOL_GPL
> > 
> > Christian Marangi (7):
> >   net: phy: mediatek: export __mtk_tr_write
> >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> >     header
> >   net: phy: add additional helper for PHY package
> >   net: phy: mediatek: split Airoha code to dedicated source
> >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> >   net: phy: mediatek: add calibration logic for AN7581
> >   net: phy: mediatek: add calibration logic for AN7583
> > 
> >  MAINTAINERS                              |    9 +
> >  drivers/net/dsa/Kconfig                  |    1 +
> >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> >  drivers/net/phy/mediatek/Makefile        |    1 +
> >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> >  drivers/net/phy/mediatek/mtk.h           |   16 +
> >  drivers/net/phy/phy_package.c            |   59 +
> >  drivers/net/phy/phylib.h                 |   78 +
> >  11 files changed, 2686 insertions(+), 531 deletions(-)
> >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > 
> > -- 
> > 2.55.0
> > 
> 
> Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> drivers/net/phy/phy_package.c (missing return value descriptions), which
> failed the kdoc and contest gate checks, and repost as v8.
>

Ok but it's getting quite annoying to post revision... sashiko signal a
single medium problem... fix it and they magically become 14... and on
other series you post patch, they are ok... then after 5 days magically
"cross-review" and you have even more problems and you also have those
review embargoed (for not a specific reason since the embargo is to prevent
user from spamming net mailing list and wait for the 24h wait time, so you
have to wait even more days to check what the bot imagined as an issue...)

This is personally not working out at all.
 
> Also, you have 22 outstanding patches on net-next, above the limit of 15.
> 

I'm greatly confused on this now. Considering the patch gets flagged as
changes requested when sashiko found the minimal error, I'm not sure where
the 22 outstanding patch are. To my count it's really 3 pending (actually 0
due to cross-review) on net and they are some fix to phylink.

Also "above the limit of 15. Did something change and now the 15 patch
limit transitioned to "from each series" to "globally for each email?"

Last time I checked the rule it was 15 patch max for series...
Would really appreciate if you can clarify this to me...

> pw-bot: cr

-- 
	Ansuel

