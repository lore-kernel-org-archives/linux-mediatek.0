Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F035606F3BF
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vt5OgF/R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSZ64adg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WA3FuiWYL4GKbN9tjd9XM7aGQMgEubDlO1n2v24wm5s=; b=Vt5OgF/RdL0lVJIbj0jfNWQnRV
	AKjGk8clI2mkPhUR6M1TpnIdtozwG69H0PDnQg96O5R1YmCsfYSUtgTbUOLlwHKDEp1JzAeTMNGuC
	k7hWc6n6STqEDH6STqDmRormHJ68KWfSZVeLZITlQju7uLEaOhGIPt0ysSPrFXTAFSZHU3x2FjtYA
	VNZYlBN9jvxKw9eZoeZ16C16jivmH56fF5AkRrwCRWTiFx/TddjM2e1ATKdyy+j6taPk7t+yN3rVj
	DH1+x5+UijZ4/vj7v37UyIef6x7IyoA89F3cWrLRHNo8b7ax2MwCcCL0Gqc1P1TTTIKOPBcudeQnI
	2OFFzHkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmn2-00000005MLf-1bPH;
	Sun, 13 Dec 2026 16:51:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmg-00000005Laa-2SRI;
	Sun, 13 Dec 2026 16:50:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E829448D2;
	Sun, 13 Dec 2026 16:50:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180650;
	b=2gk8kMFpyjVCnyC17GQ8mY/3KrREkkd5Zlc+kXCLOp7o6I/bcxoGZ8T0zCgEl3Wk6P3u
	 LUVEPzPxcFt7yiygGDgbmhQexmIuDidoBrrYBQYt5L9B+4F4XX1V5Bkfh2XY5S8S7j6Xf
	 Tco6w/O7j1muu51uzg8S4HeG8EslQ/qfZmNdqPGGEGJjfrTqa5+pcrLgpb7XxpXFXPCSS
	 MXHxkGbgi/h5WDUdYMU1z0rExEJL+QZTMa1RY8MpmNhIWPnodahYFPDkWUg202gNu0CaR
	 LjqEYzdHxP9bziMicVRfbpvCcoVJN6tAoqI0jn+33Vo3kAMY/Dk1MAVHhpEXunQfOmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WA3FuiWYL4GKbN9tjd9XM7aGQMgEubDlO1n2v24wm5s=;
	b=0FxTlyrd2UXGUh5iZsSfhg6o7z1C/x9aN81itAXiwq3cwHCahtzuBUcam7+EnrTFmhQv
	 SmWVp98RbL3ECKRopeZaV0x7OS+YBSQD2/4SAZbdTHemw09xprOUIgiucuR0eVfVa7nnI
	 wljGuQE+bRnWGYjWcXOrss9XNHB+Y0Vl751XdLp6y3rfKqI/oKZGapwSwDwrq3JH+zOAl
	 R1UxjstVDnGUIkWkuFrkTHnpWh3zdFJKxbTawa8AGPJEWTgkHgyv8fdUP3M0/7GP0S+x4
	 NVS+DZYmOShY4G039ayhuMZz1NKe0xqTOT8+6TLI2s0etNJ1FZ9H5DLUe1deFJcLB1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F1421F01570;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180650;
	bh=WA3FuiWYL4GKbN9tjd9XM7aGQMgEubDlO1n2v24wm5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DSZ64adg07UUURWjMaCy509XJw5nuG7HmTo5xMacUMFs9wP8JR993pS3jdlrEloPY
	 F4A+UtzffVMX2JpLPhZ93f4aQYn+cmb1FbJa6eE/IVbVHmohya6MYlbWMJD4bGXiNo
	 xTEa11Q/ouwNszWlgLMNyUJtPeqqQvZ4koj5mKA0PFmjer6pyZibAxgKBfNJX5aKwO
	 tyibnvbixEXwVUyyCi5vRoZ4esj1jjkMBhxDmYZWJScyKFz+SfBV+KRPKvmk5BwKYd
	 NxmQJGXrHKGhS0c8ZhiNlcjZd1mP7blklQsXyesbBPOL1hHpyEDtWDn4oJP2gMP7We
	 mashNP8f/JH2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4421535BD;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:49 +0530
Subject: [PATCH v2 3/5] dt-bindings: phy: mediatek,xsphy: Add
 mediatek,force-vbus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-usb-v2-3-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
In-Reply-To: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180646; l=1516;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Rmd022Xk2HWoaQbgIEwEAvYFv86NnRY1POHmg9Odv9Q=;
 b=acVlwEWzUqjZbpbpQFyGPdHSKqHLperxrfocFQGFcWRJUdLc2pDikMPfDRnw1xCsMgcaPPNQd
 O+iN9FLvOgbAycZa8PI+P+J226IcilQnxLRmSIxmJDJsHX+msQQtYbT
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

The VBUS and ID inputs of a USB2 port aren't always wired: on the
OnePlus Pad (MT6983), VBUS is only sensed by the MT6375 PMIC, whose
Type-C port controller reports the attachment through the USB role
switch, and ID isn't connected at all. The session signals of the port
then have to come from the mode the PHY is set to.

Add a property for such ports. Whether the inputs are wired depends on
the board, as the SoC still has VBUSVALID and IDDIG pin functions.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
index 439015c4e854..d49011a8dc69 100644
--- a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
+++ b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
@@ -114,6 +114,13 @@ patternProperties:
           eUSB2 repeater PHY connected between this port and the USB connector.
         maxItems: 1
 
+      mediatek,force-vbus:
+        type: boolean
+        description:
+          The VBUS and ID inputs of the U2 port aren't wired, VBUS is sensed
+          by a PMIC or charger instead. The session signals then follow the
+          mode the PHY is set to.
+
       # The following optional vendor properties are only for debug or HQA test
       mediatek,eye-src:
         description:

-- 
2.56.1



