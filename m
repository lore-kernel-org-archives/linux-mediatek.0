Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88047606A681
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 08:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xTkUNzw7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a3bUWQLs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To
	:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=onkAxMuF84WQ/ptOSlBVjuybJyVs8FnUVpVgh1j+7r8=; b=xTkUNzw7ZdN/ENm1L/8QPCxxnR
	4sknAwqGkNVzyvR4X9+N9/maSPrvTQ6rGVKQqxsqAZieKifqQ/vM9DB4BXyQsS7gRQRWg6BO/v0sB
	mX2JqL2tSUzPaVwBOWPvPmfHZ1V0O5rSdrI/bBPJrBkW/xwqnK5LBFzMBft42r3HRQ0XKqx7bS4kb
	wDa+BMb884YwPcT0EGiKFJ8BVQGwN6ha9NzuA4alQv/m6oOlBBwIxmO95WXdx/bcMC8ShT8hHyrE3
	zP6pKIXhA3l4poDh6yPv+4WlZMDzxZlZ2Pz+ecwLbGKCHWfRw4tgSdEcX7Bb+wEmkBLOCSYh/XPBS
	YpzK0DJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7C9-0000000G80I-3lo0;
	Thu, 17 Dec 2026 08:50:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7C7-0000000G7zi-3IHf;
	Thu, 17 Dec 2026 08:50:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C18B4621A5;
	Thu, 17 Dec 2026 08:50:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93541F00936;
	Thu, 17 Dec 2026 08:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797497434;
	bh=onkAxMuF84WQ/ptOSlBVjuybJyVs8FnUVpVgh1j+7r8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a3bUWQLshhX3HPUQZUMTxA9Q7D/cmoPS9dhlcBn1fIFXBZpfiSQAzrH4D+GjqH9Ze
	 yjD0yiofh55kcZKO75Gn+d2RhA2zU/UeeMnBLgzAXpKYuPPimfEQ4DlPkmJc56oYWB
	 D7ZImsH/utQ3vJ7d0N9lR9QTbhpJtJmjb172fSaQ=
Date: Thu, 17 Dec 2026 09:50:28 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and
 DMA handling
Message-ID: <2026121720-blitz-tipoff-3424@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local>
 <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh>
 <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> I'm just really confused why isolating independent fixes isn't the easiest
> to review for maintainers. It kind of sounds to me like there's a patch
> management tooling limitation for some maintainers that I'm maybe not
> aware of that makes handling isolated patches more difficult?

The "limitation" is you throwing tens of patches at reviewers without
giving anyone a chance to actually review them.  And not helping out in
reducing the load of the other patches being sent us.  Again, slow down,
there is no rush here, we are all overworked and this constant churn
just makes it worse.

greg k-h

