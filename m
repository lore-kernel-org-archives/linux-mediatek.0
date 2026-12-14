Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC17606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 17:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WKsAzeKn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgEOcVUE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9EX9Ycq+ho3y0C4xR/VUsuAgTerHkZedNpwVXpAvQtM=; b=WKsAzeKnXwnROi
	ZM8+sD/YHvr0f3Ed0n0w7ObHnQIXLg73z09cizZZqj49Zc1y9aHydn+Z6A/Oul07wlEtArK4qnaNq
	yv76/l3C9sZZiaAeRJWkDM5ci9G5LAdWu6A/L/wljUd9GQc5KrEwc8aocADnJsxYmL1TNxyn+y7bR
	XkY42SgaEeOmGREtPUH73+8+/KTw4haemkj0c5QoL8iBg8ZdUr0A34lBGAJDzhms4DdBqYlRVWsfB
	gfNJrdru93n1prJETIGMC/eUT2NZrnguTZet9wDvnyw4NiGtT9L23mUq57+kev5UL0NAFCqrq+dxS
	qufmtMCmXxKIja20kFkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWHf-0000000BGWX-1vyu;
	Tue, 15 Dec 2026 17:25:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWHT-0000000BGUA-17kQ;
	Tue, 15 Dec 2026 17:25:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65CDE612A8;
	Tue, 15 Dec 2026 17:25:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322E31F01564;
	Tue, 15 Dec 2026 17:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355538;
	bh=9EX9Ycq+ho3y0C4xR/VUsuAgTerHkZedNpwVXpAvQtM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QgEOcVUEJ5QKDTT4b3p4iDXSbxXi6cVIB1l0x6SKZ/xeIqS4Drl9nyQuZLy39lf5M
	 H44xFygU8R+OHtBvPbHWWKGHyOpDGgxEQ6vcxrhNSwfsvbJZYJVJ4JSe1qor0H5sx/
	 pqWkCUrr/jqny+BOfTNv5cQMb2Dr1qaLAwETnMPl5cs6aTObmjdJ3O1R7pYBmPBUOQ
	 LIdwCe38XTHILl1MVLCDXbcCFxOVAsaUs6+VQ+GFxX1ZL/PRE8Cki59yT90uTyn/vu
	 Pn0LNDEZ9uy7C/63tHiCKF5if0WD1oCXcAmkIUqNSaSW0jYNPCaeaME2mnuANdC62/
	 luvaCYFWdI8bw==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 matthias.bgg@gmail.com, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261214133710.2161662-1-angelogioacchino.delregno@collabora.com>
References: <20261214133710.2161662-1-angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v14 0/2] Add support for MediaTek MT6373 SPMI PMIC
 regulators
Message-Id: <179727917087.34690.15857191310381609374.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:12:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1873; i=broonie@kernel.org;
 h=from:subject:message-id; bh=j2SI/OHMGamlpPM7wfeTvVNXHKzV1rVx7Ep0yRrEp4w=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVK/jOFmZv/uOt9UO5vsRqh6uApNNHZ6YVjrE17xq65
 7f6b1zdUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgImsLmNkmDYhe6Hf7KVTEyUi
 N/xUPnf19QGDsLaJUYGvFa6o2jbMDmBkWOXxbWb7/jMv01KSBC7nm5ZcbFQ78Lfrfu5C+Y8cTjv
 z+AE=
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

On Mon, 14 Dec 2026 14:37:08 +0100, AngeloGioacchino Del Regno wrote:
> Add support for MediaTek MT6373 SPMI PMIC regulators
> 
> Changes in v14:
>  - Removed unused variable leftover
>  - Fixed VMCH EINT polarity disguised as pulldown (after rechecking,
>    that was not controlling regulator pulldown, but only polarity of
>    the eint)
>  - Added missing MODULE_DEVICE_TABLE (oops..)
>  - Removed ULP mode support from both driver and binding (not enough
>    info to actually implement that, and it actually was a development
>    leftover)
>  - Added missing IRQ_DOMAIN selection in Kconfig for REGULATOR_MT6373
>  - Fixed set_ocp rejection error value, now using -EOPNOTSUPP
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/2] regulator: dt-bindings: Document MediaTek MT6373 PMIC Regulators
      https://git.kernel.org/broonie/regulator/c/98c27bee6c66
[2/2] regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators
      https://git.kernel.org/broonie/regulator/c/688326acd545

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


