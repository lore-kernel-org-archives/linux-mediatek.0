Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4AE606A330
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 11:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pa4dfujZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uyqprvi6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ujm54Q5YSckW3dXFt0wmmMREOLyzplr+oFs/cel0r14=; b=Pa4dfujZZlSIz0
	6rKSNfBFUL/eCGkbn8lpnNjGJ4xP35bzAT2WVyr+cPwxvVBb1EHPlp++ciuJVgAEG99Wkr132wIM0
	of0yJPPdKWCBZCEObmxTUbGPXaAn7AsSk5OLTzpSJ4+qPyBhFzc8PlYna6Y+9BG5Q1MWwu7hNRWha
	anlIzIsu2sAK6qJNBp9MJijFyjpZsBYTm1hhp1tL8LOhbjoKu8ZNRldF6RQInC3o/CLtUmZctsf4Y
	DrdU/dCokcAwfnpnsm8MmwayUFwNPdmTlMKqF+RfIwaptrdPBhxckit4iHUF/mBJWqgcLEmHjgZCD
	EO9TSvHhOvO96+tcAJ/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWsZ-00000005NSF-3RKN;
	Mon, 07 Dec 2026 11:27:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWsY-00000005NRc-2vc8;
	Mon, 07 Dec 2026 11:27:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B877D61351;
	Mon,  7 Dec 2026 11:27:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7CC81F00936;
	Mon,  7 Dec 2026 11:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642853;
	bh=Ujm54Q5YSckW3dXFt0wmmMREOLyzplr+oFs/cel0r14=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Uyqprvi6dZNRRhII9rP7KtHGbVYrvISPxSUAqj37fNv7/c5K0ZbCs5OoSToHjy+Pp
	 yPgUzZbvh+lapPsGHM/r6k8rjtgk7sVqC4xbRU6GcSrSK8VYuq8r/Qwdd6WBXxgCr1
	 FQZzQhslJDFBS7mw+lW3zPNoIw4eA+8mPju8Kn1h4kMTdFR2bPMHAKSh3uEVlESep2
	 VxG1prepqrlTuthywYd40HGAzesNT/LNO+VSc5LTJPUeR/fWtVG99nhHV3PUgtMiNo
	 KAUeK7Hv/NbV1UUWc2pfwRNU2/8viW3v9nQgW1wJ0goRAJm0yTUQC6HtrG024YpLt9
	 2xt85oOTEQlRA==
From: Mark Brown <broonie@kernel.org>
To: Raju Rangoju <Raju.Rangoju@amd.com>, 
 Krishnamoorthi M <krishnamoorthi.m@amd.com>, CL Wang <cl634@andestech.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Yang Shen <shenyang39@huawei.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Cheng Ming Lin <linchengming884@gmail.com>, 
 Alvin Zhou <alvinzhou@mxic.com.tw>, 
 Cheng Ming Lin <chengminglin@mxic.com.tw>, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-riscv@lists.infradead.org
In-Reply-To: <20261126-macronix-upstreaming-spi-driver-fixes-v1-0-ca8e924cca1b@bootlin.com>
References: <20261126-macronix-upstreaming-spi-driver-fixes-v1-0-ca8e924cca1b@bootlin.com>
Subject: Re: [PATCH 00/12] spi: Misc fixes around the dummy buswidth
 handling
Message-Id: <179639584600.164407.7172610689104842871.b4-ty@b4>
Date: Fri, 04 Dec 2026 14:50:46 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 20:10:19 +0100, Miquel Raynal wrote:
> spi: Misc fixes around the dummy buswidth handling
> 
> While working on the dummy.nbytes -> dummy.ncycles conversion and
> especially the conversion of the spi controller drivers, I realized
> there were many misuses of the buswidth (plus some misc enhancements).
> 
> This series is sometimes limiting the dummy buswidth to be the same as
> the data buswidth, which means I am now flagging controllers (or at
> least drivers) which I believe do not support 1-1-2, 1-1-4 or 1-1-8
> transfers. This is required to avoid issues on the number of dummy
> cycles on controllers handling the dummy phase as an amount of data
> ("bytes"). For the controllers managing cycles we now have a much
> cleaner alternative, which will be implemented in a following series.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[01/12] spi: amd: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/c14fc746cd35
[02/12] spi: amlogic-spifc-a1: Fix a typo in a macro
        https://git.kernel.org/broonie/spi/c/ccccf4135a30
[03/12] spi: atcspi200: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/dc6920076ce4
[04/12] spi: ath79: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/b9ba494333da
[05/12] spi: atmel-quadspi: Drop redundant address buswidth check
        https://git.kernel.org/broonie/spi/c/fe053e61237e
[06/12] spi: atmel-quadspi: Reject SDR address with DDR data
        https://git.kernel.org/broonie/spi/c/532ea486477d
[07/12] spi: atmel-quadspi: Advertise DTR for the octal controller
        https://git.kernel.org/broonie/spi/c/cf56e1a3679e
[08/12] spi: hisi-sfc-v3xx: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/3569919c1d0c
[09/12] spi: mtk-nor: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/9f67233396a6
[10/12] spi: sg2044-nor: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/8e06e3bbf77a
[11/12] spi: ti-qspi: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/eb14685d53bb
[12/12] spi: zynq-qspi: Validate the dummy buswidth
        https://git.kernel.org/broonie/spi/c/f96e0680783c

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


