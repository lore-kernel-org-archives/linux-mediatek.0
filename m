Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B44606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 09:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0hZWaeOI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRRWP5Zb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gJ4+joQ8FLeVL2GpmfpCaUzlYKMFtJflMSWBSBdSRxw=; b=0hZWaeOIeMkZfeo6Fr5r8EK/Ki
	DpKfSCJUwaPCwJxfSx+2HEs2Fa2fbi2eMfR2SDcwF4QOsR4QVUVyxvnelxy6bEpIomjxoUjxllKk6
	OcIxo+vnw+XhDD3CboOy33UK4YamZIhJKY5tCLdksTVFglvpsYH9TgpKlIzbBf4CP0peQvxSOr/yv
	y81tBH7iVwvBSjFcpGLiadBxWcIPlOb/Zk9tYLc4hsDempnQsOuNBN9f6FG5cMnJAGy3GATNQn50D
	tYqhEmlCwHXxdAgFii9gtGnCX0pCYTRiHRW17e+Umiw1vK/o8Y3cfJkE22gmU9gX7dJYXavapuOvJ
	fPPp+K8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTzw-00000001kYW-2K3W;
	Fri, 18 Dec 2026 09:11:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTzu-00000001kY3-3CVc;
	Fri, 18 Dec 2026 09:11:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 75D63600EC;
	Fri, 18 Dec 2026 09:11:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A310A1F000DA;
	Fri, 18 Dec 2026 09:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585089;
	bh=gJ4+joQ8FLeVL2GpmfpCaUzlYKMFtJflMSWBSBdSRxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aRRWP5ZbR3rqXWDD73BrotIA3cK76ko0QPzBlPEf6uSSZf1BPsUNCKWM7L/WuerW6
	 HjxUgW3X/55uKpdwy29tmRKFKOmG/mtB8hBC8FuJzZwDVwJZC8n08YN+Nn3492a3xE
	 SYgdI99xoo2oCA1nzZOsLMX+r5STdaLKpzouQGZsLlid7f8RmsFriWZ6cwX+1wV2mu
	 dVZxXp78PNZXKGa4SjUUXhWzfL03mofqeQFd4jcfJMEtcJ4MZEtvxKH2hmw0hNL/Z4
	 L1zQPNbV1qmMkGT6pVW4sD5p73DsOWO2uUdGtkYLz65r/s/dQyS8Dbvrw/8ATcJS5m
	 aGFmHhpfhbfGQ==
Date: Fri, 18 Dec 2026 09:11:22 +0000
From: Lee Jones <lee@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Eddie Huang <eddie.huang@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	"Tianping.Fang" <tianping.fang@mediatek.com>,
	Sebastian Reichel <sre@kernel.org>, Ran Bi <ran.bi@mediatek.com>,
	Yingjoe Chen <yingjoe.chen@mediatek.com>,
	Nicolas Boichat <drinkcat@chromium.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 02/10] rtc: mt6397: handle non-DT platform device
 matching in probe
Message-ID: <20261218091122.GA13269@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
 <20261217202727.3810229-3-lee@kernel.org>
 <qzanBnYO-_c8T26KGeBpw8F4o0hrtDnfbtbcP8oIMIMzJ8Gwp5Gl_4uCrCalUV8ERczP2ergCUVEqOyJx2q6X6B2eXSvCOgz9lazsJxuKh4=@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <qzanBnYO-_c8T26KGeBpw8F4o0hrtDnfbtbcP8oIMIMzJ8Gwp5Gl_4uCrCalUV8ERczP2ergCUVEqOyJx2q6X6B2eXSvCOgz9lazsJxuKh4=@protonmail.com>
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Roman Vivchar wrote:

> Hi,
> 
> On Thursday, December 17th, 2026 at 10:28 PM, Lee Jones <lee@kernel.org> wrote:
> 
> > The parent MediaTek PMIC MFD driver instantiates RTC platform
> > subdevices even when the optional RTC child Device Tree node is omitted,
> > and devices can also be bound via sysfs driver_override.  In those
> > cases, of_device_get_match_data() returns NULL, yet mtk_rtc_probe()
> > succeeds with rtc->data left NULL and mtk_rtc_write_trigger()
> > subsequently crashes when dereferencing rtc->data->wrtgr.
> > 
> > Provide a platform_device_id table covering the MediaTek PMIC RTC cells
> > and fall back to platform_get_device_id() when no OF match data is
> > present, returning -ENODEV if neither match path provides driver data.
> > 
> > Fixes: 29ee40091e27 ("rtc: mt6397: Add support for the MediaTek MT6358 RTC")
> > Closes: https://sashiko.dev/#/bug/linux-35993d35-d776-4f86-9bd2-42c6ee078f88
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> I'm not really sure if this bug can be observed during normal usage,
> since all mt6323, 6357, 6358, 6359 and 6397 have RTC nodes in their DTs,
> but I have reproduced the issue by removing DT node and triggering RTC
> alarm. The driver doesn't dereference NULL pointer anymore and alarm
> works as expected.
> 
> Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6358

Thanks for taking the time to test it.

-- 
Lee Jones

