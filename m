Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01A7606A691
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 15:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WRwh4WYc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WM+qd4sF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+AsC5XMFmBoqV46FwrQIUzrrn4kKXy/S+ospt18Grec=; b=WRwh4WYci2hjN8kZ5ZhNNQ+gbZ
	sqbbYXO7z4XYPXlQp3T4ssfE1zIVFMbbpPJy5uJ65xiuiFr0lCT5IZLgxu44sG9RtMxB6v+A8Tj0r
	sjQaDmdcRRvUhmBOMACtI+bpxODsiTeNapQdZOJFFkK2VWBUF+0cOFLE/1kpWmmFc8IT1d+qNq42L
	onsZ5GOzGU2TuoGwMx21ZUw/x7rCdcSJgdUlZIxlUg3vmDYKGgHSr++LNF5q/RPnha5oBvdYq7kgz
	KlJFVJurvundiGM4FPkyydCJ/0FHEzWFyozsV+g3ZWy35/3WDqgOexuK6jSqdBnxWz7wfsylhh9SF
	vD1NMhhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclT8-00000005DRe-2OTX;
	Sun, 13 Dec 2026 15:26:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclT1-00000005DM1-0cQj;
	Sun, 13 Dec 2026 15:26:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEA8C61402;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797175585;
	b=n9OCTftwOblzA3l1sHl5Cz0vy85mZcv2J0sFf4CpMAv/9KybVghVFYB/cTQxK/vC53Wn
	 jk9p/gga4RdFT2F5xO7SmWKoKjHnaGEVHE5a76hj52BFelFpI645MSsIexq3G+cDY3QE8
	 KSu2eX6LV4i2AEuzrofrOvO2diwmlaDnzXrgHvanVb90KDPOwxJVbtbx8Y1VnTpDcri37
	 HZ7teGB5Nakno2SgRC2uaDFvnHJ20tyqgcKvKphUOOn1QBHSwPMDugLXrwEqthhEeXkun
	 OhD2zq1Uk8TjOyadlkcJUDh6u9+clgjCf2thJy34rAfV+clRSJe2e57fvHC+Ggaqp4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+AsC5XMFmBoqV46FwrQIUzrrn4kKXy/S+ospt18Grec=;
	b=TngdtO1ZwqYqh/2dvejhLQXtEzaiiO4q+8fwfMs28LO+A/V2qsdTvNK9hnGa6QLowGAt
	 d3bkxL/fHIZjBbfLw7vc2ivcNglA9/OKzb4rRiMnzZfmeyw3eYplvLAhZ16QGrntLL2bP
	 Zf+g/5uLOrbh7Mkjla8sRw6JaEjSWIS3/pnsIZkjjTYfLkg5gdJv/9cTWhPmAc2fJpIOk
	 upjs9fY47rX58LfabbyMjcYCOIqynRO9hgGaFa8qjbL7dqCnUYWemvb31OHtNK7mXDhEJ
	 YaSPjqPUMjvd+oGYKfzi53gzoWlWgctD1Jbok8LJmU1yE3bbu4JY6L9Pn2bkgh0MSpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FE521F01562;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175585;
	bh=+AsC5XMFmBoqV46FwrQIUzrrn4kKXy/S+ospt18Grec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WM+qd4sF+rSy+KIUEnS7rCMgMQ0szNaix4FukVPF5yB0jGjQxgQ0KqOzI3y7Be+xo
	 oLBJl7Ha02WQhoh1CcpXtZvaBcttWTe12bp3pNia14H17G9kmL6qoXjzL9MIt0+K3/
	 3t2rxuvjhPYfoSLu4uPZvWI6YX5xFAtvDBXfJ11EIZBaIRcErv+25gHKdOMO2OuhwN
	 p38PkeYfSxMyWIcyXSi0oepe6KqW3N33GvbICmdsHzroaxikUx8UDhWMZ4orsvf1OC
	 JoQCj8hFObW9RqOJx5wqnDAx79C2MFUnXeh1XSsOHn/bdAKsyacNDp8Ea2Fb+zSFna
	 g6U4jAytzRBsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A44395353B;
	Sun, 13 Dec 2026 15:26:24 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Sun, 13 Dec 2026 15:26:09 +0000
Subject: [PATCH 1/5] dt-bindings: power: Add MediaTek MT6797 power domain
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-mt6797-power-domains-v1-1-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
In-Reply-To: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 linux-pm@vger.kernel.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797175583; l=926;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=oSwsQ9LKQ7cBkrXacXoSGmf8MsxxO2khGryu8IpJkQ8=;
 b=C0dxKLRdA2DUISBlbbU7cie9PIKOwCQ2sNs3qO/zyrBpN3UgGSIhRwXYari/RsA4dAfgi0bhM
 sFEMkAqBEz8DaBse+lgOgn9DvzFNVM9cW60LQazQRBmlGXUM7AjWBNg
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Grisdale <bengris32@protonmail.ch>

Add a compatible for the power domain controller of the MediaTek MT6797
SoC.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/power/mediatek,power-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
index d03e4a925163..5a8509b0293c 100644
--- a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
@@ -25,6 +25,7 @@ properties:
     enum:
       - mediatek,mt6735-power-controller
       - mediatek,mt6795-power-controller
+      - mediatek,mt6797-power-controller
       - mediatek,mt6858-power-controller
       - mediatek,mt6893-power-controller
       - mediatek,mt8167-power-controller

-- 
2.56.0



