Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742F7606A6BF
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rHeIyETN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jr94VcpxGmn7+7HPv5Q0si/gjKGWp+L0OdBT/7C4qZw=; b=rHeIyETN2d9MKt
	4C5MHKqFWRSEqzrukdEcTy/Ps7d8xRXuWSarGLABSiSeTh24vGIEQQouFLlN3vfnx1Rx4+Y89iRrZ
	YSjQxvpv9B0EKa+x8Lfir5lV96TGuFi3JjGXji2fRFfMMgm8VuuoGykH6d4yvrcW4JWUaQ+CR7H/r
	SKDnVSbw5zU13mFCMRpuLnfIyHeiPzjd082Kxwf+nRUP5lKvTpCKRsH30+Ay8MFCiSwEM6KohMx3I
	V4s/r2sz+B7NdRpsLtIa07qfQdwW1fmd8iP0j/YG6hGzW81CTurnM4pw7qLF3d9KCurGHp70bw6pi
	J6yd9rYsEE7JHNfNbf7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPxb-00000000eqB-0nmB;
	Thu, 31 Dec 2026 23:53:31 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPxO-00000000egf-3xTu;
	Thu, 31 Dec 2026 23:53:21 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 1F95020225;
	Thu, 31 Dec 2026 23:53:17 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Arseniy Velikanov <me@adomerle.pw>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/8] dt-bindings: arm: mediatek: Add Volla Phone X23 and Tablet
Date: Fri,  1 Jan 2027 01:53:01 +0200
Message-ID: <20261231-mt6789-initial-v1-1-285a59087049@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155319_135482_7490AD4B 
X-CRM114-Status: UNSURE (   7.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Volla Phone X23 and the Gigaset GX4 Pro share the same ODM design.
List both models before the MT6789 SoC compatible.

The Volla Tablet uses the MT8781 variant of the MT6789. List MT8781
first and retain MT6789 as the fallback.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..b3d170a78430 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -62,6 +62,14 @@ properties:
           - enum:
               - mediatek,mt6779-evb
           - const: mediatek,mt6779
+      - items:
+          - const: volla,mimir
+          - const: mediatek,mt8781
+          - const: mediatek,mt6789
+      - items:
+          - const: volla,vidofnir
+          - const: gigaset,gx4-pro
+          - const: mediatek,mt6789
       - items:
           - enum:
               - mediatek,mt6795-evb

