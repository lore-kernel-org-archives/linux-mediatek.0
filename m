Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0808E606A32F
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 16:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o4Wv00xI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5FH1MMT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D/WtjsgDUb/pSpNPjKVfG5xP7ofmU0JHGEQet6wF26w=; b=o4Wv00xIcDKGRqu6fqJURa0ICi
	FjjfAwJDkvUZZ8NG2oXtn8XRH0xTVC/5sIx++FfZF+UTp5bS10WJhQkRk29V1wkaDtI1UoYYEQbAX
	voLVPLpDVX3EPsx49RNFQ7Z7tHgXKW+DgqpkXkSFTcSPkrTGnzBfqon58kZk4S1Zhe8ai9PD4FtaN
	HkzLyznNF6fDcgCmjfIRChuyJQJRZstcVkoYFPjPl6s8qyjc8DvKAdoc97/mPj10zDi42ezzc/bBP
	qGzP4VqoBGN1Yv5M413fEt+3PtInvvcknC2JdgFkS4kxx60QfRqsjwiVx7SZc/+Kp0IfG+/f4WCnF
	eCkqFAbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9W6-0000000FFyP-2NkD;
	Thu, 03 Dec 2026 16:18:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9W5-0000000FFxn-1m8t
	for linux-mediatek@lists.infradead.org;
	Thu, 03 Dec 2026 16:18:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7BEA662BE0;
	Thu,  3 Dec 2026 16:18:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DA831F00898;
	Thu,  3 Dec 2026 16:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314720;
	bh=D/WtjsgDUb/pSpNPjKVfG5xP7ofmU0JHGEQet6wF26w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c5FH1MMTDMyEaIqufetZmBpGJPt6wO2nYQWqrOa9/BsU+9XAjLdUs5QkFG+hoqIl2
	 DHGHM/r9r/Fz1Au0d1ejvZHcmZVosSRf0mdcVEWLqmHZ5oSSjUoo2qJjrb7XIzd+6S
	 zUWeh1fAORkX6/k+UV64/KbD6w+po2bRPFhu8+uM4D4Cj49K+Vkxxtwo+cZaGkIwDP
	 cz2jGCUApMh2wGpU+1p1wyDOTx4fVBEWcsybKN8dHdyuEsu3c/qdwnsWOdC1yBPQ5G
	 +pYQxwQVTcxfFHmlku76oDd58J3L8yS6NlM6ggjJKoSZ7Sja0hAWMqFpqtBSUQVagD
	 5vQ//Lecul/4A==
Date: Thu, 3 Dec 2026 16:18:33 +0000
From: Lee Jones <lee@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>
Cc: John Crispin <john@phrozen.org>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, linux-pwm@vger.kernel.org,
	mfd@lists.linux.dev, Rajeev.kumar@airoha.com, upstream@airoha.com,
	Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH 2/3] mfd: add Airoha GPIO system controller driver
Message-ID: <20261203161833.GL98551@kernel.org>
References: <20261201194434.3132187-1-john@phrozen.org>
 <20261201194434.3132187-3-john@phrozen.org>
 <axErH3IMK3iNrQt9@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axErH3IMK3iNrQt9@monoceros>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026, Uwe Kleine-König wrote:

> Hello,
> 
> On Tue, Dec 01, 2026 at 08:44:33PM +0100, John Crispin wrote:
> > +#include <linux/array_size.h>
> > +#include <linux/mfd/core.h>
> > +#include <linux/mod_devicetable.h>
> > +#include <linux/module.h>
> > +#include <linux/platform_device.h>
> 
> Please don't include <linux/mod_devicetable.h>. I work on removing that
> header and <linux/platform_device.h> already gives you of_devcie_id, so
> you can just drop it without the need for a replacement.

Note that, for one reason or another, the original patch is not in my inbox.

-- 
Lee Jones

