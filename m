Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A13606A329
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 10:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SqTQkb9g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN7lI63g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XuC6GDhBBTLKG5sFBEwYu+vRyEh0pEAsab8ITs0DS58=; b=SqTQkb9gT31nW1C+tS6Ew19ZO+
	XqBo4p4lccCtIQP5X3NutXnM2NbPPg1X6U7Z8/AqI1uzjWeKfM2D3d3JeLTGeElL37GQ3VmIhdjSM
	qfjGLLP16lnmN0TObkdxxnub/JbuuiXga8Esvj1yPVSzuW51BRIB5pd4HTl/HujHxrCjBCFGPNVlu
	Ogv+P9gkQUFhcrzvsqyYzVlQ68TjgiGldKkgcrlOLWW72K8EJzVSlpr5qV61IhTgXs2dbQUYEpQ24
	nHy8qcfILLrps+Pyw+OFgwaZ7jW5jMEenT2jkVCE+sojlCBFAiD6PWWV8GWCOuwKM2LLMav7bWrNS
	CBR73lsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyiG-000000049w9-41Xh;
	Mon, 30 Nov 2026 10:34:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyiF-000000049vc-3prh
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 10:34:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E4D661EEF;
	Mon, 30 Nov 2026 10:34:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796034862;
	b=C8Kpta7q3R5COk10/OOteEKq/6IkuqJ3egxPuIoaEFUQLh5i6tHr0ep83uqg667aeRfO
	 KV0QjLuW4AV4z0412RSGGG1deO1gjpfrth660w2UgA4/1L1M7m/rhkh6y9eAwtlyXEHXU
	 l6gV92nx6OY0r8/rLXve4xz5I/1+4KCFBEPdcbXRGQyoYi51+8BvYqx4VPzv6CTVGPAkl
	 mdGFNsPCykdcgXGfuRFY9X1Y0D42qZJvmKKYX2O3Tzfe1bgqB7yclwvlMM+gAygZboabG
	 M/Zi5pQFxxp9R+f+A1mbT9cS+S9TvYSbrvD5AwMiJK8frpAwlV+rHMcbMB1GicMiQDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796034862;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XuC6GDhBBTLKG5sFBEwYu+vRyEh0pEAsab8ITs0DS58=;
	b=dNI0r8P10pXewoIqGJazyFIltSvKZi+Iq86tWo2BzJk5VFD8hQDlQeuyoxUSgnI+Ocn3
	 MKbj47V5THYzZAtsub3qUzNbxs1FybU+NfifC03UdQ1hvcii9CL+G3kqJ6QG/GzzWhQS7
	 A+ulqvWx4Ek1/GgoSTBNF9toMCyswWlrBod0bHFLbz772SdNCTnXyZ7e/sRsvXsinUMwW
	 TwxfQmVIUvjMHuIJho88j3EJD9SHZkDRevUjjsGT1jeGPTfHLG2yjl9xlHZbY0x7d/XPD
	 dwaNWVZMZPZonWOwhedl/1b0aB72d3XEGDYQ7Wln1nNwezI7XaG6HoahCznvLoluFSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 462881F0089A;
	Mon, 30 Nov 2026 10:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034862;
	bh=XuC6GDhBBTLKG5sFBEwYu+vRyEh0pEAsab8ITs0DS58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=mN7lI63gWGzSfkj4Dw7O39Hklaw6iov5GhERgzuiD1EIpeBDJXk3r98jxa4VxGvnp
	 m2QBxTvWDO4G7XunXs1hHvioZ/Z8qFdQzXYqBTyBu5JjCxJT++WBD5bnPx15gXOQT7
	 4qUp7/gHHO2Ay8SJvH7v8tMc9ql5NJ/bbGTKlsj+cjE1NeFKb2mgBWv75gWZFyC7Wc
	 Cq56Zi1YTnXElbl9GoWG4LXEK3bYivkEp+zODI9QAEUYoAhdtO26Nf8PT9lSFQlD1+
	 FtQC7t3znsSqsUuKhWkY2rE7QIxpQgE7io8NaTtcuo9/ZPcLHuVvfPBWXcUbsxO0kM
	 UkbOZ9d0IpVzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C349D4E7C5;
	Mon, 30 Nov 2026 10:34:09 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, stanley.chu@mediatek.com, 
 martin.petersen@oracle.com, James.Bottomley@HansenPartnership.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 louisalexis.eyraud@collabora.com, linux-scsi@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] scsi: ufs: mediatek: round scalable clock bounds to
 clk_round_rate()
Date: Mon, 30 Nov 2026 10:34:09 +0000
Message-Id: <20261130103406.96018-4-iasnezhkov@gmail.com>
In-Reply-To: <20261130103406.96018-1-iasnezhkov@gmail.com>
References: <20261130103406.96018-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796034847; l=3209;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=RnYZcPy1Vhk80QlhoFdFrleyuqUkpY98lbNNvstEQc0=;
 b=IgQTUDCa2lIpdsvN7xDTGm2rIQsypG0+4PJW0I0owxeb12cdv6Q4gSOocVb6/qzRfRRIo6jQL
 T/QjytungDkBsba02iglqLfFMmZMBnO9ByLIWHcHPtKB95xw3yl4its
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

ufshcd_devfreq_target() determines scale_up via an exact equality check
against clki->max_freq after rounding the target frequency. When a DT
freq-table-hz lists a nominal value that a PLL-derived clock cannot hit
exactly (for example, msdcpll_d2 on MT6789 delivers 191999939 Hz for a
192000000 Hz DT maximum), clk_round_rate() produces a rate that never
equals clki->max_freq, so devfreq scales down once and can never scale
back up.

Round clki->max_freq and clki->min_freq with clk_round_rate() in
ufs_mtk_init_clocks() for ufs_sel (and ufs_fde when present) before
ufshcd_devfreq_init() builds the OPP table from those bounds, keeping
clki->curr_freq synchronized with the rounded bound and skipping the
adjustment if rounding fails, overflows u32, or collapses min >= max.

Fixes: b7dbc686f60b ("scsi: ufs: ufs-mediatek: Support clk-scaling to optimize power consumption")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
Changes since v2:
- Collected Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Use IS_ERR_OR_NULL(clki->clk) and cast max_rounded to u64 before
  comparing against U32_MAX for 32-bit cleanliness.
- Found on hardware and drafted with an AI coding assistant.

 drivers/ufs/host/ufs-mediatek.c | 35 +++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index a7981a3..ff00db7 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -978,6 +978,37 @@ static u32 ufs_mtk_get_ufs_hci_version(struct ufs_hba *hba)
 	return hba->ufs_version;
 }
 
+static void ufs_mtk_round_clk_freq(struct ufs_hba *hba,
+				   struct ufs_clk_info *clki)
+{
+	long max_rounded, min_rounded;
+
+	if (IS_ERR_OR_NULL(clki->clk) || !clki->max_freq || !clki->min_freq)
+		return;
+
+	max_rounded = clk_round_rate(clki->clk, clki->max_freq);
+	min_rounded = clk_round_rate(clki->clk, clki->min_freq);
+	if (max_rounded <= 0 || min_rounded <= 0 ||
+	    min_rounded >= max_rounded || (u64)max_rounded > U32_MAX)
+		return;
+
+	if (max_rounded != clki->max_freq) {
+		dev_dbg(hba->dev, "%s: max_freq %u rounds to %ld\n",
+			clki->name, clki->max_freq, max_rounded);
+		if (clki->curr_freq == clki->max_freq)
+			clki->curr_freq = max_rounded;
+		clki->max_freq = max_rounded;
+	}
+
+	if (min_rounded != clki->min_freq) {
+		dev_dbg(hba->dev, "%s: min_freq %u rounds to %ld\n",
+			clki->name, clki->min_freq, min_rounded);
+		if (clki->curr_freq == clki->min_freq)
+			clki->curr_freq = min_rounded;
+		clki->min_freq = min_rounded;
+	}
+}
+
 /**
  * ufs_mtk_init_clocks - Init mtk driver private clocks
  *
@@ -1033,6 +1064,10 @@ static void ufs_mtk_init_clocks(struct ufs_hba *hba)
 		return;
 	}
 
+	ufs_mtk_round_clk_freq(hba, host->mclk.ufs_sel_clki);
+	if (host->mclk.ufs_fde_clki)
+		ufs_mtk_round_clk_freq(hba, host->mclk.ufs_fde_clki);
+
 	/*
 	 * Default get vcore if dts have these settings.
 	 * No matter clock scaling support or not. (may disable by customer)
-- 
2.54.0 (Apple Git-157)




