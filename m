Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23572606E406
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dMLdqcCc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+vSC+qa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Rvh831ImJkdXQ+AowGQayFV4kMbsB2xzGRLc7YGWVgM=; b=dMLdqcCcmzoTFfp0zUUdqgBqJD
	bJnWvb86uwblIWVjJ18f1hsDYnTFx935HtPkAS5tJSrSvwpImmfInW/lINgH1OIOOrgxYrNNjWMj8
	E3ZB1G4ZnXdfGt3+aYcoEQCu8Qk18yBv7EXYhTOHl9hkoubEhobgWfbxjrzTNPUaKmpYT0dufi8Pd
	r4rL3StUFjp1ldGuJsIUlGq4/6I9K9wQ3tI7mUiiMbzvygZdNZcfjnTu4B1HF2/uOKidnLJXJFisV
	d6x2FBtXRXvg1sfn4EUSpLkHoJJ4lo8caIKvAT5E6W2EGTS++Or7rddkmfZ7KYGMjzAdDG2xrEdl3
	fP/Sh6vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1e-00000004AVN-2Ppb;
	Sun, 13 Dec 2026 08:33:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1J-000000049lf-2Sjy;
	Sun, 13 Dec 2026 08:33:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 37865448D2;
	Sun, 13 Dec 2026 08:33:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150805;
	b=CSBA341IXu4S8h7Z+vVPQtQndW0ErzkxXDmkCcGgHFHERx5y23wJDN8q29sD8zwRyEiI
	 YZyAgHPZGIMuIWRtZLDmM9U0Rq5vlJoGxP2xg6GmBytKRoS6G4ugrf09HHPy2ErT6+FJ9
	 Vu8y4RB+dRpONMr40FsMpc+xLVyUsvtjIaXmWqP1vsgB2593x2SUiYHc6utnm0/Ud4AR6
	 vFo4OoEjPO16FMYHeE3pVbkMDAIixmpHjnHotGfKDUo7N2QYBTGDxtFpSa0ZoblImHlXr
	 oYpv67erzbEXwoAWFBzcf3ma3spVIHWKKHqnQ94I5eXr0qRMjOYXHVnI6d/DFVjEBiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150805;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rvh831ImJkdXQ+AowGQayFV4kMbsB2xzGRLc7YGWVgM=;
	b=xTVmuJQoZos6TpSdkFovWDnl2yscMK14HIJq3rBCIkVHBJUklhleKfV4rEq54wqXXOIE
	 BFDjmqXpT6KeZTNXZ+BM/tam9DtkOT4avmLTcJBqAqW91obYtGtyhEdFD1XtRjaoIEDkt
	 xoxF1uue1r/fbkiuhk6AmAEOMX6a/Xn/Aqt/O17gosXZkglcmmxZkIs6Vi24uj4/GJhoJ
	 BDHfJiW5UPwbwJYS638IXOEEeFo1PvaM9QJuQ1xXRY+FyPoFLEqaMoPXiZRVUvqL9loJU
	 ygWJjHIIf5CRk0gIPFld2KDfnL2Jp0eUoEsgsWMATWirit5VOD+/wGmlSb1rX6cUxqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 887791F01566;
	Sun, 13 Dec 2026 08:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150805;
	bh=Rvh831ImJkdXQ+AowGQayFV4kMbsB2xzGRLc7YGWVgM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=h+vSC+qa4lmGiVvavWwqUdG1L7y0gr4vncStbXKQ4e2xbAJG41zGQf4OhUoHqItVB
	 Dmg6zhqn+D7dUHroro9BmjLE2AgTYd1u/VEJxA1zozhHOvjCYzGupyrQPQmnA6Seqc
	 ZSdTJMNQqDw5+SenvskBC2XwaVORFUST0lQH/aSrKt98/F1OBy5Vybpu+Y1Ma2/CTu
	 299KXC9jdjEjQUf3+SpfYyCwxl23R8WdldsZNqVEzTDP07JT23lPOxcsXXkTwX000f
	 wziJTkWb1SVBH9AYVwBX5odBNurPrVr4uDoO5gWh4Rk+myouKLYvOdMfUQ6QzvdC9C
	 EeLysNhcbjsiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 152CB53245;
	Sun, 13 Dec 2026 08:33:24 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:24 +0530
Subject: [PATCH] dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXRIY24ilioDsYC6SAS6d21L
 F/y8x8Q8kwCTfaAp4uFtzVC5xkMc79OpNhFAxZoNOpS9SlXsrMig6Qr45zFGmK/exr5/l5t91t
 Ou9BwpAGE8ALoJ6dGbQAAAA==
X-Change-ID: 20261213-aries-spi-e62e146ddb28
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Leilk Liu <leilk.liu@mediatek.com>
Cc: linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150803; l=1018;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=s7cWyXdoSDe0L7NC7RPX38GzWjQEXigVe9lIireqquU=;
 b=8pZrgthprz43Ra6L6p/JH/4NiDYgG6jaYtNmx14DnqCrhxuu8wzVKjYDNbgLhjHoW2ZpBin90
 pT1/NVMRKL4C4yFUnHhHReUH6j1/4X00Y5LkgALNovwTnEqs/b45KHI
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

The MT6983 (Dimensity 9000) SPI controllers are compatible with the
MT6991 ones.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml b/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
index 34e83374527c..1dd52db7246a 100644
--- a/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
+++ b/Documentation/devicetree/bindings/spi/mediatek,spi-mt65xx.yaml
@@ -41,6 +41,7 @@ properties:
           - const: mediatek,spi-ipm
       - items:
           - enum:
+              - mediatek,mt6983-spi
               - mediatek,mt8189-spi
               - mediatek,mt8196-spi
           - const: mediatek,mt6991-spi

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-spi-e62e146ddb28

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>



