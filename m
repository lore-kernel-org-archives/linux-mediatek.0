Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAA7606A33A
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 10:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=omLx1dVJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCWobW/9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N9S1HG0P2YGXUEJIZgt56yYG1lYVGNz/vJn89q3LWUg=; b=omLx1dVJP08NVPprizePL3UY9J
	rYKTsmoyCC7L/F+KpsL/98xfl63B+abM74zTKV3NKxnzfuaiyvHX7IEM3/G63ObC09aPEvtPB5Tj5
	/dasy0Ojzx4hN9N0NCn0fXIvCq4NU0VxYCG819HluVYwJkqMFccGmaqpw0qoomT7ax7RUR67mZWge
	JCdEHGx9cS3DcIbdJrlwhT8t6mtrPQ2GkVCKz3CDX4/A58cOJdN5VK0nBfamxrik1jqRtyPAJSCNR
	c5j33ZM9UzEwNNIcO6rjYyeuHdDdJxoEqDqopjADBRZdxcKayRHydcsoDmpcQFOkjG5cf2pBgPGoq
	wBCOWvGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyiD-000000049uj-3pzw;
	Mon, 30 Nov 2026 10:34:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyiC-000000049uL-3ueW
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 10:34:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96C2441295;
	Mon, 30 Nov 2026 10:34:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796034860;
	b=rcuEQjK/TqFA88+8k++nGSu6zVXM8iCOQ9LPXMdNsCD9pEEHhT7MakBdrtuez31JhTgT
	 OPuXcdToldfRgXmT0FlylvKsN0IjMJymycny5BQIbTNa+e57lZfuiVfTFf5NUqRprkxM3
	 yKcF03ggQ6XX/sd/sC7hVU82SmRV71ef1SqoglnGPUELAfhAxBkBlIwwjAJapReA1OdnX
	 +WymtaauHTbl8hm7ZXiPKyThbXwRrCnD2CcHloDOgsm9dWSMoxHrVjwgNt+5jhnaPBhz2
	 qK4Kxa8QWk8dX87Uski4GYWZ2DUVWJI019fEe4W3alh6oB0AUhzI9s5yNdHJnQblSqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796034860;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N9S1HG0P2YGXUEJIZgt56yYG1lYVGNz/vJn89q3LWUg=;
	b=xlAqyzI5t4Ze9eFfzDAKl4pOKKDGFCmmQJMTTHzGfCpvUxHYTb+kLWvtldrri74Kus5u
	 sE9ewIMlfrvt2MTJl9H6RnvG83hNwtlTkpR0nQyfiVcOS1w6DUHkPCIWGauLyvmgDe1HD
	 VyDWDFN7VNSXdcIPU5O1NNepmwc4bmZNXSAqDTCr4GI3oCbJcf60m0LfG0WfQCgEwZ/Ma
	 I1t9uTieKJ5fiMdnZrbx/DJItChKw7YNZjGxJTMQzDsijESsCIkcA0E87UWH5x2RrpZbX
	 WE0FdGdnzdmfPQPk1wtb1qW2KgwPcYUwmuDo5++1dGB2HKzLsmc0xjZNlsAfUZlxlGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22B3A1F00899;
	Mon, 30 Nov 2026 10:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034860;
	bh=N9S1HG0P2YGXUEJIZgt56yYG1lYVGNz/vJn89q3LWUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=jCWobW/9bgN7oz/M6ICCCZAfYjXCdg+Bqz0WRpkEbI59g+QHfbgifP8F7OQSiIran
	 p0JROTAkSjML3dPcqZPYvVws1qjDa56E88dBNg+lxfwZSZhvNFSXavjTCljXLzZS5y
	 BAI8qHQj7aaFhtm5iRttnGsL3v/TyJwHst9A7nSsHdUuRqoqkZr14A3wvsP7O2wPUj
	 bmP2kP3mzK9l/DwJ1s/LKRT1y4s+ug0TvytWFliKxFZ0sLBh1GKThiEPzsRN173qDL
	 gjAcsbj0h3r3AyLTRE61k/K6xw3C7EYEtXQhAkUFdpF5VfP5bXYjOgWEC74HBN5vfF
	 /L/MyGqjDxA5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A133D4E7C1;
	Mon, 30 Nov 2026 10:34:09 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, stanley.chu@mediatek.com, 
 martin.petersen@oracle.com, James.Bottomley@HansenPartnership.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 louisalexis.eyraud@collabora.com, linux-scsi@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] scsi: ufs: mediatek: allow clock scaling when
 ufs_fde is absent
Date: Mon, 30 Nov 2026 10:34:08 +0000
Message-Id: <20261130103406.96018-3-iasnezhkov@gmail.com>
In-Reply-To: <20261130103406.96018-1-iasnezhkov@gmail.com>
References: <20261130103406.96018-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796034847; l=2397;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=8Vh9/Si/cYPROBNCt2pF2UFpEqTVq/XI3+5+bGrkIQM=;
 b=foysmSDDnvap1LYzmIxoVychqrupp5DXm7nN1n6rPGZWfJHRZs5g3qfoN8RijQKIJdevY31cz
 KPSBDcyLyWDArm7qy4KKQ/u8cCi0SghyalO82AymXOZuub8bMWdNKmX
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
---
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




