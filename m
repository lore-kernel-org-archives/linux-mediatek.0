Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DAB606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 01:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y03Kaqbv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCNAkvX/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=; b=Y03KaqbvlTUvYFWH58fBMT9UOp
	9kT5Xji3FnYX6ojNipkjgFTWc02VPfAKSsNG84UrP+02bKS0YlsAzb80TR7mDZQdVzHZ/Pt0v/Gqu
	alb2Xru+RQ691o1sITO2YyHaodvzqZMqVojc5o5Gk4/l2dGOJzd7Wu4RMRz3EhWhCVY0khRPZrcXz
	Qm9hKqnjcpvoEoUNjhHpnWLylcAAjRMklCt07RPpvyN3necVCl+if2AsHt6IDrku1nnwCmEsxMhl8
	Nwf96Zcgm6x6vHclte13LrcBnnm+gS7kvOFdfzDAwaM6lccowcy8n2OZ45TKspq/OH26eIVMcVSij
	dlNqkYJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddWs-0000000C0no-0BT2;
	Wed, 16 Dec 2026 01:10:02 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddWn-0000000C0ml-3wB9
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 01:10:00 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-921df18a675so10927916d6.1
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 17:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797383396; cv=none;
        d=google.com; s=arc-20260327;
        b=SNgkqcWvkpbqK1Wm4JpTyd6a3yU24iDs2ZdfR8pm5io+BU7qCrhEHOt4Ikv3awCfuo
         H7M8aDMB7Unf+MNn4C21Z0uQ4p9kLb1n74kNOrbmj3q+OAOm7lhtjvUC3MQtQs8Pm61L
         421Zwzu5DIJUgytgewr3SUbDq+K0v7HaBo8Ck4neYPs6GXx4XHGwlkDyf9m0IuYuEdiA
         Nm3oyMBPP+5TD0EJJ1Pf7neWsmCIhycBTT24yE4kFUv/87lc4IwLMuaGAC+cEPPwRPGX
         QEwQk8NqbDvcSs1eH/gDXLNnTJSMpaLMrXPidaO4Spu/95UGxrtyC3297CyYGpc6+TTr
         tk1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        fh=9VCmneWcrg70ONoidODsRaEly0qI3KHK2x7S+QYSlok=;
        b=CTOSACflRXIxFyTEPqQtuD59pAKJqSMEbfKeLDPyiGGAowk5P7ruexpB1YuqJWIPCB
         d44BOyqL5msMiiFHW5IXV+QsC5XhCTokusl1n1tWNt6J45ADvkdH480bmfMcVbStfGpT
         IH7H+z01X26fXRJd8nUjb8jkmLW7jBd5Gp/tl8hZyK51w3qlVQHvJx7Q4K3XzU/mqOTt
         R0JWS87wW33D3nHueoYMrP+++8CMnOywRV5uA8BqHQKlW/cvtGYFKuM9DZD89hWOkQ1p
         LqIGenkr3CcbDu0pM9sOWClllFJrieFsd8zBl7vXU3RPfWqa4MXzQV+js7FarFkeGCID
         1u3w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383396; x=1797988196; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        b=BCNAkvX/2AEi9Bk2y64m/caqzmucFtdVQZvE4GrfchYD5p2PyCKFBL4Y3zbQm7ogjW
         U3AlIengx3ksy/z6pTgSDBryyqyJuDu7TCfQmsW2xt7gLZ0kpOTBfhQeDrQ4HnyUujMh
         l8PlDCHY5nPc21gJ2jebZArze4AifULZDG/To3zykmcFBwKL/KU+gcqB7ABxGpw7SqO5
         0FMdVk+DJiuAklEtR/95e4xdSgHB8cnu65shAOgmFh2UVAQZ+4tk3mMh0ExH/FXuAy9q
         N3/q7fSm/NgOzQmYdk6mzdnxkMwmoOWVAH+x8pS/3PJ3+nTk0a0NJMlkBfW//+iQqnGd
         fYpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383396; x=1797988196;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o4LeY7giWKb1B3hpJWmWF5sKQdpMQCkrdTV0bbMVBWE=;
        b=pvfU8PnPaIaUUFineQ+s4Eg03n8ED+9z3SONToUxKkDs86PcvTsYNwS6iO9BRTJ+gG
         Q8eevTaEINCL/jgQVhRTxQpVv+OLqvDLxNnsu1CcTKt7s7IqNMFVMooAovcNa9996T58
         b8kpBnpDrmdS8AcaQ7iZdbFmRX1jCrClTo8OR+a4HeV18QiSLpOEFJeon9Kk2BPgrWcn
         LMsC3OHKMkGgn41GBiH5IelYCTN6teONUbV1eSaI+aizE1zpaveZ8a/0RIDLBaIU34l5
         7M9R+hMetthCtlpzzsJgI7Rc4GY63mMlfAgY/NBZCyWKhG/GBv6W7M7J/+3OmKiILqcG
         msBg==
X-Forwarded-Encrypted: i=1; AL+hErGXVne0yX089Ve6QI/m1vhaIt07yi4wyE/+UOCdJZdWskyPO347X4AC76xHidRVYhtxyHBwgpqV+wgNIw7pBQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGmtkpfbwe+XVlNJsz0v2+RDDXb1AK2hDlr+2MWdgRyVFc9FTnA
	P/GQbkFhPwUSwLE5X73XLcRBpTM/CRGecHL9ptElVuyZhjTzXKjYrjIlJxDG9oKMV0sMDw9gKkD
	/m37A5nImpqBvQzok/T26qgrzyi0wfuy5kfHK
X-Gm-Gg: AZFdTZdryGGskWbtR2fmiecHWcJgGZn+IHpXx4uQcr+rpb1YVLYFzLel6vDKKXLo6ex
	j6BU1CPegN1VcvhfDSUjbBG2/9fzphucJozSGZERrm4PPYSQiu/zFd8x65qLT7YwGxO8qFIP6Ca
	XY97Rs89KpYFxYsZbsmUVPwYYewUSoI+qE9aeCx/IDfBaBJiDMdbVZRLstXo2g4timdU5xmP7C9
	srIHHYHTj/PfB+H7nYoZiVicdovqQaeJcCRDkKH/lutHTqx9JgTFEw/qGUJ7SQ3Bqr1FqvprgmF
	UHZRRrzupk6dUkiRqrkeSWPwnZCxad5PECo8DW1DfL3CD+ENc/0dJORGq3gmxl65jh5RgN3pyff
	bxrbQuI5NTvO2UxE4RViqIWx+FZdJaBaqO0wdtLjxJocyGltYWuxGy4SL8Pp+vsKLwfetJIOdYT
	zzj3Mn6I0jg44P
X-Received: by 2002:a05:6214:4508:b0:923:dc33:3ed8 with SMTP id
 6a1803df08f44-92435852f01mr18567716d6.14.1797383396197; Tue, 15 Dec 2026
 17:09:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207013537.329845-1-ansuelsmth@gmail.com> <willemb.16d57a3650fc6@google.com>
 <6b20fd23.5864288d.3ac8ac.4edf@mx.google.com> <willemb.35888e0882403@google.com>
In-Reply-To: <willemb.35888e0882403@google.com>
From: "Christian Marangi (Ansuel)" <ansuelsmth@gmail.com>
Date: Wed, 16 Dec 2026 02:09:44 +0100
X-Gm-Features: Aa3M54octp1X_ytXrmdu7E5P5OrhO4DMk3CBV-Nlv5qdis0AXn7dTlUnpOm95hE
Message-ID: <CA+_ehUyZHciabO9sSccPAw0Bo1PqBgKH5Wskbi-K2szPsbS0YA@mail.gmail.com>
Subject: Re: [PATCH net-next v7 0/7] net: phy: mediatek: calibration for AN7581/3
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Joris Vaisvila <joey@tinyisr.com>, 
	Ahmed Naseef <naseefkm@gmail.com>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_170958_033487_BB0C2CFF 
X-CRM114-Status: GOOD (  58.13  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,WEIRD_QUOTING autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno mer 16 dic 2026 alle ore 01:36 Willem de Bruijn
<willemb@google.com> ha scritto:
>
> Christian Marangi wrote:
> > On Mon, Dec 14, 2026 at 10:20:59PM -0500, Willem de Bruijn wrote:
> > > Christian Marangi wrote:
> > > > This small series adds calibration support for Airoha AN7581 and
> > > > AN7583 integrated PHYs.
> > > >
> > > > The calibration logic is quite big so I decided to split
> > > > the driver from the mediatek one to keep things organized.
> > > >
> > > > Minor change were needed and just additional symbol to use what
> > > > is common between mediatek and airoha PHYs.
> > > >
> > > > I followed the naming pattern of mtk by calling the new source
> > > > airoha-ge-soc and related config.
> > > >
> > > > The calibration use lots of static table and software calibration
> > > > at runtime instead of using efuse to calibrate.
> > > >
> > > > There is one pecularity where some register and calibration needs
> > > > to be done on port0 first and then with the related port.
> > > >
> > > > This is O.K. as port0 presence is mandatory for the functionality
> > > > of the integrated switch and it's assumed to be always present
> > > > on the MDIO bus.
> > > >
> > > > MAINTAINERS is updated to reflect the changed code.
> > > >
> > > > (this was tested from a long time and also verified by Airoha for
> > > > correct order of calibration)
> > > >
> > > > Changes v7:
> > > > - Readd missing patch for __mtk_tr_write
> > > > - Better handle EEE
> > > > - Better handle master-slave config
> > > > - Better handle locking on trasformer selection
> > > >
> > > > Changes v6:
> > > > - Fix deadlock with phy_package
> > > > - Lock the bus when using the MMD package OPs
> > > > - Better clear and handle cross PHY register
> > > > - Fix non negative offset in calib table
> > > > - Add imply for Airoha SoC DSA driver
> > > > - Fix wrong documentation description for function
> > > >
> > > > Changes v5:
> > > > - Add review tag
> > > > - Add additional helper for phy package
> > > > - Use __phy_package helper instead of phydev_p0
> > > > - Better use lock and unlock for phy package
> > > > - Configure base address for the phy package
> > > >
> > > > Changes v4:
> > > > - Fix typo in Kconfig
> > > > - Prevent out-of-bounds for zcal_ctrl
> > > > - Protect concurrent rext_sw_calib_done
> > > > - Validate port 0 presence for calibration
> > > > - Correctly set shared local variable
> > > > - Use phy_package_init_once for shared tables
> > > > - Better handle early exit restore
> > > > - Better handle phy_select_page
> > > >
> > > > Changes v3:
> > > > - Address comments from sashiko bot
> > > > - Apply review and suggested changes from Airoha
> > > > - Rebase on top of net-next
> > > >
> > > > Changes v2:
> > > > - Split header register patch from cal_cycle part
> > > > - Fix missing EXPORT_SYMBOL_GPL
> > > >
> > > > Christian Marangi (7):
> > > >   net: phy: mediatek: export __mtk_tr_write
> > > >   net: phy: mediatek: move MTK GE SoC registers define to dedicated
> > > >     header
> > > >   net: phy: add additional helper for PHY package
> > > >   net: phy: mediatek: split Airoha code to dedicated source
> > > >   net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
> > > >   net: phy: mediatek: add calibration logic for AN7581
> > > >   net: phy: mediatek: add calibration logic for AN7583
> > > >
> > > >  MAINTAINERS                              |    9 +
> > > >  drivers/net/dsa/Kconfig                  |    1 +
> > > >  drivers/net/phy/mediatek/Kconfig         |   23 +-
> > > >  drivers/net/phy/mediatek/Makefile        |    1 +
> > > >  drivers/net/phy/mediatek/airoha-ge-soc.c | 2056 ++++++++++++++++++++++
> > > >  drivers/net/phy/mediatek/mtk-ge-soc.c    |  523 +-----
> > > >  drivers/net/phy/mediatek/mtk-ge-soc.h    |  374 ++++
> > > >  drivers/net/phy/mediatek/mtk-phy-lib.c   |   77 +-
> > > >  drivers/net/phy/mediatek/mtk.h           |   16 +
> > > >  drivers/net/phy/phy_package.c            |   59 +
> > > >  drivers/net/phy/phylib.h                 |   78 +
> > > >  11 files changed, 2686 insertions(+), 531 deletions(-)
> > > >  create mode 100644 drivers/net/phy/mediatek/airoha-ge-soc.c
> > > >  create mode 100644 drivers/net/phy/mediatek/mtk-ge-soc.h
> > > >
> > > > --
> > > > 2.55.0
> > > >
> > >
> > > Please fix the 8 new kernel-doc warnings introduced by patch 3/7 in
> > > drivers/net/phy/phy_package.c (missing return value descriptions), which
> > > failed the kdoc and contest gate checks, and repost as v8.
> > >
> >
> > Ok but it's getting quite annoying to post revision... sashiko signal a
> > single medium problem... fix it and they magically become 14... and on
> > other series you post patch, they are ok... then after 5 days magically
> > "cross-review" and you have even more problems and you also have those
> > review embargoed (for not a specific reason since the embargo is to prevent
> > user from spamming net mailing list and wait for the 24h wait time, so you
> > have to wait even more days to check what the bot imagined as an issue...)
> >
> > This is personally not working out at all.
>
> Sashiko is a bit non-deterministic in this way.
>
> The cross review is the important one and cross review generally weeds
> out false positives.
>
> It's not perfect and sorry if you're hitting a particularly bad cycle.
> Haven't checked that. When that happens speak up. In the end a human
> reviews and can overrule Sashiko.
>

Yes it's a bit confusing since i normally checked with sahiko but netdev use
the different link https://netdev-ai.bots.linux.dev/sashiko/#/

One pattern that I see is that "the speak up" part most of the time
doesn't work.
And I totally understand that with the influx of patch, it's almost
impossible to
catch up and the bar is at least that the patch have the green icon on the
review bot.

You can also understand that, because of this, developer are taking the habit
of fixing stuff reported by bot to reach the green flag even if the issue won't
ever happen. And this loop increase patch, reviewers have to catch up and
things keeps growing...

Honestly speaking given the situation, the embargo thing is causing more
problems than what it was intended to fix.

If I got the idea of the 24h embargo initially, it was to prevent user
from spamming
patches if they weren't aware of the 24h wait on netdev.

This was correct at the start of sashiko (but even there it didn't
make much sense)
but now with the cross review, the embargo gets enforced even with patch that
were sent 3-4-5 days before. Just because it takes time for the
cross-review to run.

My take is that similar to other subsystem, I would just lift the embargo and
selectively ""instruct"" anyone that spam patches...

The bot already have some check with patch with fixes tag that doesn't correctly
describe the problem. Can't we use these automated message with user that
spam email.

Removing the embargo would at least reduce the development time in the 24h
time frame.

The developer will still fix the patch as soon as the embargo end and
most of the time
the patch will be sent with a new revision in a matter of hours.

Or at least remove any embargo for cross-review.

> > > Also, you have 22 outstanding patches on net-next, above the limit of 15.
> > >
> >
> > I'm greatly confused on this now. Considering the patch gets flagged as
> > changes requested when sashiko found the minimal error, I'm not sure where
> > the 22 outstanding patch are. To my count it's really 3 pending (actually 0
> > due to cross-review) on net and they are some fix to phylink.
> >
> > Also "above the limit of 15. Did something change and now the 15 patch
> > limit transitioned to "from each series" to "globally for each email?"
> >
> > Last time I checked the rule it was 15 patch max for series...
> > Would really appreciate if you can clarify this to me...
>
> 15 patch per series and 15 patches per tree.
>
> https://docs.kernel.org/process/maintainer-netdev.html#limit-patches-outstanding-on-mailing-list
>
> Against net-next you also have the 15 patch series
> "net: pcs: Introduce support for fwnode PCS"
>
> https://patchwork.kernel.org/project/netdevbpf/list/?submitter=172773
>

This was introduced this year and I wasn't aware... Sorry for any mess.
But my comment on this is that it sounds problematic to me for single
developer. In case where a major feature is added, and no review are
done due to the complexity of it, it would effectively stall any other minor
development of it. Seems very limiting, not talking about the fact that
it really limit community developer... A company can totally bypass this
rule by just pushing the patch from a different employee.

My personal take but last year changes to netdev development system
really seems like they are favoring company more and more and completely
destroying community submission. Eventually developer gives up and
only company gets stuff merged as they are paid and they have unlimited
money to leverage AI to autofix stuff. Very very sad situation...

