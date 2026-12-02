Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375BA606A689
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqrvWGQE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czyDBLFB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mCUKxq4oaUsgVe0IaxGw+OAGWsbjn6HVLOSYakzExl8=; b=eqrvWGQEihPyq/
	sms3mZO5/+wh08kfHV9HdSV1imyrJdZubpocpZ2xCPU4Ep/ca33VWklj7vOtHuck09HCpGlGyblsc
	oKBcOj0jGekeHzF3N9fi6nAy7XFRNwuqeVJcbkuSxb7Le9LHTByMSouspIIEmU2SMoCLnir653XOp
	7BPhvzJW0o3SqiXr1QAuiueQzJT6+TLMR/BWCO7nXV+t8ipXCokzLu7rGVR7PdBuJ762D5SxfkAcx
	CB082sf4oZW+NXJot+HATnhFAoRdRp26d8ScKD4veWDodO5CdkDNtVdTRRdz0l8ercsKY8Z7DxiyZ
	6PQ1071wkYRl6y1fgTNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkhs-0000000BdOm-42gq;
	Wed, 02 Dec 2026 13:49:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkhr-0000000BdNy-3cYV;
	Wed, 02 Dec 2026 13:49:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4FAB262725;
	Wed,  2 Dec 2026 13:49:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428481F00926;
	Wed,  2 Dec 2026 13:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219350;
	bh=mCUKxq4oaUsgVe0IaxGw+OAGWsbjn6HVLOSYakzExl8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=czyDBLFBTg0J4VlVHtPbKchzge3U/ZqaNXRfBckH304xMoHOdI/OzciaSj+SPmH/3
	 08LOfSTh7I1qfXMRfDC1Wfkwin73EqvgUUG9vNtaUWQ3btOGSHHN6ofkkp8+fqaI6+
	 XUpQJvDTfYZXe/KlnTpRicmTDK94529QAvX0+EMUW/x6A9smJwn5HHKacddTi92CjU
	 KwUcR0pqwBc3SPsVj3ZFbv5bbguAhVxGRjcvu6R3Zpqw68mVT7y3Cho2vDcWanOc/v
	 V7QoCJTtgECk4068tDCahevgDEnYGnzstPpSiq3iWFB+rtSwTYzcHpA8M6pDXsWqq5
	 QCliYFz8cul+A==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Igor Velkov <iav@iav.lv>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Chris Morgan <macromorgan@hotmail.com>, Lee Jones <lee@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-sound@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128-rk817-keep-parent-regmap-v1-1-de515c2899ed@iav.lv>
References: <20261128-rk817-keep-parent-regmap-v1-1-de515c2899ed@iav.lv>
Subject: Re: [PATCH] ASoC: rk817: Do not free the regmap of the parent PMIC
Message-Id: <179621667494.5852.3470588914050911885.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:04:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6XZw4TD+z5dr6X4mme7BuwT9l/8Q+raxlcyf+f/lZ58=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFFC/Jf1LcUybAIDdP+f9LKYZKr4bzzybcOPA3PYvDz
 uR6hcLjjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyEwYzhf9LXi+dsCv05K36o
 JrDtMl3uapxYwMZ3a+cR3zOi/24s82VkuHmxosrmaQpfmZTFvaxrM7li689MmKnXcVPivsGkxJd
 pzAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 03:06:46 +0200, Igor Velkov wrote:
> ASoC: rk817: Do not free the regmap of the parent PMIC

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rk817: Do not free the regmap of the parent PMIC
      https://git.kernel.org/broonie/sound/c/db0e79a82f02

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


