Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49276606A32F
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 11:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vTWO5rfS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCgX8wai
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/u+QthG/fWHOwPkbzF0YdICcd0ljgA+ZWUuPwW+1bHc=; b=vTWO5rfSTWNtqE
	Jkiqzzk5Rnm5If7TYwU+uIb64W93Lq6fiiWteRmyPd6/K95DMUHM7rQdmKei+nn7RGg7rkAtB9REQ
	TnBw7e6t9dDWc2Fh6GeWyfuIeOs4fmOxlvpj7wmMcFumLdsUPtMqQA3m8HmLH1v98gFvoGPVNtzkr
	TxL7Selb4ohqZ9q+H0fDqhjbVuKQt+8mlBSntCJLhAYdxFFakt2L1wVeiZYsXt1dRRrizNHDsbL+F
	fNyI0oPoYed2dJyxAFawPNtX6xONTSc3NuK7QNbLQX0nD+xBGWUg/+IM3HCH26bbTY9N3LUvaWdhz
	9pLhdiFq3h2HZ5hntE6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGCu-0000000Busu-414V;
	Wed, 09 Dec 2026 11:51:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGCs-0000000Bus3-3s9i;
	Wed, 09 Dec 2026 11:51:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 067E161231;
	Wed,  9 Dec 2026 11:51:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8625E1F0092B;
	Wed,  9 Dec 2026 11:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796817093;
	bh=/u+QthG/fWHOwPkbzF0YdICcd0ljgA+ZWUuPwW+1bHc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MCgX8waiQM2Jkglsy8/wNAToRqSBJIOhy4WSEajaoJePLoRIGAA7+Aj/ntVn+o21I
	 yTg5B8qVucmI9NyWgYEbs+v89NO1/oTSJij4otU29/dShExfbm4IFJAmIK//u22Hmq
	 zgaPdV2ovcW0LiZ7MTvRFZahTjtaNWmPC9SxiTVAv+3ulK2B3sr/eEjOaa+79K+4Ox
	 fOboBir4X+bAWqMe1M+QL2K0YDcmEGyWXdUjkuzN7+GUIRJjaUr2WYmOlrRinmwK43
	 bjE+ymMIfKHoOzJB1MQMcG+YhSKoS3UO4kKx35utEM5GZuXEence3qeMncCN44KYs1
	 X/z06wk0Fi6wQ==
From: Mark Brown <broonie@kernel.org>
To: Yuwei Chen <2522445001@qq.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Garlic Tseng <garlic.tseng@mediatek.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, stable@vger.kernel.org
In-Reply-To: <tencent_55867AD52D9B24FAAC80724D9756142A8506@qq.com>
References: <tencent_55867AD52D9B24FAAC80724D9756142A8506@qq.com>
Subject: Re: [PATCH] ASoC: mediatek: mt2701-cs42448: fix device node leak
 in probe
Message-Id: <179675261367.6344.5167220191796210821.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:56:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=broonie@kernel.org;
 h=from:subject:message-id; bh=y+9PQ/+b13Tw1RNQpoJSd8D5y9zwKNwJa75m1gwCCno=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlHQ7Wnj3S8zhLUn/5kXTtdwt4t6eWGIiebvln8aWLf
 Y2649ktHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIITdGhumvG9/7lkzVzWgx
 j9TqzWia9igxbvX5Igl9hvk3CmZdL2FkeJTv+kxB8PYLrntJuXImwTtrt7zy45jTMWHNmh0/2F8
 w8AMA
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 14:30:45 +0800, Yuwei Chen wrote:
> ASoC: mediatek: mt2701-cs42448: fix device node leak in probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: mediatek: mt2701-cs42448: fix device node leak in probe
      https://git.kernel.org/broonie/sound/c/2595e92913b0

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


