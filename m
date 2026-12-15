Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64920606A6A5
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 10:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R9G70mpI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXJ8lNId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qcIZRdz0TQS1lnjkdxl/1rwW3B2FBZIZvcf+RmIgwjY=; b=R9G70mpIlyyH97
	mIBxalqvEJQzk820FuWDke7HrlAvZo9mtUTmrgXPgwIe+iM+qDy96W5N7BIbeGVaj61oV/1VGdl6/
	g7TnQdPXn9TSd2NdbeoN7QMW2CVgxGWOKtvIT1BKIgKorWLdsVOw219VaexVg8Ev++0qhYC/NG/+z
	C7ccTOVHEqHdXMIlg7Mpl5cyoJcyONPWW78cVs23iZlOMj9sFklNqiRAbKyFptv8OETWJrg8WgqaA
	1/M02hlOEaj9A+0qVc4uPUbEZahn5rRPsVCw1KjrROdJhGSTltKJujwKeVJCC4wmGYQbuBumj7tHR
	IujOjcBSUFQ3r0j1LvbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmeg-0000000DTTb-00Kl;
	Wed, 16 Dec 2026 10:54:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmef-0000000DTTH-00IR;
	Wed, 16 Dec 2026 10:54:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 25B9B60E5C;
	Wed, 16 Dec 2026 10:54:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C52381F01562;
	Wed, 16 Dec 2026 10:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418479;
	bh=qcIZRdz0TQS1lnjkdxl/1rwW3B2FBZIZvcf+RmIgwjY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cXJ8lNIdg8ZEVv+5KIN8EPFi2zXPFp3sbnWThVp5pEGNBU5v2B19kc9sQGNQ2Yk0G
	 N4BnKxsbgkbsEqEOO8lK+gUD7hSoHtgjtOkyh58o8qJexS56XijJkf4rzFacp2h+Xa
	 7KbfOY39iI2QnQenSUfKVmuV1p2q5+BooNaMk9aNooNnpWv8/RZStuEme4cJEY1MfT
	 dOeRPCx7dHHLaYUUKrp4DVPxB6cPGMTg05vCJK0jPV9mAwQzDTc66f1nKC/veN7tn3
	 ZlaIbpE4AlDgp1kQI3hlYphEIn8uRxhGSDHVSjBFwkrETwMR+Q6w387EtIvpNeIvpc
	 PXsRHvM1GeJ2Q==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Weiyi Hsieh <weiyi.hsieh@mediatek.com>, David Cemin <dcemin@nvidia.com>
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
Subject: Re: [PATCH 00/15] ASoC: mediatek: add MT8901 audio support
Message-Id: <179735671902.5619.17136034217708297842.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:45:19 +0000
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 18:03:05 +0800, Trevor Wu wrote:
> ASoC: mediatek: add MT8901 audio support
> 
> This series adds audio support for the MediaTek MT8901 SoC. The audio
> front end (AFE) is described by ACPI and its memory interfaces are
> connected to SoundWire links, so the series adds the AFE platform
> driver, a SoundWire DAI, and a machine driver for boards whose codecs
> are attached through SoundWire without a DSP.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[01/15] ASoC: mediatek: common: add memif and IRQ parameters
        https://git.kernel.org/broonie/sound/c/e227ebf87160
[02/15] ASoC: mediatek: mt8188: drop channel number register write
        https://git.kernel.org/broonie/sound/c/aa6e997c1986
[03/15] ASoC: mediatek: mt8195: drop channel number register write
        https://git.kernel.org/broonie/sound/c/469f340fd66e
[04/15] ASoC: mediatek: mt8196: drop channel number register write
        https://git.kernel.org/broonie/sound/c/58d9c8520979
[05/15] ASoC: mediatek: mt8901: add register definitions
        https://git.kernel.org/broonie/sound/c/fb9a44996cd4
[06/15] ASoC: mediatek: mt8901: add channel merge support
        https://git.kernel.org/broonie/sound/c/eb7a4de7dda1
[07/15] ASoC: mediatek: mt8901: add memif and IRQ helpers
        https://git.kernel.org/broonie/sound/c/9df07cc3c75b
[08/15] ASoC: mediatek: mt8901: add front-end DAIs
        https://git.kernel.org/broonie/sound/c/d6c80bea1c05
[09/15] ASoC: mediatek: mt8901: add mixer controls, DAPM widgets and routes
        https://git.kernel.org/broonie/sound/c/ad954763bf54
[10/15] ASoC: mediatek: mt8901: add memif data, regmap and IRQ handling
        https://git.kernel.org/broonie/sound/c/3b92a5949359
[11/15] ASoC: mediatek: mt8901: add SoundWire DAI
        https://git.kernel.org/broonie/sound/c/615182d19bd7
[12/15] ASoC: mediatek: mt8901: add probe
        https://git.kernel.org/broonie/sound/c/7db4db145686
[13/15] ASoC: mediatek: mt8901: add SoundWire legacy machine driver
        https://git.kernel.org/broonie/sound/c/1113b44d452f
[14/15] ASoC: mediatek: mt8901: set the card SSID from the machine parameters
        https://git.kernel.org/broonie/sound/c/9547a1133460
[15/15] ASoC: mediatek: mt8901: add Kconfig and Makefile
        https://git.kernel.org/broonie/sound/c/14f6f99a6ece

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


