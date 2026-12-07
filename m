Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E0A606A32F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 06:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r7kfb8GH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZ/irpIN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vrc3CEKeoxKIYH8opcu+4fEeCKZvWbXsIOprDDDznsM=; b=r7kfb8GHaB4BMOIphYGB6H5/2/
	qX0bOTnpcEutAasT59iGNw+SpIKLpD1vCjeNDhUxlSuhVZMcrCH7TRdpsQj9bxmEMkuF4tIsxkNkU
	FQcsFMoEoGrL9vfdEcD1BLMheoT1D/umDoS0ek0LKB5O9YEe4SiXKKeu8LBk3ANX4oO369JRpkyu4
	RkxKtRM4xVwW7vBs93lUzacaHrzdzuIgidnpdg/SBMA3keMuKdF2LXSk1zdkBowLuVZF9dNJ+7bvt
	zj8N4opP7eCdd2VVOorDHQqChXM+EEEETS3dm0/j6TOqPwA48OwMdL8ilkDFgdeXUe5LFW95aopkV
	W5tjn+Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRrG-00000004gcO-1dUw;
	Mon, 07 Dec 2026 06:05:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRr2-00000004gaN-46Sr
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 06:05:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8EB5741B13;
	Mon,  7 Dec 2026 06:05:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796623540;
	b=lmovDfSE/+MicmJLpbgK1JTm6J9xAgKKCKfR1kbjM35lzka0wC2BjpY403JHYaMCEgfD
	 fodzF4hN6WS1Dh+Aehb10NsJnWXoD+/n3PuoGk0a40kM/J8j41Q6SRBwZWZ1OgdIYkP7G
	 kNqagPv+VHzNVUTiyv8v2k3iBM6rPd1M92V92U1OH7xPDsFYwOnQoUb5pzgNh+NDpWjOi
	 zxhw1euts+Z5O0s/ieYUqIRiIf1LsYWjc+LMpz0F2KR2kAqLqU/5+ZdWTAUY70cZTqTH1
	 SMeBl9FxqMBiSXmZ2ucEhQe7JJXi0efHykEHCPr0qDRmYje3jkFbuPrOGo1tIoUWf2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796623540;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrc3CEKeoxKIYH8opcu+4fEeCKZvWbXsIOprDDDznsM=;
	b=T7G8tyGS9uMfUCiOw9GVQHif4INX6Tu+4KRfYRz5VUURxfNQo1pNrKNltj6bb3aJi1qf
	 yKyAH1jd+/yVkimQT8hEldfSoyFsIx6NkGEXJvLZ/vfbD2piwWZ437eeEgsQmmFJKSW8s
	 ZNE7eREABBB0tfFypuZQs4R+eXNdKfK4wdFQarXhGVzN25rUGKofnXNIQsgP/XJtARXIr
	 0PyizMsb5Ms1QkgamFmwKg1Bw6axz+WdTS8iegeSW2/+m4ggygaFSuPlHNStLpm7N3D+a
	 bCrF5TqYZS/orhYgbPUNLDbcpPnee7b+QaILzdjCkd1IvkzImL97FFdeiO15S/GOBsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAA811F00A11;
	Mon,  7 Dec 2026 06:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623540;
	bh=vrc3CEKeoxKIYH8opcu+4fEeCKZvWbXsIOprDDDznsM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=RZ/irpINrJo/ZdnBbCE+Gj2mwUEmBHnZEUyFUjNOBp0kezKl9cRFek9Rrz3ipDIh1
	 JZXvnFrDOormySzJ4haJXs0hlGFeCIql37oZxo6tsSQoX8O5M2s3gRBRd3f2uGweT7
	 DyHEaEuKXX/Pi+RLh4ljC/e7Zb0y7DxxdRQk7KWtyGmVKKCmRGfI5Lo/eg9qA693Rn
	 3cLjQZcC33rBBJQZdcH2OB2fMaawW5kAYIhhg5nmCB6jJObCxQCmrtmTCfkc+VgE2f
	 4CeGBQBWCf4bbmHIjpA4g+mozVAwOzPEWZpo3jWA7CrwnG29Smba5KcWB6vWccxjGu
	 eGrxnLkt/efTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7570E50B10;
	Mon,  7 Dec 2026 06:05:39 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, martin.petersen@oracle.com, 
 James.Bottomley@HansenPartnership.com
Cc: chu.stanley@gmail.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, louisalexis.eyraud@collabora.com, 
 linux-scsi@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/3] scsi: ufs: mediatek: allow clock scaling when
 ufs_fde is absent
Date: Mon, 07 Dec 2026 06:05:39 +0000
Message-Id: <20261207060537.91526-3-iasnezhkov@gmail.com>
In-Reply-To: <20261207060537.91526-1-iasnezhkov@gmail.com>
References: <20261207060537.91526-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796623537; l=2557;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=nbHZYCMmpWz+4JP9G9c/wUvwr+bUtV7jhmWJsw35D0c=;
 b=YldKbp3Jph9DGFgryNFV1rBMv5T7DH0ddsU7MF8BIepOQJKjTjI2foVRijI1eNS88SBRLQo2u
 GJFYLT51ETMCGlDGnkdxl5UMSPJipmqtXlDUzqAvammhlIdidVWMbOH
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: iasnezhkov@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ilia Snezhkov <iasnezhkov@gmail.com>

ufs_mtk_is_clk_scale_ready() only requires ufs_sel, ufs_sel_max_src, and
ufs_sel_min_src, and _ufs_mtk_clk_scale() already gates FDE clock
scaling behind clk_fde_scale (mclk->ufs_fde_max_clki &&
mclk->ufs_fde_min_clki). However, _ufs_mtk_clk_scale() still returns
early on !fde_clki.

Because of that check, platforms without FDE clock scaling currently
have to provide dummy ufs_fde entries in DT (pointing ufs_fde_min_src
and ufs_fde_max_src to the same clock); otherwise _ufs_mtk_clk_scale()
silently becomes a no-op and neither switches ufs_sel nor updates
dvfsrc-vcore when called from devfreq scaling, suspend/resume, or
ufs_mtk_fix_clock_scaling().

Only require clki (ufs_sel) in _ufs_mtk_clk_scale(), and gate
clk_fde_scale on fde_clki being non-NULL alongside its min/max parents
so platforms that do not use FDE scaling can omit the ufs_fde clock
settings.

Fixes: 5e5976f5242d ("scsi: ufs: host: mediatek: Support FDE (AES) clock scaling")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
Changes since v3:
- Collected Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v2:
- Rewrote the commit message per Peter Wang's review: dropped the MT6789
  DT example (mainline ufs_mtk_fix_clock_scaling() disables clock scaling
  below UFS 4.0) and explained that omitting ufs_fde removes the need for
  dummy identical ufs_fde_min_src/ufs_fde_max_src DT entries.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Moved AI coding assistant note below ---.
- Found on hardware and drafted with an AI coding assistant.

 drivers/ufs/host/ufs-mediatek.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 4ba071e..a7981a3 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -2077,7 +2077,7 @@ static void _ufs_mtk_clk_scale(struct ufs_hba *hba, bool scale_up)
 	if (!hba->clk_scaling.is_initialized)
 		return;
 
-	if (!clki || !fde_clki)
+	if (!clki)
 		return;
 
 	reg = host->mclk.reg_vcore;
@@ -2085,7 +2085,7 @@ static void _ufs_mtk_clk_scale(struct ufs_hba *hba, bool scale_up)
 	if (reg && volt != 0)
 		clk_bind_vcore = true;
 
-	if (mclk->ufs_fde_max_clki && mclk->ufs_fde_min_clki)
+	if (fde_clki && mclk->ufs_fde_max_clki && mclk->ufs_fde_min_clki)
 		clk_fde_scale = true;
 
 	ret = clk_prepare_enable(clki->clk);
-- 
2.54.0 (Apple Git-157)




