Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A9B60A2615
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AEVuwXQ8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRCVMoHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=; b=AEVuwXQ8urZ5iplAtN8SS3IZtu
	0JEpG4frhImZvuTTWg88wEYrF0KeZVpTlqsyft2jOAr98IVfoa8nk8QQTfLk65y3lwm+JCF4ajGW2
	q1/f4KYQ9phKiZktH5p9he0wQ4vKDqOAE97Y/yDl74hA42yAAUP3Yczr6qkhxsUcSoBetb+NSfahN
	1w25hArTfpyBvJLzalrTOTNX8ub5HJxsCp6cCUOj7YvQ2q4K4zAsziLMUPdj4+tp9M5iSadAxGXiZ
	PvXOuTP1XF1GyYFEIYaqEEalTfdCErGUKDMBGzsu/n7yXEBYQKL1+uLBNsvxaclohPJ8fRkSGcBXC
	RxeI05IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmn2-00000005MMH-37BK;
	Sun, 13 Dec 2026 16:51:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmg-00000005LZm-1IZI;
	Sun, 13 Dec 2026 16:50:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5A5160DF8;
	Sun, 13 Dec 2026 16:50:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180649;
	b=eLmX214rFoYaTm5mQ55hhsy9msleZMh3RqwOUi2UXMC4B5TpmhkeCeQonzZe1caaAA1W
	 S+2LhzSUYTRH+hfyVRv5p3O8W1F4n1rWfunHXW+D4eeyxmCLwlUHEUuwB7Wqs5txc0jA9
	 URc0C17HAQGZ1DM6B6wVhEM63oyeBWq9IBlchh45blO13fmCeqqoyupaDa6saPRZmQDwo
	 TKXmHuO4avFQoHXewP6sueWNZul0rMa9sznX9eo+nT/d/rsheQUGFnzDLaO/vOPvyDu2Q
	 IddW13N8BqTbKUG4VkjENVcvMIx+V+BANmAWAC71Kjnul4skxSyduS5eW02t9xfYbtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=;
	b=wMXGXK10LjHTBTIX9lEJmdWMKAd6Hcmj6h2QuwjStIMRiVsjrGCymYz+4qqQf2BaFZu3
	 DRG0H56y0Bjm+ePFhfk/VRoKoqK730CXIS5J+beuw8AJFXLcUT78jfcMp9qDfw60gYzkK
	 769bQsx8q/gbMU2yP1RxtZj1rdlCqt70Qn8KAFUm1kehUu3uHqlePWkrCQl6X0TtSyuvW
	 JyFrAWoS+J4qZpY6hIIGoOlA2U1c0ebTSr34625OZJ+adBoKOnYDuTr5Uu6Ime7zbQDl8
	 M5a7hUVCGQ/TfMvpl0LPnmywBpORzokbpyJMMDBUsBXhHmSes5ALqhceHpUST9bJyZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E14621F01567;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180649;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YRCVMoHDjNaAIOXmixdGTVUkByWK73aEoQWh6RPZ6+dbW+KnMEHyjo3fom96I+pDR
	 XG55q24k7oAs7zeu2NJgdbKMANV05EBIRCB2NSZ02XLHeyJW/6jIFXYgr+5Tq9dT3I
	 UKT9PORvpE1gAP4Kyf5eZZMuiqXZt6dt15SKarK34q/shPzRxjz4Dd0GPYqDp+eqN6
	 yVYqITyqXW0EJ20+eP5l9S9lbgbLG0h3HTi4EwbYhyPlpkZAEtHOUBlCKDLWv5Uo9c
	 azSFcALa0u+oD6+FBqBj9pYtd120a9ZdHM6XLnFniC4OjbuplW07VH0lNWItLYFWFJ
	 6TYdOa0BIIOHA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70CDB535B0;
	Sun, 13 Dec 2026 16:50:48 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:47 +0530
Subject: [PATCH v2 1/5] dt-bindings: usb: mediatek: Add MT6983 xHCI and
 MTU3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-usb-v2-1-0ed499698d2f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180646; l=1513;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=H6clEg9XG42N1NK3gOqAccC3gh3Z7aVdJ9JyR39g09g=;
 b=vGIKYMvgOqXOEl4Lc0Z8HqrLsy8cvZ3C3Z0IELJEdGmZ10jd7N8hLqxQA9OFeBtuRTIdws6pP
 dV1zW0Ex67/AGk/af2/zx21TP93USohDulssnNkUPmKVAtJGJBriX38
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

Add the compatibles of the MT6983 (Dimensity 9000) USB controller, which
uses the generic MediaTek xHCI and MTU3 fallbacks.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml | 1 +
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
index 231e6f35a986..3a534e1603c2 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
@@ -25,6 +25,7 @@ properties:
       - enum:
           - mediatek,mt2701-xhci
           - mediatek,mt2712-xhci
+          - mediatek,mt6983-xhci
           - mediatek,mt7622-xhci
           - mediatek,mt7623-xhci
           - mediatek,mt7629-xhci
diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index bfcf13acede0..a2e2f427e228 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -23,6 +23,7 @@ properties:
       - enum:
           - mediatek,mt2712-mtu3
           - mediatek,mt6595-mtu3
+          - mediatek,mt6983-mtu3
           - mediatek,mt8173-mtu3
           - mediatek,mt8183-mtu3
           - mediatek,mt8186-mtu3

-- 
2.56.1



