Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02A5606A322
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 10:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Atr8i+0B;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IegBp0q+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iN3S5Jbzv5AZt3R7Zf6aABIq6SpHGpCp9qK7T3uiZyw=; b=Atr8i+0BbHvvxY
	7g7T5Kuccqr3hsjGsiS/m5x+iYGjPo9PiqFzpKVJaoEgf0SUzHgPYT8Y/0flVc76aPvRDpgZr6Xc7
	cd5UWmCur/DUpJutg++TVRKQsZfP4hBXjb37OrJShUMCjosBvmjy5G7bCRv/ZW5OfAV990ABxxxzo
	R3JgJj4eWGmXcBv1LNdov5gV1QfNhzmSB543dQZpTRZnOXJ1FORIme5CCISKPVEifJjrcJZTRsRb5
	SV/8WnkBklufKSr3IfqeaqTCa5uU2zQJmgKq6aW8T2O+4jpHDFuSof8NR2o4W8wrvIP2oXTTaSj4+
	Gfb10Rv/neZOfPajYFnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQG7-0000000AH2t-2yfH;
	Tue, 15 Dec 2026 10:59:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQG5-0000000AH2Y-3rTr;
	Tue, 15 Dec 2026 10:59:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D5D040820;
	Tue, 15 Dec 2026 10:59:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A411F00936;
	Tue, 15 Dec 2026 10:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332389;
	bh=iN3S5Jbzv5AZt3R7Zf6aABIq6SpHGpCp9qK7T3uiZyw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IegBp0q+upXqvr90BQkVCv88TKMi/W4LL7JQ1+HEFdG+AVy9iJNCLrF8kt5Fibn0h
	 ldt0S2LIQNcCP8lCgOHJOUhpSOm/U97IF/ecCCDtf3Cmx37PitxVltCygJj6p7iInJ
	 HcNh7ytCOOv7XPY5RxpFH5/Nnv4SJ+ACy55mYBm3OpuXBdHCuj1DSzqxIXRdkz9t2/
	 LoRCOLZsVejyWoXLDr0ugR43Qz37pSWe2sZc6AE/wWUt7wGWO4NMkZsyiBz1syMYNe
	 3XzgqpuFk80Xq5u7gQV+jtguW4syBcDWjNQsgkWZ/9ixiA2O+z1MMNJvqKURlh+9iT
	 kskr8uEsArw2g==
From: Mark Brown <broonie@kernel.org>
To: ansuelsmth@gmail.com, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, liruijian <li.richking@gmail.com>
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 phucduc.bui@gmail.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261209083801.73985-1-li.richking@gmail.com>
References: <20261209083801.73985-1-li.richking@gmail.com>
Subject: Re: [PATCH] ASoC: airoha: fix DAI node reference leak on
 an7581-wm8960 probe
Message-Id: <179727047926.34690.1870191551455328978.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:47:59 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Pj/uX27WUPFnThShp0Px+TYhzk2dXSkvMRHtd2MRiA0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVZRfItLZ3Vq+zm/th4QtLzUvuhnWF13nq0sLmnFYrZ
 NTXXf6po5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABM5fIzhn7LodZ0oH3OB4ycU
 mk8U1J5l5ueRv/uqtuj5WdXONzv8zzEyvJp021+ok/nN6R+9ZdsdPh2JVL7VIb6+baE3m0bTWjs
 WdgA=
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 16:38:01 +0800, liruijian wrote:
> ASoC: airoha: fix DAI node reference leak on an7581-wm8960 probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: airoha: fix DAI node reference leak on an7581-wm8960 probe
      https://git.kernel.org/broonie/sound/c/f54fe38fbfe9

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


