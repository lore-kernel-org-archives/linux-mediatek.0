Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675DC606A6A8
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 02:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KHeJZHja;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC6NvEkt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wtpPeXTVpzija/HMg6xpGoea7PpPM83GHLAWtdyiNS4=; b=KHeJZHjaEg+e5S2G2qL1l6pQZa
	dN1PC5l2Jk3wOGaJ3TYF2JB7YRNTMRsOzbEgWL1CCw/oZeq12wo+KRCX0QpPpIZtbDd5O0oGKD2lD
	XCUJ7dzFI18N5pDrJ6yk/ry8Uj1ygwAUOIldTtfVz5hryGFvAdzDH8bAJ924gGe4ERwcGh2/ifBJQ
	+6h+kmxNw1qOnGbbhOYr9jl4fyqbKyfQQTxO1WCN0rGnU0Z/dNSob3INzajpqoTB4f9Ew+RXyvrZj
	LAeyZSjKExyi8PaOHnQ8mdxAQl4N9Ayrtz/DBBp7OY5War71amsr1bxpR3Z77xyTYLFb+mtSLO/as
	VQOLSwog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQS-0000000DD7V-3Jbk;
	Thu, 03 Dec 2026 02:20:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwQR-0000000DD6J-1iXN;
	Thu, 03 Dec 2026 02:19:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BFE38406B6;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264398;
	b=3YS6ophD/zIt1vWPGRKsh1phVmG4qNXQMeZhcsEraJYyeVs65d7A2pQbjedzFG7S3TR2
	 pMjOvCpW8jMKUYzVtwDbtBxxUL7/D+kg/nxmhwCDW99ZBIRrrUw990amjst09RlfLvPRh
	 txZsLpaDY5w9xSeSy4XJxDLOH1JQmTMMXwm1YXldCZZOQgI0kC8bAaVIaFkSjkUZK22sB
	 491rgQFBI+4ccEQyfcEiikAAPcIgCYGGrJEZeO9p5bzT86hZB2S1F9cx9iEGNXmJVHOJg
	 bgL3NzB4Fd1Uu/iFDYP3X3qlC3IsDwViSfRALfTDJ2PiFTzMu8GL0+9WheiZE++16Bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264398;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wtpPeXTVpzija/HMg6xpGoea7PpPM83GHLAWtdyiNS4=;
	b=tBIthKPAmgTP2MRifrRt6wnr0KG8AezaF7mGY85q0G1XVdrqoPeqSPeadhkLJkbI8UMQ
	 /fMC389t90ud8dtLIYeGzHGDxlq0/GOA4cBUt9YwTljMPG7FMeVvFVN+ijQGwp2aOI/rL
	 wacxeq+qeKrkEGw7P1IwJFzDAKAoo0KSlIpjOuRap9gnnLdTl3oJfte+mqi7NtN+1j3oL
	 tHYcf0daWbHQsw0ZZ21bfU8bdYlVcmu7oz6yCgzbFIx+RVit4l41AphQ+llPewfbNe2r9
	 lkeK1IAs6b7TfBVVrVQQp86i+AdynecO+WSXSn0lixL1Lj9A8wVf4fRJQz7kGkWvBAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DEB71F00893;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264398;
	bh=wtpPeXTVpzija/HMg6xpGoea7PpPM83GHLAWtdyiNS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=nC6NvEktPuPajwT1tLmmRiWUcZaFcGvxfmxdUZ8/QClKcD56UR2C4DfF5tS4YwdSV
	 331R7AwzxPYNuF4gwXFb/Arrx9YizHDpbQMtY7bsyLJ3H+kXgHWZSA5dNwaRfVPUsL
	 bkIyLjOD2eU4Fk7iCNI8vBA27ftkQUTH/NukT7e9mVCifMUQI+9dEgd+WGRsx0MiNd
	 HuQ6bxUjeghkJrdAA2Higmi8S1XOSkLuiebc7Sao4wxG4vRUmq5oClAuXvBe1LfAxp
	 JIEw5F9gpuopUaeDTzs2qxrigzSRjFfEqr1H+ZRgIoyRruGGI5J6V1CqPicgYmFY4O
	 oo3uefk+pb0vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D6834F746;
	Thu,  3 Dec 2026 02:19:57 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
 lukasz.luba@arm.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 bchihi@baylibre.com, nfraprado@collabora.com, linux-pm@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/5] thermal/drivers/mediatek/lvts: write LVTS_CALSCALE
 in configure
Date: Thu, 03 Dec 2026 02:19:57 +0000
Message-Id: <20261203021956.43607-2-iasnezhkov@gmail.com>
In-Reply-To: <20261203021956.43607-1-iasnezhkov@gmail.com>
References: <20261203021956.43607-1-iasnezhkov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264396; l=1297;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=DYrxhdgwzyZKyYK7uuUfD/mXUR1qWdWVyP4LbW2s0aI=;
 b=Cz/uERx2Y2tFgJYuMAWH9sFdKMu+49Um/tCL1nLePyF5LTqNxR9rjY8Gg6VQJ3rxto0r1ZEYS
 xASio9g5HfMBj8CkNeqxyaZYuYzxoKUFePF2H61lFzIvS8lbPhLNtNp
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

lvts_ctrl_configure() assigns 0x300 and LVTS_CALSCALE_CONF (0x300) to
the local variable `value`, then immediately overwrites `value` with
the LVTS_MSRCTL0 filter setting without ever writing LVTS_CALSCALE
(0x0048).

Remove the dead duplicate assignment and write LVTS_CALSCALE_CONF to
LVTS_CALSCALE(lvts_ctrl->base), matching the comment above it and
MediaTek's downstream initialization sequence.

Fixes: f5f633b18234 ("thermal/drivers/mediatek: Add the Low Voltage Thermal Sensor driver")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
No code changes since v1.
Found and drafted with an AI coding assistant.

 drivers/thermal/mediatek/lvts_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediatek/lvts_thermal.c
index 350fffd..e034c6c 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -1197,8 +1197,8 @@ static int lvts_ctrl_configure(struct device *dev, struct lvts_ctrl *lvts_ctrl)
 	/*
 	 * LVTS_CALSCALE : ADC voltage round
 	 */
-	value = 0x300;
 	value = LVTS_CALSCALE_CONF;
+	writel(value, LVTS_CALSCALE(lvts_ctrl->base));
 
 	/*
 	 * LVTS_MSRCTL0 : Sensor filtering strategy
-- 
2.54.0 (Apple Git-157)




