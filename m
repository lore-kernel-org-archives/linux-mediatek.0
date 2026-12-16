Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB7F606A331
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 16:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cailF8xt;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WDHZaxlz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+oNaePpEi9khDSCh5JbbsCBPfHWE4zIPuJGU2dzwijg=; b=cailF8xts1wqyCB3RMvFYzV1b3
	YLgXpMT0Mi6Tl1zDwvWv6PyGC715bN2QYuWdXZXvOtsiOgIL6/zKjH2gtcvFX77I+PIl3fGAFNUyS
	HzalaFLHMn52SR/G/h6nYqDVp9/BEfi1J8NZLsc+PVvmbEZwQs5t0d2aVAbge8+tYpMng+qBobQRS
	AlJJ48Z0g5emE7I1fG444l3p9KNBdxS0PuatzmjjSBxa7Y0w0INwvVhikj56hmdrzzL4ey59jS6lp
	NThGFGQ+ie5qPFwmEu1h5mGpHJhsb8iFY+fsFo9AeKTpI3O2FKXy9yJX3JG0k32yezACmWb+f9g8a
	bI1Ps7RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrgd-0000000ELLI-3aqa;
	Wed, 16 Dec 2026 16:17:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrgc-0000000ELKz-3M8U;
	Wed, 16 Dec 2026 16:17:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF509600DC;
	Wed, 16 Dec 2026 16:17:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D09EE1F00936;
	Wed, 16 Dec 2026 16:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437821;
	bh=+oNaePpEi9khDSCh5JbbsCBPfHWE4zIPuJGU2dzwijg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WDHZaxlzZxA+7UhgcJGeQ/f2KDkYZXSo4eM36Nu1WgI41vlpfmbQve4fKyhXChOo1
	 oaodQh00NEXav4jqQ1Dr1CCTK2nIO+DXw9uQ8kHppotmaU0MLFpR6Zv/d2Nai4KoZ3
	 v4+e6dvfR4M0wLtw+/rKayLZSzDw8uWz2oWgoPoI=
Date: Wed, 16 Dec 2026 17:09:15 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>,
	Raul E Rangel <rrangel@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ferry Toth <ftoth@exalondelft.nl>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Tony Lindgren <tony@atomide.com>,
	"Matwey V. Kornilov" <matwey@sai.msu.ru>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Keeping <jkeeping@inmusicbrands.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and
 DMA handling
Message-ID: <2026121630-duct-subduing-f71a@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local>
 <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > Yeah, frankly I'm just ignoring these as it seems like nothing is being
> > tested locally and they are using us for a CI service for some reason.
> 
> I have been testing with local sashiko runs as well, but it doesn't
> seem to always match up well with the public version running on the
> list, that could be due to different model configurations though.

Perhaps, also due to not good enough testing?

> > Perhaps a LLM gone rogue?
> 
> You asked me to combine many of the patches into a single series which
> seems to have made the sashiko bot more prone to picking up additional
> pre-existing issues in surrounding code. I had kept patches split up before
> to narrow the scope of the issues sashiko picks up.

Putting things in a series shouldn't have messed with sashiko, as the
underlying issue is still there.

The point is you are "churning" out patches faster than we can review
them, which implies that you are not actually testing them and they are
being created by a llm, not a person :(

Take some time off, relax, there's no rush here.

thanks,

greg k-h

