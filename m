Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52726606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 02:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w/5qW3nJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCshM2E8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mqPFleq+WkgcykBfCvIn1CHsSzzl3xeMt9RsBFEWtes=; b=w/5qW3nJiK9fz6Z+3tTLPBFn+a
	LgSvapILJDGANKWr16tc07XF4hsGme2hh9J9r2AfuZ9qoGUdivkK6FVyAxRkTSn/WyDoH1orvi7Th
	1BWHGRXFeQejUgJh9ECzXNz9GpnkzZb4SDB80KW9Ger7Qae8RE8xAPuRs87ORzu5xRbwZvuMIkj45
	MCxBoe6OAZXpyhe968UG4AePW4gkiz5cFtHZqvi87KcXljWD3tOozFEVI3q6CZIWHiyImjpPNoBy+
	LCfgtPPBvbRMxEKkvSRCaImD2G1L4vdu8wUx9/ZVKLz+56hrtwdVZoCE7fAudfC0vQvWQ104SdN1W
	D/+lfZNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqsh-00000002vUH-0jwL;
	Mon, 30 Nov 2026 02:12:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqrx-00000002vAZ-0i2h;
	Mon, 30 Nov 2026 02:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E040841746;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0CF41F00926;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=mqPFleq+WkgcykBfCvIn1CHsSzzl3xeMt9RsBFEWtes=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dCshM2E8qlFLhu01X3LedsT6I3omrm4SG/ih16arSi2E6oDUJMjWnG3vw/f59bL3V
	 y4lwYWt42WpLWBKxQrXVPbBr8vAWAXCP5vZyGJieSOAXK/rf/TWURJX6SkTJH7pJ5l
	 vRKFidt8uMTm2vTzh7Qjjz0CIVF+ACup4ixW5FqFpivy1mVqjqM0lnm9ndJAzR3Onk
	 juPmzK+aWcE/gzmmbGUGWeHNKdxs3FQ2wrR/dS2e+pmXjdjra8MozorwFm5D0j7Rcs
	 SlhB+AaiFAr0lfcGBAQm64oXnoVbhQo/Hq0QpeUCUs7pdl7lkR+XK78lHbNl0igmEJ
	 UsNziLITNz1wg==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Ulf Hansson <ulfh@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH] pmdomain: mediatek: mfg: Handle MT8196 EB clock enable
 errors
Message-ID: <20261130-glorious-lemur-of-resistance-2eabd1@quoll>
References: <179598033854.2.10041105705350334400.pattern-ext-091.12@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598033854.2.10041105705350334400.pattern-ext-091.12@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> The MT8196 variant can fail to prepare the EB clock if its provider is
> removed after lookup and no managed device link serializes removal
> with probe. mtk_mfg_mt8196_init() ignores the error and reads the
> revision register without acquiring a clock reference. If the read
> returns, the unmatched release can trigger the clock framework's
> already-disabled and already-unprepared warnings when the respective
> counts are zero. Variant initialization then reports success.
> 
> Return the clock error before reading the revision register. The
> existing dev_err_probe() path reports and propagates the error. After
> a successful clock enable, release the temporary clock reference after the
> read.
> 
> Static review verified the error
> and success paths, and the driver object built with arm64 defconfig.
> git diff --check and checkpatch.pl passed. Runtime and hardware
> reproduction were not performed.
> 
> Fixes: f08e7a4e8d6a ("pmdomain: mediatek: Add support for MFlexGraphics")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof





