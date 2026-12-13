Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8350606A33F
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pgoL1cPM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsfDI8ai
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bp4jz/NjCGsROM5OpFPqwG6ZSiCnVQfBvDl5vgW6tw4=; b=pgoL1cPMn3enSEvWcadl1s82xA
	prWiaVfHxos78vtyMWCZgsmltVWEie2QvZRC73bPmKaEabFdnegrk3jvZflnPVo70bRRwGCgb+zB3
	LOurMkB4G3IJZ/z+tbM7oWhQm8c8GRBA9AQm8JzIiP2/Cwy/B0tpuTxagw7IjJkdxrjDeZFtOdnCI
	ORUbkbCf8Uc2tf5C7hZydNK0oGreD74o/pZmuyN1t33lV+REvv6XF8zjaOj8xg+T1nF3lwaRjhMsn
	4J1Z/f+m+K2nQxwLcWc4pW+XbAQXukcmi7hbFs2Yef89hi9IlSX9rFbS3k1UO+tTlswoHsYplPAnk
	5/KAHVRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf4B-00000004EBb-1V32;
	Sun, 13 Dec 2026 08:36:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1z-00000004AtO-0QLK;
	Sun, 13 Dec 2026 08:34:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AB91045070;
	Sun, 13 Dec 2026 08:34:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150846;
	b=W6c/9rqZDqN7SdX/8kxqGGaCJCNZ6nKXT7nNVmteF9UBc6MBzsowm1P+fVu7qr5/VGG2
	 mlf5JOQSPJ9aVYUgflWFjCCRGJu7ZbaJ7eEAZrVZXxrxAa4vbslyBSasRdMMg+suIU75b
	 d/gCKi4Ip+YXKsemwuxdk8rM/NAzW3myn6L+Re4zPand1c4DwyH5svqDUY2PtE5ItbM4y
	 5gtqYrgvHjhLVYzqLsPMp+5PH9y/79aYNhl+8p08o9TxDdq9J/uy56oNGVZOo2Rs191dJ
	 gxIXemX8GCvPHsdB8UFy1PUqqYe9kLfixDun4F7fS2TAyaaZbBwXUA6AbzAyxZ4OvHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bp4jz/NjCGsROM5OpFPqwG6ZSiCnVQfBvDl5vgW6tw4=;
	b=ugA14s5bmiSkX3aBeVeZB8O0BBSKLhyVWlkEVm0R6A3Qsgo16NjBT69knpD7mncrXudI
	 Qd+lDeyD6SGS1QBgznABC5joRuV+kDndlvdYOQ+jcR6hrIL6pAnYFQI+PmFvvLVwG37a2
	 D2XZkeVpe8PmtCYURoBi8CqLoADt0wE3+IRQogk9wGLEB4FVV7qMMkSLEczWyB2E5FI41
	 UuvTfqxqyymr6IWxTZVh31WXG6bXJT5j1+ubqveIu60p+WsPMUuphEL6UHPbPkV/17jF5
	 k8vsBC5KYdq+6Jla3f/yxPzW8WOYzMnovHATDf70F+cGn11xmY1G1XBWmYaKveAA/YA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE8C91F01570;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150846;
	bh=bp4jz/NjCGsROM5OpFPqwG6ZSiCnVQfBvDl5vgW6tw4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dsfDI8aiUmhX80Cz7Q7I0zAqu8wsMb3YBd+r9O3KJA5/p7K+b89J+p2H+Q8fMyN0g
	 MvxhZk96vXYkBGS4BN9bDNMKlkp6j24TjC7+T/ByScuh+6Dv2fzSKlNaRe4k6BOpzk
	 40JSZdHEC2TkH4wMkF0oEqoZQBWPxmH5r3VVZJ9pnqg5S4Csx8v4TCpo86x/simC7x
	 momepj9MWVeeQzia1Xn1ZhB8BEqdnU+qKuVnjPtXZhce/qFp8yJY42YZqba2AgldXe
	 jkuJiFTX+WbPbUanPvcYFt27WmB2b3aQ2nZuG4tpinRyTc03BFDR0gIQ351eWwLAA1
	 7NVW9CujS+0ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BE0653325;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:06 +0530
Subject: [PATCH 4/7] phy: mediatek: xsphy: Add a BC1.2 detection submode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-usb-v1-4-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
In-Reply-To: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150842; l=2008;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=1k6T5tMa1cwajjskyu2DsbjpTNKbHWQHy0UzDIvbNfs=;
 b=wO/jQW/YG0enurfKkWyC1yFphVotFTZyZOXElvYURqnT9gExl1yHxzfm/LUdvVrlVH0s25CMc
 uLoTT5AuhYRCCdos+Q7n/CAT9nee0Ak2amyNIi7Fn965zUWkEzWGqvo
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
port, which any other mode setting disables again.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/phy/mediatek/phy-mtk-xsphy.c | 10 ++++++++++
 include/linux/phy/phy.h              |  3 +++
 2 files changed, 13 insertions(+)

diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/phy-mtk-xsphy.c
index 4c2db497a8f8..091d25c89d0d 100644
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
 
@@ -478,6 +487,7 @@ static int mtk_phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 	if (ret)
 		return ret;
 
+	mtk_phy_clear_bits(inst->port_base + XSP_USBPHYACR6, P2A6_RG_BC11_SW_EN);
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



