Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEAD606A32A
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 14:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q1PHwe1a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzaiKxCU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3KnJk3cEI2S/c9guvsVXdPaDfJIHbOtrwjK5wfwXSGs=; b=q1PHwe1abY6xbg
	dD7TZVPs+sAMs9yZCUkNo1hkSbDKJKhCm+j5rkBWX7argGsfxLcmyQtwyccRBElFVbZmlsUePKJla
	La+WZXNYegy1XmSGSeO3iJVPlhlmSbvNiyjXja3pUdmUFNe533VqWbbd1A2nrP6TLr0GBhfUMRBLT
	YccumtrGXQdZ3y3E30EFhJkNTp5biyFT1VrNYjkPXX5Lw61tfTPZA2p/KhU1orb8lt/TTClLpTPHm
	PbfzpivVPC3etgWYfQFzfkAO7UqSEes7YBtJp2K1HcBf+O8/2kfc+2FP9z70v8xISf3P8YfMi3cFz
	mhhHdXcLz51nXcVXel8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlB0-0000000Bj4R-0dnp;
	Wed, 02 Dec 2026 14:19:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlAy-0000000Bj3I-3xj2;
	Wed, 02 Dec 2026 14:19:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D737609F5;
	Wed,  2 Dec 2026 14:19:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03A421F000C1;
	Wed,  2 Dec 2026 14:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221155;
	bh=3KnJk3cEI2S/c9guvsVXdPaDfJIHbOtrwjK5wfwXSGs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FzaiKxCU6Tnxn74ZKFU3eJmpS82sGn95aeOLrui5CqPItkZ0mX0d3r6nsU0xHYC6C
	 bLXccEuGXquyIoYi6QQ6q8DGlU5xEQeCLG6vwx9vof3Sa3sBUBQ6HNywirJioewO3i
	 6W7rScLYzfbp28Enns4gldHGD2x+a+LKe89vbr0uk/z9V1qi84wI14nd7uiqoGprPj
	 4DjzIFOiewP2Ttx6n0qUtmpmFaafE99rb8KXdN4HgEBW4NShrFzRIOaFEfL1FQ1YuO
	 BqaRgUJccavIVuMTIOF6QL/RydLPLZgc+LntAhH3lhJWg3YvqUgkakSecmoGv+1Des
	 CkhX78A3HM4mQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261125234820.94635-1-iasnezhkov@gmail.com>
References: <20261125234820.94635-1-iasnezhkov@gmail.com>
Subject: Re: (subset) [PATCH] mfd: mt6358: fix MT6358_AUD_TOP and
 MT6358_MISC_TOP interrupt status bit shifts
Message-Id: <179622115226.66568.18272975177999238744.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:19:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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

On Wed, 25 Nov 2026 23:48:20 +0000, Ilia Snezhkov wrote:
> In enum mt6358_irq_top_status_shift, MT6358_AUD_TOP immediately follows
> MT6358_HK_TOP (5), assigning it bit 6 and MT6358_MISC_TOP bit 7.
> 
> On MT6358 and MT6366 hardware, TOP_INT_STATUS0 leaves bit 6 reserved
> (corresponding to XPP_TOP on MT6357); AUD_TOP is bit 7 and MISC_TOP is
> bit 8, matching MT6359_AUD_TOP = 7 in include/linux/mfd/mt6359/core.h,
> MT6357_AUD_TOP (7) in include/linux/mfd/mt6357/core.h, and MediaTek's
> downstream MT6358/MT6366 MFD headers.
> 
> [...]

Applied, thanks!

[1/1] mfd: mt6358: fix MT6358_AUD_TOP and MT6358_MISC_TOP interrupt status bit shifts
      https://git.kernel.org/lee/mfd/c/c46eed35cbf5

--
Lee Jones [李琼斯]


