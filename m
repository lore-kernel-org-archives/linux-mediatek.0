Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3888C606A33A
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 04:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xs6BbSEr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2HSnJvl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2RgZvrDRrh/HcgGtv9Vy2e3M0F/8r7RauMQXoa26VPo=; b=xs6BbSErN+PcDa
	0RIizcrlHWOpux8FAnZqehuxxLn4He1bCnZfgHhRBX9AwQZC01suqiQJhpTPlrjuMYaNDs/FYqAS8
	GSG+goAmG5IEsNcDsAcV+PIG77e5EaeW0D8U6lw5fzBgrNRvIpGni6zzB662xt3Bd5Eft5KG5+VnD
	uUC/7JHn9DjJoK4LbQvgbrwiHsoOC+xI2fK0DB+rd7HN/tQmq+qM2Vzdh0DyhEBjg8uvdoBZqXHew
	+GhQ8NUwMWgoDn2rJNVVWbKdfjLVtvkRYx3EkGoEk9M0xxpL7nOrT+VBdhnaPL4fMSi10T4FahKvO
	Hc3TjUcf2d1Jw8oPF7/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJvY-00000009aAN-34X0;
	Tue, 15 Dec 2026 04:14:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJvX-00000009aAG-2DqH
	for linux-mediatek@lists.infradead.org;
	Tue, 15 Dec 2026 04:14:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3F9942278;
	Tue, 15 Dec 2026 04:14:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FCB1F01566;
	Tue, 15 Dec 2026 04:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308050;
	bh=2RgZvrDRrh/HcgGtv9Vy2e3M0F/8r7RauMQXoa26VPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D2HSnJvluzb6P4rF6A3XZEvk//vyT7OJ6Azlgr0sIOl87eY8xZGGRPcikjpkhmmDN
	 p5f4EgThOAPSjR8c3cJcyTavEKRD33tFjXlAYHALVh2BdGEg/NOt5+Fgm5l/8peWE1
	 x6K8MiWoSH3JwOYwqN/31vPu/4c5dDOXdKZxzMKpA+bY1zv7yuKMZcJKiKm+GhvunQ
	 jgA9GDrwDFAtVvKKed19YlkJjeYZ+XjsvaPA9Q5KwGsnniDbVn9mFzkoatAbXR8+2k
	 PQQ/miEWLVYbdCYL2lSuzBgDWsNuh7cRKH7F8z3DSqUdSTyWiU72hGGc89jCnIzp8G
	 Z0qiz1oPtXgUw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: peter.wang@mediatek.com,
	stanley.chu@mediatek.com,
	James.Bottomley@HansenPartnership.com,
	"Martin K. Petersen" <mkp@kernel.org>,
	Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	louisalexis.eyraud@collabora.com,
	linux-scsi@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] scsi: ufs: mediatek: pre-UniPro-1.8 adapt and clock scaling fixes
Date: Mon, 14 Dec 2026 23:13:50 -0500
Message-ID: <179730176523.1442515.10431805620374420417.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130103406.96018-1-iasnezhkov@gmail.com>
References: <20261130103406.96018-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 10:34:06 +0000, Ilia Snezhkov wrote:

> This series fixes three bugs in the MediaTek UFS host driver:
> 
> 1. Skip ufshcd_dme_configure_adapt() when host->hw_ver.major < 3 so
>    pre-UniPro-1.8 hosts do not fail DME-SET on PA_TXHSADAPTTYPE (0x15d4)
>    on every power-mode change.
> 2. Allow _ufs_mtk_clk_scale() to switch ufs_sel when the optional
>    ufs_fde clock is absent, matching ufs_mtk_is_clk_scale_ready() and
>    removing the need for dummy identical ufs_fde_min_src/ufs_fde_max_src
>    DT entries.
> 3. Round clki->max_freq and clki->min_freq with clk_round_rate() during
>    ufs_mtk_init_clocks() so PLL-derived clocks whose rounded rate
>    differs from the nominal DT frequency can scale back up in
>    ufshcd_devfreq_target().
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/3] scsi: ufs: mediatek: skip PA_TXHSADAPTTYPE on pre-UniPro-1.8 hosts
      https://git.kernel.org/mkp/scsi/c/9a1067d18319
[2/3] scsi: ufs: mediatek: allow clock scaling when ufs_fde is absent
      https://git.kernel.org/mkp/scsi/c/0f1689a9631c

-- 
Martin K. Petersen

