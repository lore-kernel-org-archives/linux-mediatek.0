Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A683606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 09:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0CX15L90;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d9WteniC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jJTfj6Cmsg6xJXyY0R6SOtbWPSI/1upslN659KAqhD8=; b=0CX15L90lV+vpXo0diapglw87R
	87KtApOMyP7N6FrwnpVDV0Fx1uyjU54VWJWB3x3880q5Qmvn/hmHLpbSsN1u8Osk2Bj0cP+Sku5h4
	KUCf7+PUg/mcWpkldSIlnSbFRd4mGHZ0jc9qbnRHNN/U8QVOWe9xTkWsbnAbZzOByBgZgFdt7Of1E
	1RReeW4MQHVBIXeD2q7SI6a1BlZN02sQ898ErgFHshun9VG43/C5Gv3zTWkBELNiEW683hAxHyRd8
	7JBeESZcCAIBpB+L/dEGZ876g7YnSfChA8rB31JFbZFBzm4CNAvkkmGJcTP5zvKf1iOlKRI46gmOC
	oa9NYZPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7ak-0000000GBBO-460m;
	Thu, 17 Dec 2026 09:16:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7ag-0000000GBAz-1xOB;
	Thu, 17 Dec 2026 09:15:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55C724225F;
	Thu, 17 Dec 2026 09:15:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38421F00936;
	Thu, 17 Dec 2026 09:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797498957;
	bh=jJTfj6Cmsg6xJXyY0R6SOtbWPSI/1upslN659KAqhD8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d9WteniCPqVRCoCO93/MF8ngnODsD8NXv++PA3b6X7Ct2rgosGAkEqFj9CX1HAnqk
	 otFk//Mg/UE5kBWuBeEA+ZDy1/JCu9c73BJyDQOEE2lTmq44afMaOlfOjroqf56J7a
	 ph1uc9DuUZQvtVEpI3U//eyXBYvWsgSPO2Qfv/mI=
Date: Thu, 17 Dec 2026 10:15:10 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and
 DMA handling
Message-ID: <2026121756-handgun-mardi-c91d@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local>
 <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh>
 <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>
 <2026121720-blitz-tipoff-3424@gregkh>
 <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, Tony Lindgren <tony@atomide.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Jisheng Zhang <jszhang@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, Jiri Slaby <jirislaby@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Leo Yu-Chi Liang <leo.liang@sifive.com>, Raul E Rangel <rrangel@chromium.org>, linux-serial@vger.kernel.org, Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, linux-mediatek@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, Ferry Toth <ftoth@exalondelft.nl>, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, John Keeping <jkeeping@inmusicbrands.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, "Matwey V. Kornilov" <matwey@sai.msu.ru>, Vinod Koul <vkoul@kernel.org>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:06:48AM -0700, James Hilliard wrote:
> On Thu, Dec 17, 2026 at 1:50 AM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> > > I'm just really confused why isolating independent fixes isn't the easiest
> > > to review for maintainers. It kind of sounds to me like there's a patch
> > > management tooling limitation for some maintainers that I'm maybe not
> > > aware of that makes handling isolated patches more difficult?
> >
> > The "limitation" is you throwing tens of patches at reviewers without
> > giving anyone a chance to actually review them.  And not helping out in
> > reducing the load of the other patches being sent us.  Again, slow down,
> > there is no rush here, we are all overworked and this constant churn
> > just makes it worse.
> 
> I'm just confused why you want some of the independent patches put
> in a series since doing that creates a lot more churn which I was trying
> to minimize.

When staring at a raft of patches to review, like I showed you, with no
obvious "which is in what order", it's hard to handle.

Try it yourself, take a dump of the list right now, and attempt to go
through and do reviews please.  I think you will start to feel my
pain...

greg "drowning in patches" k-h

