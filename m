Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F84606A33B
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 12:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=avAeoyqj;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=IY1RK+Xx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NObmVSQjER/DzhGNqgHBjmO99WTmLh2gQKVROLulpR4=; b=avAeoyqjzU/WcC
	YFLLVxFtb0zWHh53samIvV67CiZp3nV1rRoyJMse4LwKnz/P0rpWMvF5Flf6CrLbEveYVXYR0yetX
	arlThcDiL7chDMGjoAiTxlzTJjNuqpoig66yHJw4bKpymox48TwzRnemN//iCDShurSj4t+qS51ZY
	HUyIkXiGLUIea/8/qpFDLPiRigyvkaYSkK5+/XOAVfk8itFyLqpBFVda4xFvFOA1awLF/+j083AYN
	QYQVuZd4zS+f3OywZEYfZLskkMi2s7BW41PsBW3IzM1fjEXMZ5MHljFf4xhKbTA2TJCLQsZYV294t
	dgCai0xPt9z4wkONI0KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjry-0000000BWqi-0ObG;
	Wed, 02 Dec 2026 12:55:34 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjrv-0000000BWog-0AzM;
	Wed, 02 Dec 2026 12:55:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796216128;
	bh=A6YJ8rC/cpYuqsSoGbk+F8ZxC7EhSFA2JaYpKlfvNbk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=IY1RK+XxX4M6qARvgHJPYgv50pkDkFLWk9C/PowLlRZQlLCAHrZlLCe/RAmK2SOZa
	 eHr3AgwEPNNOKinrpcRYusXsJOJl0OiR6S35aZ16+Xu0Elm1PYtise64Yl1xFHKtSN
	 aLxIrvUT8mlHl69jEf9ggxOs3j5/3813Tiz/aUQkgKRm/R3anTKrN64Y0LKlQgSZTt
	 /rYDVV75/yXnk/hsz3dRpPhT5ZmknA7wm5lb86piFJbiRnMUdev2QaIq9gCzxX1H8n
	 4LgxlnaP/HmvpaIfx70ztwJVSuOLU1NG2SBcTjykU+IiyP7EfjMdEsTgzyxVlFakIw
	 PQhC5eIAHjh1A==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 531EF17E03C7;
	Wed, 02 Dec 2026 13:55:27 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Wed, 02 Dec 2026 13:55:06 +0100
Subject: [PATCH 1/3] dt-bindings: usb: mtu3: Add support for MT8189 SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-mt8189-add-usb-support-v1-1-5749ab20ec84@collabora.com>
References: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
In-Reply-To: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796216126; l=1453;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=A6YJ8rC/cpYuqsSoGbk+F8ZxC7EhSFA2JaYpKlfvNbk=;
 b=ryN0bkcRjJnL6W+dLcOSjC8q8BcVd2wRGlHPGzhpn9v+edrjHvdooJqt4Zfg4+SnTAbQXAGvL
 RClvERSzGW6D3OL/UG2kqV7Aue5az0ey7NfhFgUSuyH2gcSokYSc7S0
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_045531_245013_0C8FB2B1 
X-CRM114-Status: GOOD (  10.59  )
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

Of the five USB controllers present on the MediaTek MT8189 SoC, only
one (0) is behind the Mediatek USB3 DRD Controller (MTU3).

Add compatible and wakeup control for it on MT8189 SoC.

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index bfcf13acede0..69c060566e7f 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -27,6 +27,7 @@ properties:
           - mediatek,mt8183-mtu3
           - mediatek,mt8186-mtu3
           - mediatek,mt8188-mtu3
+          - mediatek,mt8189-mtu3
           - mediatek,mt8192-mtu3
           - mediatek,mt8195-mtu3
           - mediatek,mt8196-mtu3
@@ -206,7 +207,8 @@ properties:
             107 - used by mt8196, IP0, specific 1.07;
             108 - used by mt8196, IP1, specific 1.08;
             109 - used by mt8196, IP2, specific 1.09;
-            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
+            110 - used by mt8189, IP4, specific 1.10;
+            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109, 110]
 
   mediatek,u3p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.56.1


