Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEDD606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 16:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l89Od3PB;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ta5JJojL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ATTfK7z4pC7fUbNbjPqtcVxNeFAQmPoFhGYLxF+PYfc=; b=l89Od3PBSizwGbMX9OHFODol3V
	1uzlKrvyDV70H+rxai00vmoo+uNJVNvUJCjlQsbMu8Qj6/Fakhao0idUwQf8oWTixitSp/c1o8ZNp
	+y8hRWAiUOE5vVj/xFzlL4Oso5ofpI/E85eckOTicr8lD2M6aEdnMd1GvVbzRoWI0YEJLicc0bnW5
	fn5OLYoykJmsREuOCkH0JINJXvC6VpXJwfIWwplKOGQJfhOfGVDItKDgtqHYeUTCyEubquNtRHkFL
	ggPg1J8HFZKY+QsZHDESEU3LbRcuD+zdT6d0SLkqIOR+SSWGWVzk2PItWWNT4H/MsVECti/hi9D2o
	CPoGhzyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEd4-0000000HQ8j-36XG;
	Thu, 17 Dec 2026 16:46:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEd3-0000000HQ8E-0BQF;
	Thu, 17 Dec 2026 16:46:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2CF4C60D2D;
	Thu, 17 Dec 2026 16:46:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D176B1F000DB;
	Thu, 17 Dec 2026 16:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797526011;
	bh=ATTfK7z4pC7fUbNbjPqtcVxNeFAQmPoFhGYLxF+PYfc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ta5JJojL0jwP38Buh4wHQsup8GCK6CPNBE+UjzwJjzNmZ4HaDRQzQoox6iQKvECNf
	 8mavby4wDvurylDGmrcMeZNu9A80FdfAIHLDFOJVOOQXmoC1tDzcTkEJymU1J45Yac
	 Q9ysZW/pkcQaMih5ToH16szpIosHcY634eQjPRyw=
Date: Thu, 17 Dec 2026 17:46:00 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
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
Message-ID: <2026121741-retake-shrewdly-8ae2@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> This series combines eight previously posted 8250 submissions and
> applies directly to tty-next.

Some did, some did not.  I've applied some of them, can you rebase and
resend the remaining ones?

thanks,

greg k-h

