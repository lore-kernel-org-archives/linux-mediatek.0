Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383DC606A324
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 10:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iiSenS+y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/A/Qxpz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YSnR6uCFAB9VvqkBH/EGhfzewN53yYHndv88o9pClys=; b=iiSenS+y8OGjgT
	mOQXeKuTUa0MSCfwCEJQkRVa5w6/kXP4jIvVpekOi6xv3aU+1Fb98jnx/yRYb1nKAOhio9SHXokCb
	7nWE0Ph3ShE3n6SQioIqJ8RkuBw4cgbIZ1Y4hYJZwZRVcvo8gJ2mqoPVQBLF2WGYxDjZkk8QAgKfQ
	Q75mQ19DUmhmZ/qctCq56ZCHPVdTMSbO0t4oJ/g47E1TYwiwr58afbSNbLoLOw2Mc81S/qq1sJMs5
	WJnKMD4VCOkXMX1TS6LqvIPudhamERwwlIWexdN3tWrnVeuTl3DuLzwG+cNyZ8M4trTpLXvEDjQ8y
	VL8bIVb0ov5xffzyhO0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmLJ-0000000DPCm-2Ea9;
	Wed, 16 Dec 2026 10:34:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmL9-0000000DPAZ-1veT;
	Wed, 16 Dec 2026 10:34:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 800B562744;
	Wed, 16 Dec 2026 10:34:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1321F00936;
	Wed, 16 Dec 2026 10:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417270;
	bh=YSnR6uCFAB9VvqkBH/EGhfzewN53yYHndv88o9pClys=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b/A/QxpztcUc1pC+9v9jFsrMJXOJtiS+gWRxHcX6fuO6uW4Nchw1jAMJz83qMzODb
	 qoeUmRLLK7AqV2MahzGNGKZCdaTHqzkHe3nM9Sm1CIYWqZ9lASNbX8S53u9NIUa5UK
	 CMkb5gpe6mI+njkHRwTd3MrtzkLCprBgeAUaJRFtG+PdCqW6F/CKuH61QzfSac/xc0
	 YRxDdOo78fwiIHul+DcBWOBrHsA8ZU4VGjVsXsf0dlDXcaL4qvyc6sILr71Z+r8Bwa
	 JP8UoDHt6EVSxnPAV9fY75yuFYkl2UtxE6Ujg2vYqdcMqWLajEjanu5LwMHUVm9VUR
	 8doQMN0jCx4Kw==
From: Mark Brown <broonie@kernel.org>
To: Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
In-Reply-To: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
Subject: Re: [PATCH 0/4] ASoC: Do not leak allocations across card rebind
Message-Id: <179734528388.5619.17744450962983987120.b4-ty@b4>
Date: Tue, 15 Dec 2026 14:34:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1804; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EeeGF8gIltfPAu+LM+gg0UOSALEO8UWZ8NFCBt7SxIw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMg1ZkrzZ0vV5HH49f30pTPbVy7L4pPNBxz0vcJ9Iv
 +TY0WfbUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgImsKmFk6Lu3JeFf7exu5uQ3
 7HMXp10Rqapl0c5fHc+k2LzzdO5jOYb/CdkpjbFdB3Y90//Iw8Tzb9XigztnGXWvfb9nYdjFwnV
 LeAA=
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

On Tue, 01 Dec 2026 23:11:56 +0400, Arina Kharlamova wrote:
> ASoC: Do not leak allocations across card rebind
> 
> These drivers allocate memory or get a supply with devm in a
> callback that runs on every card bind, so each bind adds to what
> stays allocated until the device itself is unbound. Move the
> allocation to the device probe, or release it in the matching remove.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/4] ASoC: adau7002: Allocate private data in platform probe
      https://git.kernel.org/broonie/sound/c/1b3b667b0aa3
[2/4] ASoC: codecs: mt6358: Fix Avdd supply leak across card bind/unbind
      https://git.kernel.org/broonie/sound/c/82dd26795dfe
[3/4] ASoC: codecs: twl6040: Allocate private data in the platform probe
      https://git.kernel.org/broonie/sound/c/99dcc6779d2b
[4/4] ASoC: ux500: Do not allocate the DMA data on every DAI probe
      https://git.kernel.org/broonie/sound/c/6198cae2959f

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


