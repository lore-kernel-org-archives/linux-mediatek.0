Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DCB606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gh9dWLOx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXjFxBtU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C8I1gF38RMFTY8EiV2KDYjHTmSR8miKi4vxjVYSL/gA=; b=Gh9dWLOxh/zmK5
	VJr24l963REWTkQcyXI1m4PLh5iU9fJ+3FLCSTwHR0ekOqUrcoA8AKA0d2LT1zteZMwoRQk6Gdb7N
	1ZspEspDPLp0KVYQU6eseYY/hUWwZb2kuv2JGZ1ArZu3md5AauG05bXjTGdC5yc26tbuS5cQBihme
	Gtbrjx6u4Rv41sBUZnie1BFoA+MR5N3CBNGFve1VzkZ1apoNFLSLS8eU70eOPJhzYiNQfWTf2GXCW
	nzOWpqixkDOI1DcGG0gu2WwoL47t1S2cpWXsswqpENMk57qxhvqC0SRaO/EGecIfE5swnuXeMw0zK
	3rhFiOjwmAvouCS2zYPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRhP-0000000DU5j-2nvz;
	Thu, 10 Dec 2026 00:07:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRhN-0000000DU5N-3q7h;
	Thu, 10 Dec 2026 00:07:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F41343512;
	Thu, 10 Dec 2026 00:07:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C1A1F0092B;
	Thu, 10 Dec 2026 00:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861269;
	bh=C8I1gF38RMFTY8EiV2KDYjHTmSR8miKi4vxjVYSL/gA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OXjFxBtUvaRX3i9iMOAavZgYAslD1xORkPCeiF5xqC8UIKMqcCv2vcgcYyLNLTVxX
	 vi2LFro7DExIWPaOoEluY65T/ILPrIRXd7NGnrTV67gfUtAaWI1vmL0Q/CTuMfSMT5
	 rBEIbE51FwnxdldmSLecN6K6CG2eS5yWyMBqiO4QskM7wQf0hmzIrL90ppbQgw9k89
	 96olxBVSCU9SinWtY4sGJJdh04hk9C9TmWTb1DRT2zWOvdzMkKoZjUiYq7uMURhXZ5
	 oAhW70xwA4JnbZQ3cpgSjj/dEbyF3ZPfTIq5iTtzB5Q7LqZJyTG+3LIlutVm5bEpgI
	 UZmDSr7w4eIrQ==
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Leilk Liu <leilk.liu@mediatek.com>, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128151643.16934-1-sinha.aryan03@gmail.com>
References: <20261128151643.16934-1-sinha.aryan03@gmail.com>
Subject: Re: [PATCH v2] spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189
Message-Id: <179685756049.65207.12777824727867572737.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:06:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1111; i=broonie@kernel.org;
 h=from:subject:message-id; bh=pYKcpYEae4H1UVJJHC3B/2UhNg/OnNweBykmiQVjPWY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl3wY+VRQwelNcHjJxtszOTr5tHKbsj65Os/RnvOZ8P
 oTn4qzVHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIOm5Ghv+SC7nmLz1+Lm1n
 8ZeaudNtVDY8XX1+C99vpgnHWf/8/ljI8D/Va+qKyPtHLYzlvZ4ph7H7V4j8V33iI/7t3487mYF
 7J/EAAA==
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 20:46:41 +0530, Aryan Sinha wrote:
> spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189
      https://git.kernel.org/broonie/spi/c/ba3188296138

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


