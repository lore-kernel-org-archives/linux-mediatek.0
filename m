Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C567E606A32E
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 08:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E9t5X35+;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqJhYH21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yXx/Z/ErIwfOfOiA7WzX6Bu6Hppk7ALX3KfhO4o6rnk=; b=E9t5X35+UWzxNkabQg5Re82ZRm
	Z2QWfzOmGYadopcHN8T+d2hXjdXRQB11kesfZE4bN/M72n1pD2BLlgWT3GztD4KatuX0HB0eeh0RY
	S8ilk+h0DJYxhlKsLyjM40em5bb1aq/LsCxN6gFZzqPC/l/N1cAOB3okDmaG4ejr60kv0WMmgsd10
	jSPetXN7UyscDyK9nBxOx1wooMEuuTxiSuLrIPz1rQSL3mni5GhzVFlwJ8EgM9wM/Ni3+LWoJbZpF
	JpPbk+aESdrLd1m0CA1J8HsCiLPDCfq7FAIXYY/41e7MNNnYKj4I7ygH+GE5BOeYXXEN8gw9PajJ5
	4jtyw+qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdke3-0000000Czbh-2E8i;
	Wed, 16 Dec 2026 08:45:55 +0000
Received: from mgamail.intel.com ([192.198.163.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdke0-0000000Czac-2mXu;
	Wed, 16 Dec 2026 08:45:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410753; x=1828946753;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=yXx/Z/ErIwfOfOiA7WzX6Bu6Hppk7ALX3KfhO4o6rnk=;
  b=YqJhYH21SC31TNu2BUWk9BxRQujcloJKZVsrwVneKiPQdvD846jd4L7D
   MDgbNP+DUFxKw7bCQwulC+SyYHVEPkoHbB6Ss7psMZwcFKbfPklkev7HR
   9UCyNm7s54QpDWlsoGc5qMlSjcfQiP6SlrsqYiUtAYggSl7evIPzCKkNB
   VyksAvOa6i0Om1qg3itqw4FHS/ARY1pHT9A2hYzGpSHsRuV5XaW5HX2d6
   TbAT3giFexLPzOm6r9YikByev/PL5UTNFTTrYXjxQpMCk5f7F5rawzjqe
   rZWf/7eeuiBM6qfzQb1ZS69sE8MjIRyh8nZpsbD9Xm4ksdTow4afUl4o4
   g==;
X-CSE-ConnectionGUID: kRFrb767QRiZZKPAjY0aKQ==
X-CSE-MsgGUID: NyhtVHIDSpaTYXzPiRElDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6351997"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6351997"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:45:52 -0800
X-CSE-ConnectionGUID: ZzPiPMYpTbekznmR6Zj9hA==
X-CSE-MsgGUID: v3whdB+wTfWsssEjMdJS1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17234634"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:45:46 -0800
Date: Wed, 16 Dec 2026 10:45:43 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
Message-ID: <ayJPtwzHK0gRStfQ@ashevche-desk.local>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004552_720333_763A1A75 
X-CRM114-Status: GOOD (  14.21  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> This series combines eight previously posted 8250 submissions and
> applies directly to tty-next.
> 
> Patches 1-5 prevent a reused port from calling the previous driver's
> divisor or RX trigger handlers and fix baud rate changes on busy
> DesignWare UARTs.
> 
> Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
> account for dropped input and fall back to PIO if DMA setup fails.
> 
> Patches 9-10 program the Renesas RZ/N1 UART with the length of the
> current DMA block, including when the transmit buffer wraps.
> 
> Patch 11 accounts for completed transfers and stops DMA callbacks
> from restarting a closing port. Patch 12 lets serial core shut down
> OMAP ports on removal so shutdown cannot race the first open.
> 
> Patches 13-15 keep software RS-485 direction changes in sync with
> the transmitter across timer expiry, DMA flushes and live changes
> to the port configuration.
> 
> Patch 16 blocks late TX starts during shutdown, honors the RS-485
> post-send delay and releases the transmit runtime PM reference.

It's already like 20 versions of this series and still counting...
You need to do something on your side to make sure one of them is
kinda stable. Before doing that there is no sense even look into
them.

FWIW, last 5+ version of the series I just dropped from my mailbox
without even looking into them (and yes, I was right to expect more
to come).

-- 
With Best Regards,
Andy Shevchenko



