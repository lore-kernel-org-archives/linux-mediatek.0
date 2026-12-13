Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60237606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ReOEga3X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDW1Ncfp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zl8uVcr6XV9cIGbVbgbqzvOduqs8ZyCkXAmGPBFnkJY=; b=ReOEga3XhavdTWKfLktIOBC9fu
	UTDcDygg9bf6XMZXXGc6SNXELleI7hcoCDqmTjGwigAaFvMmGzfy0Gnd/gBmxZiiOOy5OkTMmFYre
	UHONjIcxLAWlosj+fP3mFU/brL2luTMY2o3NRECfELeS7SaDmQfBYoKU+DiAgjTolhytWUogbXFWj
	7RhMkNaz/kUsLMppgttmrZtiDzQmdpajw3xy/y+UnKQZWQ9vZ1J2Ue10q0VrTfxTHrEmCgzbZx2xj
	JO762U+IeZbqmvguMoc2to0OCI0VLRTVN777a4k06I8IJg74/SDItAyTe73IwOETYhC75pFoJUMCk
	zFnJ6fVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmnh-00000005NN0-3nDO;
	Sun, 13 Dec 2026 16:51:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmms-00000005M29-2F1C;
	Sun, 13 Dec 2026 16:51:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D70BF61DD9;
	Sun, 13 Dec 2026 16:51:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180661;
	b=xuyuYYXPvqaWNzTH+GcgAwVzM28UUdfQZ4LnWOew4DeehTbA0b8xKr3u98vwXWcgCxbV
	 Lu7znQo5UcIObjEyDj5vmVAjgAmaK1LHs77wixlrDT9D64FlKPoYThWhB2xyTVMxJuuSb
	 6ZaA9Mu7qEBYunBn7BZaFBRKiieUlgiUKsOTR5NVDIKZop2wP06jM/IqB3i7kacwTjHCx
	 PiSAP1Z89ZXH1qYbWLgJQ6PL6fbSLpeufZIm9HXbYr1VDfXOhqMRY0X4H4uNLvi/EwSx7
	 YsiGYX8AwU+0zw9WdjSFEoyt6Ei37ukcDSKsCJoKaRgc2ym+57q7khJxYeK++vEP4/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zl8uVcr6XV9cIGbVbgbqzvOduqs8ZyCkXAmGPBFnkJY=;
	b=BAxD5UofoEus38yn4XPRNqvptSzxHwvngAzdhdbG/PjW0SMgBrx25G1gDtsLd2RaR2gZ
	 MNt76eD1+92PSQJg/P9DQwPT3xPPHEr5hESK33n/ZF+AYmjdrF3JplzIqW/dQLQ8meBfL
	 3/r35TvbnomQQR1G0Y1K0V7TdDDjafnd60s5zPyHFDTtGNJmEbNUD1P4rTgWRV0v0SrGR
	 gWq5B3FFxcw+zQibqZ6Vi6h8Myw27xldn2vdXZp2Ru4XR7B6WdFDnD3d/+LDKFFj5v/Vq
	 mNBt84I1aqSR5XdGG1dS5t2Pjwzq2wqCU2czfWsCR1oqXMohbY6s18mxPqphV29gDcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 992F21F01568;
	Sun, 13 Dec 2026 16:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180661;
	bh=zl8uVcr6XV9cIGbVbgbqzvOduqs8ZyCkXAmGPBFnkJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DDW1NcfpJvIbsqDAxPCDrWMcSVwoQdaopFwp4htFhdJbXUAos4fovPvy0z/tQKQGS
	 O2pmUEVe5G3bDg8z7fSKIydJkow0cDdpDDk/32CUAmhq79/62pKpMTEmzzW8Fpr+LE
	 ZnPPSm5vA3YsEBPedjzQi5XyoQzPDKnzdc0ROkIiqh+snjncqK1pDUwcngUGlaSQ34
	 UPniuWTHhP7IXhekIG0twpNvW1bnTTmE0XVvGQQ7WK7h/6poFXFusx/r9EsWhaVWLs
	 FYBVpLiC7qy6EG0lizZErl6OnqP2JE/fH0EJDDjw6NVWFN0g9JSPlhARwD/u6C1CET
	 /asOsJPwdkl1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8F2B535E7;
	Sun, 13 Dec 2026 16:50:56 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:21:00 +0530
Subject: [PATCH v2 09/12] phy: mediatek: xsphy: Add a BC1.2 detection
 submode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-mt6375-v2-9-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=2394;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=083R/TkZUuoI+NB1gFPORXnGv1mXM15QFBIlchxiwiE=;
 b=2sw7OzR1r9CIPiT9V/bjlQN5zQDSjN00C/lW2WaNFoFgNlSklN75LSsoc6wnV7lOvD90Cs50W
 EUZwdpDSUgrDSnleXNqXn3Olj0SEGU7tyNhxIysrZgXKRK124eaq5D0
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

USB charger detection (BC1.2) is done by a detector outside the PHY on
some boards, e.g. in the Type-C port controller of the MediaTek MT6375,
and the USB2 PHY has to hand its D+ and D- lines over to it during the
detection.

Add a PHY_USB_DEVICE_BC12 submode of PHY_MODE_USB_DEVICE for that, and
implement it in the XS-PHY by enabling the BC1.1 switch of the USB2
port. It only routes the lines and leaves the role signals alone. The
lines go back to the transceiver when the PHY is next set to host or
device mode; OTG mode, used while the controller has no role, leaves
them with the detector.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/phy/mediatek/phy-mtk-xsphy.c | 16 ++++++++++++++++
 include/linux/phy/phy.h              |  3 +++
 2 files changed, 19 insertions(+)

diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/phy-mtk-xsphy.c
index 4c2db497a8f8..d9407fdce0e2 100644
--- a/drivers/phy/mediatek/phy-mtk-xsphy.c
+++ b/drivers/phy/mediatek/phy-mtk-xsphy.c
@@ -471,6 +471,15 @@ static int mtk_phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 	struct mtk_xsphy *xsphy = dev_get_drvdata(phy->dev.parent);
 	int ret;
 
+	if (mode == PHY_MODE_USB_DEVICE && submode == PHY_USB_DEVICE_BC12) {
+		if (inst->type != PHY_TYPE_USB2)
+			return -EINVAL;
+
+		mtk_phy_set_bits(inst->port_base + XSP_USBPHYACR6,
+				 P2A6_RG_BC11_SW_EN);
+		return 0;
+	}
+
 	if (inst->type != PHY_TYPE_USB2)
 		return 0;
 
@@ -478,6 +487,13 @@ static int mtk_phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 	if (ret)
 		return ret;
 
+	/*
+	 * D+/D- stay with the BC1.2 detector until a role needs them, without
+	 * one (OTG mode) there is no data path to give them back to.
+	 */
+	if (mode != PHY_MODE_USB_OTG)
+		mtk_phy_clear_bits(inst->port_base + XSP_USBPHYACR6,
+				   P2A6_RG_BC11_SW_EN);
 	u2_phy_instance_set_mode(xsphy, inst, mode);
 
 	return 0;
diff --git a/include/linux/phy/phy.h b/include/linux/phy/phy.h
index 8de60875a481..1c576c4e761d 100644
--- a/include/linux/phy/phy.h
+++ b/include/linux/phy/phy.h
@@ -51,6 +51,9 @@ enum phy_mode {
 	PHY_MODE_TBT,
 };
 
+/* Submode of PHY_MODE_USB_DEVICE that routes D+/D- to the BC1.2 detector. */
+#define PHY_USB_DEVICE_BC12	1
+
 enum phy_media {
 	PHY_MEDIA_DEFAULT,
 	PHY_MEDIA_SR,

-- 
2.56.1



