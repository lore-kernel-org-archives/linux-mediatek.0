Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A511606A336
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 08:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Khxf57m2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw1bFH9P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=re3egX8sKiMlQ40qdsBPaekSocI60zloRHaVSPqwN8c=; b=Khxf57m23ztEj3xHP2tFGicbjM
	hOVNs20uGWWmxUeYY0EglqlO8Bj4iPZTA5n3nDgFkVEGR7Tz3EY7R3sArEBWFH2YrhjiDuYbYCeMn
	XgqS+ucLaV/j6+9APwDw76058c1GmQFxrG46i8lO4OSF6P4eDMPpe9r7zRIpOTJtOlWBLSaIzBR5e
	DtB5z1fHMUV+l5CD5qH1nR+rSatANkSus0I0wqxMTHI+FFSXFHZUgGiYkN9VkhVer75B7oYR8NOLx
	Zjs9T0W/N5PnD2w8ZhcYvMSSRaPxulj7fmKA1zJO36bpJdJF6aVNwmPfp1A+b8q/CUf69sMIwq4Wx
	B8/OBHGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYU6-00000007QlH-3iy6;
	Mon, 21 Dec 2026 08:11:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYTv-00000007QcD-0KtE;
	Mon, 21 Dec 2026 08:10:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D213D4168C;
	Mon, 21 Dec 2026 08:10:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840654;
	b=c9FqvqcFqfxPCPp4nN0AEC7Gck2bg7GXPzratr04BecxU5KFNkR6n/1piD6XqA+goG/8
	 oT2o+4+FSf0l/b9dvOHPhSu+IKJiMOChDtcFwOZwYHnt/jPbb6Dg6V7Cr1NNkL/dlIcp3
	 /tujmLMYdxNmhV+sVF6+vbFxyfW4owbyO1tMy0VkiyuoUBsxrk7gdZonnjZ+20ttUZ/Lm
	 xht4RdnNqcMWg54Ccev8XijKuLyb187MUm51ksaNkX8WlPd1kDkTyLnTEHVKEWb6pnKVS
	 X+6BC6ht+ndo6WxzymFW9Km0w7tX4XAdzj7yCK4MFfSwkFzorMsnC2ja/CHIe3gu5tw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=re3egX8sKiMlQ40qdsBPaekSocI60zloRHaVSPqwN8c=;
	b=hBU284V5Q41kaFc+m3QvMnkRl2OLM3dM6x5UpPZryMaZIUaTRGR96ExIIWLRtPgNy2Uc
	 hS8AjE7vnvDAY2Y8mCGBOrqJxH1P4YfcdTwPxF/DZBTxW90vdjEMDDs6FAqQwIxEaPm9X
	 MG/7msSSlc6dWCx24fdw413SuFPbMXpCZ91CwnHYCbH7imK647sE9n9Wk+XaNSLQZSrLp
	 Bkf4oFvSfJKR6Z6ujUCo8wpUpKdAjZbVzGRD2EHHJCQX6PZAVlMwNGrWCGfArdAbCYkSO
	 f9Gir+8VoSnciNI7OoDLMBn+R30etIyVaVuUcah8i3W2vecNTcVpg2fGi3aTL1pwVfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44EA01F000E4;
	Mon, 21 Dec 2026 08:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840654;
	bh=re3egX8sKiMlQ40qdsBPaekSocI60zloRHaVSPqwN8c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dw1bFH9PCdnpayluH54gsvq/ja7XQNCV/DoYn17/QRi+aAfj1Dzh3UX58xMvU1LYn
	 Z+ae8wVBysWL1E3h6i+KjJvNgoDDKvYDYF6KfI4NWVkLbv72FCMa3PPZyBZPon2Jm9
	 zGr6JBse2j1+/H2WrdV6zTvK9DingPMNdBiP1l9p9tDAK4hxRKknIqp3vQxf83rudq
	 ThmMUVqAnWHkW1dMIruWrampm67fv1QrXt+MI907ps52a1xIr+q/53sPLA+XBQrSpm
	 ttqMZJlgGaYcKI8RvgFdtnh8IINykm/AoLkKzH8ROJVyR4wmgo5DuGdL7ccmkusPqT
	 P9FHEeHytZ+4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEB4656065;
	Mon, 21 Dec 2026 08:10:53 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:10:53 +0000
Subject: [PATCH] phy: mediatek: hdmi: Make the bias current properties
 optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-b4-mtk-hdmi-phy-bias-v1-1-0854a5a1a80e@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOyw6CMBBFf4V07URogIC/Ylz0MdjRUEinGgjpv
 9tqXJ6b+zoEYyBkcakOEfBNTIvP0JwqYZzydwSymYWsZd/IZgDdwhyf4OxMsLodNCmGXtV26Ka
 x7UYrcnQNONH2rb3efswv/UATS1dxaMUIOihvXJEKnj1uEf5DxeSI4xL2ci6l9AFKbwIQrAAAA
 A==
X-Change-ID: 20261218-b4-mtk-hdmi-phy-bias-6a0d85f9459d
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840653; l=1885;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=G3Gs92+/1TlR3PBMGTNDxbMAtOlg9A+9eyvnwfYnDjk=;
 b=SreJQoUVEBMWsMzf90Y5z8LRYccg8gvplxSCaGEwyH3OZQWf4kXpUxwrycokl2VjgaOJGC4Vk
 XOXzyRP0/O1B1rCr0miyOxuqKZevgE3952Cl7/cCr8wC6ERL58lHn7Z
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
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
Reply-To: emcp@enser.io
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Erik Peterson <emcp@enser.io>

The binding lists mediatek,ibias and mediatek,ibias_up as optional, with
defaults, but the driver fails to probe without them. Use the defaults.

Prepared with help from an AI coding assistant.

Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
further MT8135 patches that are not posted yet. The kernel was started by
kexec from the vendor 3.10 kernel; a cold boot was not tested. The
PHY now probes without the two properties. HDMI output was not tested with
a display.
---
 drivers/phy/mediatek/phy-mtk-hdmi.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/mediatek/phy-mtk-hdmi.c b/drivers/phy/mediatek/phy-mtk-hdmi.c
index d063fc787c28..a5034e96d04c 100644
--- a/drivers/phy/mediatek/phy-mtk-hdmi.c
+++ b/drivers/phy/mediatek/phy-mtk-hdmi.c
@@ -142,14 +142,17 @@ static int mtk_hdmi_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(hdmi_phy->pll),
 				    "Failed to register PLL\n");
 
+	/* Both are optional; these are the defaults in the binding */
+	hdmi_phy->ibias = 0xa;
 	ret = of_property_read_u32(dev->of_node, "mediatek,ibias",
 				   &hdmi_phy->ibias);
-	if (ret < 0)
+	if (ret < 0 && ret != -EINVAL)
 		return dev_err_probe(dev, ret, "Failed to get ibias\n");
 
+	hdmi_phy->ibias_up = 0x1c;
 	ret = of_property_read_u32(dev->of_node, "mediatek,ibias_up",
 				   &hdmi_phy->ibias_up);
-	if (ret < 0)
+	if (ret < 0 && ret != -EINVAL)
 		return dev_err_probe(dev, ret, "Failed to get ibias_up\n");
 
 	dev_info(dev, "Using default TX DRV impedance: 4.2k/36\n");

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-mtk-hdmi-phy-bias-6a0d85f9459d

Best regards,
--  
Erik Peterson <emcp@enser.io>



