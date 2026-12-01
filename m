Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73EA606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 17:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m0cxhaIy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgCUiQWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hP7ElMZLClsMTIrc6tDv1cuHS1fvArJobOtxUQR6gRc=; b=m0cxhaIy0XJMBBdo7eRAAYeixj
	Awvz3tkiO0vE5qfhKVSAlH7K9c7yKJAFi1T4vQM6E97xRR1q2W+iuI76nFurVUxictx1S79XEfTmb
	8IBaA99CB9kA5EXS2LAbwCRy/CwtgCQKEIFZ4FbbnKMu2FC8iTH2QDQUEI8jmwuH63vuTyCPu5kx8
	/6ViKjR0pW+raMz6HeFM3wZjYhQr6QGJ9EFEIpqgko2BGnFiAskGW/2wZS/YBtnvXaRefbMGsHYds
	71rFBfnVCVkAd/fS0tyqn+hLw8dteCFaoxmBpSaMY1HJbeX7nV3mHLBAutzvxZMpnwK3kLawk6PIW
	keeiqTpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRVb-00000008tjJ-1wUt;
	Tue, 01 Dec 2026 17:19:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRVZ-00000008tj0-1c1A;
	Tue, 01 Dec 2026 17:19:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F09F743AFF;
	Tue,  1 Dec 2026 17:19:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323E11F000C1;
	Tue,  1 Dec 2026 17:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145552;
	bh=hP7ElMZLClsMTIrc6tDv1cuHS1fvArJobOtxUQR6gRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GgCUiQWhXYIzu527o49HQYghSTVzs6/fa5B6sLM5fJP88VprWEEWCbAat4iAAFDRs
	 7C2MvSG0FnIO231qiqVlK7AMIH/qHhvY1YlC3w0oLaGNPUMH2vONht7qIoJbgFrBcc
	 HzV+5AQVYV/INDjEy8whNJcMgDbUo+5sUDa2N0xQt9H8gJ4UtdWQ+Gyl3SO7FuoKtL
	 oxi4ZXTraNcdnJLnD9YS7xhHHN0h7rwUg/XmRJaXuT1XA3jdwhYX1V7RZWROIeGbPk
	 YADJ4EmUt3hYEyOa9WcR82faFK5XaDrYmxrS1E9syEn98IvNiypl3ImHwcIfEGcQFi
	 wKWD1Aun4UqNA==
Date: Tue, 1 Dec 2026 12:19:05 -0500
From: Brian Masney <masneyb@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: arm-soc <arm@kernel.org>, soc <soc@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com
Subject: Re: [GIT PULL] MediaTek clock updates for v7.5
Message-ID: <aw8BiYpza6qFOMVI@x1g10>
References: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
 <20261201100951.13041-3-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201100951.13041-3-angelogioacchino.delregno@collabora.com>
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

On Tue, Dec 01, 2026 at 11:09:47AM +0100, AngeloGioacchino Del Regno wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-clk-for-v7.5
> 
> for you to fetch changes up to 5d53d592261055d6801c2b825116543cccaa5cd5:
> 
>   clk: mediatek: mt8173-mfgtop: do not use the clk API from power_on (2026-11-17 12:49:07 +0100)
> 
> ----------------------------------------------------------------
> MediaTek clock drivers updates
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

Pulled into clk-next

Brian

