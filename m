Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83BA606A332
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 16:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XDW7ln1k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbAVoYTt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zkrgRtjWeuuqNjqUnvueUzTK85AQSyYmqAfSjwPcuZ4=; b=XDW7ln1kC2ZWQJb56ou5nM3Ha+
	WOUxenXAa4FEUAkdaPEon3JqXrTZroaVefhoV6PyygW/FvqYv0tFa5ytHPl5i3sX8JQR+XE0fEFul
	RWtfxhBmcA02SQipVw6UkhpRy82FG9edYzSTA9ZWI6AvwSpx8kDw8+DRiG7+5KJD2ykA06e89PDMU
	+V8+gMwMQw/WJIOVBJxraROInTS6iwlR14IPyC6eHS/xq42KvuJCcX69PxcAAqqvHXaGf4JjtA+7l
	Y2q6eqxYZ3KqEOcpymnXFuymUBLP15hH9A017gnbZFCH1gWO2PpaqK7jjqcleKjBb68ewNLaiykjW
	Bifc3ASA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9U0-0000000FFcZ-12mE;
	Thu, 03 Dec 2026 16:16:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Tz-0000000FFc6-3FZV;
	Thu, 03 Dec 2026 16:16:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2628562BD6;
	Thu,  3 Dec 2026 16:16:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0327F1F00893;
	Thu,  3 Dec 2026 16:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314590;
	bh=zkrgRtjWeuuqNjqUnvueUzTK85AQSyYmqAfSjwPcuZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XbAVoYTtZen2gPxnuX6/vrAFziu0sKrq8uMmX4DVlRJL7mgz7w9JsBAoL1y9RDRDR
	 xLNBMqX1JVVBZdxPYQfkKfuQJas7cQi7hZGsUtQo17CtppMEBonsfMkzt6wRkj0TsI
	 ZKDAVkpXS8eA2yWAYUzG7rtVnvwkB0t2W6Acz3zroD5qpWjHSRxmNyKKcE7KrMzPjz
	 Vb1Bh2a3wc57l5obAtKS77fNhxfpimsy8ORJ7Ixa1lKIlL+SrTL0Jvgfpi0sw1Mj7i
	 8RNjJZSW6QBZnYMMlYbxNYHRIVrkbBhEZsV3Vkc63IJ/xYG3qn1VBf+qr2kUhNuLYI
	 TjEO39SmO1V0g==
Date: Thu, 3 Dec 2026 11:16:28 -0500
From: Brian Masney <masneyb@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com
Subject: Re: [GIT PULL v2] MediaTek clock updates for v7.5
Message-ID: <axGV3Ed_D_VnzDbs@x1g10>
References: <20261203131104.63483-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203131104.63483-1-angelogioacchino.delregno@collabora.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:11:02PM +0100, AngeloGioacchino Del Regno wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git mtk-clk-for-v7.5-v2
> 
> for you to fetch changes up to b342aeb8ca35dac427589006174d61667cfa8102:
> 
>   clk: mediatek: mt8173-mfgtop: do not use the clk API from power_on (2026-12-03 14:04:23 +0100)
> 
> ----------------------------------------------------------------
> MediaTek clock drivers updates [V2]
> 
> This adds support for new SoCs, performs some fixes and also
> contains the continuation (from community people, to whom goes
> a big kudos!) of a restructuring of all MediaTek clock drivers
> that I started way too much time ago.
> 
> In particular:
> - Reordering and grouping of dt-bindings for MT8186/88/92/95
>   clock drivers
> - Fixes for the PLL Frequency Hopper Control (FHCTL) masks in
>   MT6795 Helio X10 and MT8173 SoCs
> - Fixes for clock identifiers mismatch on MT6797, MT6779, MT8167,
>   MT8173, MT8516 and MT8196
> - Clock mux source fix for the MT7981 eMMC/SD clock
> - Fixes for memory leak on clock module removal for various SoCs
> - General sanitization
> 
> And also:
> - Addition of support for PLL and CPU-Mux in MediaTek SoC common
>   probe/remove clock drivers helpers
> - Migration of MT2701/12, MT6735/79/95/97, MT7622/81/86/88,
>   MT8135/67, MT8173/83/88 and MT8516 to the common "simple probe"
>   mechanism, providing a big cleanup and code size reduction for
>   all of those, as they don't have own probe functions anymore
>   as they are now fully using just the probe helpers.
>   Big kudos again to the community!
> - Addition of MediaTek MT8189 system/main clocks

I rebased clk-mediatek and pulled this in.

Jerome: Just a heads up that I had to rebase clk-next, but none of the
topic branches were rebased.

Brian

