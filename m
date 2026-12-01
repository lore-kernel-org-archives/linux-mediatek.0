Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E65C606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 07:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1a6qrvzZ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=X4qT0JxM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mRi0+7SWnLBDNSUWyXrf/Kx0g/IYyBzkLPFV+PL/vXM=; b=1a6qrvzZjvTysg/HeXMh0GLuSh
	qtDK0gzxDc0WwozLjeOh4EnkIoBiMzQ3lgLBuUQyOS5upPN3wrJlLK4dVe1UZw+XViALAF70tl5Ib
	eh5RYPh9yqI7UEWFIGchcYPecdZ/mPHG+8dVtGz7DZu5NTmudzSTbAusiKO0mT3uZuYaCIyHDWhYN
	1/ij6HYPR7QINpPH76RspXdme6Enfu998uJB3LgLGNbKBqdCigKzASMxzX96gXxvk/TtpvXa4wJdE
	gWnaRF3tuuaa4+B6Qc0E/f0CsAY7Y3voFXEdtbNIgOiUXKBscJSxm7qt5r8d2VnxQIp9Mg2He2k0M
	1j2yDY9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIg3-00000006wxm-44AG;
	Tue, 01 Dec 2026 07:53:27 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIfw-00000006wx7-0qns;
	Tue, 01 Dec 2026 07:53:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796111595;
	bh=iYvsnSz6mm0BjHCY2H7Minradpeb54X02jxYlY4Co5s=;
	h=From:Date:Subject:To:Cc:From;
	b=X4qT0JxMEkUu/GJ3mO54oBlDr8rG8SvTPqznjBSaDvKUk5/u9Sl4KBQVaXNjxqDrZ
	 PTqo8tpg46JaQYJ68lC+DKiaMr3MHWSg+yYkF3ypl8NYSEfcrP95KQEL0kKqlXELTz
	 JUIE5e1LphJSCzssIufbzc8SGiCSX3qTdhMgxqFxgDHh6GFwR+YnVxZoxFiuaMf74k
	 DDrpSGJQj/SBh0w4bcVdajB511Cs4gpH70txSTnAZvX3VI035gv9hqK6zox9QMt0yE
	 BhWlXTn7KFKj5th9PLd1qy7pcwwP8ArfYdxCjg0T51Zm88F28tVI9BfD7p6vzilmE0
	 ROAETlF5BpAPw==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5FDED17E0390;
	Tue, 01 Dec 2026 08:53:14 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Tue, 01 Dec 2026 08:53:01 +0100
Subject: [PATCH] dt-bindings: phy: mediatek,xsphy: Add support for MT8189
 SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-mt8189-dt-bindings-xsphy-v1-1-e56506d0ab47@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWNQQ6DIBBFr0Jm3UkA09Z6lcaFwKizAC1gQ2O8e
 0lNl+8n/70dEkWmBJ3YIdKbEy+hgroIsPMQJkJ2lUFLfVOqkehzq9oHuoyGg+MwJSxpnT/oDI1
 WXaXT9wbqfY00cvmpn/3JkV5bLeRzBDMkQrt4z7kTgUrGfwX64/gC0PYifpsAAAA=
X-Change-ID: 20261130-mt8189-dt-bindings-xsphy-dbefc150d273
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: kernel@collabora.com, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796111594; l=950;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=iYvsnSz6mm0BjHCY2H7Minradpeb54X02jxYlY4Co5s=;
 b=r4HhEzRGa2YAJQuKytD8jfcbY5E8TxLxUq7nVgbi/91xYRPg1nekM0wRVV7q3vCf8A7Y6L8Bg
 0zgphScrnYkBk/RJSrtJctnJiXPtwM4GQzhv3w3223vKxeaRrPtoBkw
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_235320_407756_8AFABC17 
X-CRM114-Status: UNSURE (   6.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible for XS-PHY IP found on MT8189 SoC

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
index c00115edf7ab..e779e21a725b 100644
--- a/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
+++ b/Documentation/devicetree/bindings/phy/mediatek,xsphy.yaml
@@ -50,6 +50,7 @@ properties:
           - mediatek,mt3611-xsphy
           - mediatek,mt3612-xsphy
           - mediatek,mt7988-xsphy
+          - mediatek,mt8189-xsphy
       - const: mediatek,xsphy
 
   reg:

---
base-commit: c38c0dcbcf0d701aa9775b6cdfeb219050efde8c
change-id: 20261130-mt8189-dt-bindings-xsphy-dbefc150d273

Best regards,
-- 
Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>


