Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487E5606A338
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1MpuQxMo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZppuBkHX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HApQJK9D088gz3RyePcGIkkqk72oOE1QxlvN5iWVA/o=; b=1MpuQxMosc4hgI/PF+yTS1B5BP
	6kyNQXgHNzU7yB/8Vgwf3C4l0xruSE7q7Ry6hJxRQPnTvzBrjHLHOWKOW7qFV4/3VLpPJURAwlYGI
	KgxFN6efD5ax9opxM5eZW8lyWuic9dVChsPkqyUC3TTMRp1j64QoIkmeodIANLUaCV/OyF8P3gyTX
	tdwVuaLUaFk6cjFVs95Oru9d7ZJgY1wxggRnxEhKz1noCw067Kc7WfGvyQvfAzJqSMRhv6rvpAtiM
	mxNN8P++eRK+Zt0I5smZjHGytPAMDC5/EUEKi+NYWi0hZGwT+64rUOkBif5h9vDB71E0oDOMuzQVU
	JL2dwlMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf48-00000004E51-1eVC;
	Sun, 13 Dec 2026 08:36:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1y-00000004Asp-3GHb;
	Sun, 13 Dec 2026 08:34:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7FD204442C;
	Sun, 13 Dec 2026 08:34:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150846;
	b=ReQetZMVUPvpWdYhpMP4dnRvX2VMK/pWgjcEjNlGlbYBDoiH4zvgKrd+42+j4sl8J+7Y
	 E0ztH1pfK8n/eQTvz08ymvYTQ0zqxfm4iL0e6a2rI2vm7/U1f2dhmZ2SuopFXCnVNinFm
	 25DrgPVDCK22r+uA15Iu2gdMmtQp40h9rieXYib2NME/ejbG5ZrxfRuCJrMdKzreTyBLs
	 pwJD75KTgfKUo4/Igtiy+N/LSlaXPPdKr4hkxAp4jYwCNQ+FWbultrxoDB9Cpecp+uGXl
	 6DDQKnsT5VFDbbmMsA2hR7x3rpIFaVajf3wHqAAEWeto4zZtnDsHGFvNvcLoadQ1X2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HApQJK9D088gz3RyePcGIkkqk72oOE1QxlvN5iWVA/o=;
	b=XViPh/roZD7s5qWdJWM00cyw1bL19P1B3Ivvy4YIqwaZ4fUVXVoc+cdhhX1kLTQvEhh+
	 dDefbJ5JvWNbuGw+FlJxNlk5iwo5lThGGAvWc0ttWOH3Tpj0YmyxwvH9AHsiYy6NYzmNl
	 01/A89wKT/m4ioRpSE6OvHsLJaNvPC4LfPkh/sICHeSb1DshYA6dwyXTZ4Y04OdM7XxSN
	 7yFGrT9yLTKof31J34AUv2BXWSahs+Q2RisdL9JQoaxesMdY9PjE78oOxOTUsfOIFJ54v
	 8qKE8GplVPK9ga8IR3tPKVpMavXeXOPYDLzY5qXF6bpPgEziP5VIDJ+5fX0zVFV3Glg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A4A61F0156A;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150846;
	bh=HApQJK9D088gz3RyePcGIkkqk72oOE1QxlvN5iWVA/o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZppuBkHXRjGmZRBnFu6gIVZFaZZ1GbwAimX/pWIQ/SKxGGFGta3Syhk6C7Plg1Jv2
	 /qNT3vN3qF4PdB+dHaXqlwM4oMm3RhYuKfwpJvJOLDEmbhe7sPO4nKHvkRjtVUD5LM
	 U4cLaLkD5euNTxHjdEypFR2MA6hlGta54CSjQux/ks/l2NRDwoeQeuMZ8spkNRi+aT
	 CMhTEBMM5S/t0vZklpBSX8GP0VMFKcRJ6rvTq572pG+MgqTfPETDZ0oV/vIGsZJxGE
	 Sx3YbogbgHO3a7FY7/XtrlYiEWTOVUPAqtSs+XXGqmRgcrTDw7CnOpYLPq8bBZ0aYB
	 WgpZJF+UwF+Kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D36AA53317;
	Sun, 13 Dec 2026 08:34:04 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:04 +0530
Subject: [PATCH 2/7] dt-bindings: usb: mediatek,mtu3: Add
 mediatek,force-vbus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-usb-v1-2-6760cea7bdb0@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150842; l=1268;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=QVDjx06RkbByClpGMqUJjV5DPzu++eV5grVL7/YPONQ=;
 b=AO78FopS0++1z6AJGW4cr5SFQYjBbw/2h/4681gw9+67xPjc9O4khPdZDmlM1SMm7aW7q+SyA
 tE3LUTQEjS7Az0/LdvOVCjUGtmk54B3K98ZCj1EOQVhDa5C7+e3/MdJ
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

On some boards VBUS isn't wired to the controller: it is sensed by a
PMIC or a charger instead, and the Type-C port controller reports the
attachment through the USB role switch. The controller then has to be
told that VBUS is valid when it works as a device.

Add a property for such boards.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index a2e2f427e228..6c0f48329e23 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -214,6 +214,11 @@ properties:
     description: The mask to disable u3ports, bit0 for u3port0,
       bit1 for u3port1, ... etc
 
+  mediatek,force-vbus:
+    type: boolean
+    description: VBUS is not wired to the controller (it is sensed by a PMIC
+      or charger instead), so force it valid when working as a device.
+
   mediatek,u2p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32
     description: The mask to disable u2ports, bit0 for u2port0,

-- 
2.56.1



