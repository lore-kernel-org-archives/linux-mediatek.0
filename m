Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C877F606A32C
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 19:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h9eXiE4G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wkc6c7OB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FaqpwcrzHXivTyKqI6sJkdr6nNZgVGkKT1vqdw5fSRg=; b=h9eXiE4GTUIBI3mJiK+Y3xISu2
	DXtow6msHvFFThTGRE6MYeSqCdryCG+MPyLAs/M0O6dlhWr/E27Yqf/dFz65i9VIdG9984J9T5LQc
	ej/k/ieb9q/B/svJ3oDg7iKDC5Gk/f8V9zPyLdYsGOCEmXDvD+XJfkQMBxlK+K82Zc1+Vlmlup7EQ
	uScaOH9Dy2DwU4x+qMczB3j7TZanSBydfj1NBob/7Ks8wIcVdVtZPgs3VgzE2q0k/TT2lIlXfmL6I
	7Fy0vV7dWuofAufJxU9iMOoEafOvzLpS19XVozKa1uafZk4tiJycxNqpx8D9vMpp5bPUbD1iIL4yq
	uFjcP4bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYplj-0000000CblY-1iTz;
	Wed, 02 Dec 2026 19:13:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYplg-0000000CbjB-3Hfp;
	Wed, 02 Dec 2026 19:13:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C71161808;
	Wed,  2 Dec 2026 19:13:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796238807;
	b=Bt2Arl7/ugxX5D9sqZ3RGJZCNY+Q1jPp9XvsxLKqH7cwhH6rYYiegoTpWSZi8QFdf6w6
	 ip/zHNgOSrt4VTo7wB1x/LxrwWOHwdkCVsZMirvxIjv3IYVeHL8AwOvrE7Zvn+xpdMTlN
	 EW0J4D9bWbgffecTurwsEdV+Q3HISYPVMISBH8KSTnoUuph7Qs5UV5ecp7c9QWLLJAvEw
	 pJzxf699TY+7rHrlqit+mf7dRUIVaCwvvzyQtUtaAWEOOdtrYfSezY5JFQSOqAW2TbKRV
	 bMrjJVUXyfwupQJ3g3s0geJkJmMWwp3aGULp4tr2UW6Dbj4JsEec6Ld0SdCXnHa3/qA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796238807;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FaqpwcrzHXivTyKqI6sJkdr6nNZgVGkKT1vqdw5fSRg=;
	b=yOaBwl1Pb6h576ziLBDwGaUK7MlGhiyPu3NhHKwLocp5ulmukje1Qst5CEb0bpkwGLS9
	 uG6mC4a0R+myQvH4wZalFGH5crQiWs9EH+63G75a9KTM+TdZoPRW1txGl/W3IBVsXCO9H
	 /n5Wj+WhIEV7apF/ybBaI3evAgA2aDsdEuiJDYq0cCEj7bhGEZyUagFWCZTIueuOe/BMr
	 Ow0Sf5XorBC95QjvoSIpPum5rEQnIZpd7+mfXRyxYDHeoqklDMQKQQatSCsMxDqrVZNJk
	 mtzHT/Mvo0M6hkO3iMepGdl8wAwXSDcUVZxtHw+/QM9VXBr9WuTuq3ZPlFCLjdSPTYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 390041F000C1;
	Wed,  2 Dec 2026 19:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238807;
	bh=FaqpwcrzHXivTyKqI6sJkdr6nNZgVGkKT1vqdw5fSRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wkc6c7OBFpTT97PhqZp4PvTi7TkFirurW9LUh4UHzDq7rq8MxOtx4ES4yZEc6FAkt
	 9qoXIaSMa5glxj8mkPBUT/792cL1wcDPm9hniT4SbMcUsjzMqBC8uYmCPXhbj6Xa0c
	 ugLHW/rZk78uDuB9BUn1qsDxBZVYmVMrARoZqpH74WDI/XqCkZhnD/W9LoiLWWK4Jc
	 rQRe/1HcSt3ODkzHCL7MqwJfI+jlyBOSAVt2EHPjIdDA2DuUIXY5IiHN+3vzOYHfod
	 oVOdfisJxrF/TuYv3ixw9I2AmimRB3DLGq3MHbWI+vLC6pvQFNF4PAuxqid3aQJt3l
	 tJvXLLUk1JkCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B5A654F5F6;
	Wed,  2 Dec 2026 19:13:21 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Wed, 02 Dec 2026 19:13:07 +0000
Subject: [PATCH 1/2] dt-bindings: mmc: mtk-sd: Add MT6797 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mt6797-msdc-support-v1-1-1e78263a95c2@protonmail.ch>
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
In-Reply-To: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
To: Chaotian Jing <chaotian.jing@mediatek.com>, 
 Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Wenbin Mei <wenbin.mei@mediatek.com>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796238801; l=1049;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=osRt5MXHfbxeioozgNqs3o9Ne4QtnVw9+wtYB5bzJgo=;
 b=zbt9eHQaL9VEYtXM/YCMHbZWEdWWFW14/TB5sXs1+VyDP8f42eCyQvVikizKodKlINu24utb7
 2fQYkM0DDAIASruKdk/TWt/uPzaJO74Zpl9/GlPr6ZG+7HVmBOyOi0H
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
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
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Grisdale <bengris32@protonmail.ch>

Add a new compatible string for MSDC on the MT6797 SoC.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/mmc/mtk-sd.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
index 704d59360bcb..f2687a1f4812 100644
--- a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
+++ b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
@@ -19,6 +19,7 @@ properties:
           - mediatek,mt2712-mmc
           - mediatek,mt6779-mmc
           - mediatek,mt6795-mmc
+          - mediatek,mt6797-mmc
           - mediatek,mt7620-mmc
           - mediatek,mt7622-mmc
           - mediatek,mt7986-mmc
@@ -187,6 +188,7 @@ allOf:
             - mediatek,mt2701-mmc
             - mediatek,mt6779-mmc
             - mediatek,mt6795-mmc
+            - mediatek,mt6797-mmc
             - mediatek,mt7620-mmc
             - mediatek,mt7622-mmc
             - mediatek,mt7623-mmc

-- 
2.56.0



