Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8766C606A32E
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pcNxWDMt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpB15zds
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z75Mwf+MTayOHybseLnx2rnl/EJcv802ExVbk8RzVIY=; b=pcNxWDMtmQrP0AcWFxkysqpjcF
	11lZ51yGtYzu9oy+GZEjTlHUpG84FEhID3QuOO4lM1doSfPB5kBfc0+SUN8PoNwXv6vkauKTTsRCn
	+PA0DZ122BScVJhKD+TW6yPy2EK5hCNlptLR4BW/PBh9gSS92uT39U22TO+RK2eMAb9Sn2VFPvgEo
	Z36751jkblUNdfYaxmXf4wrX/dhWs/oy3Y8iQfFfs5j4CKSk4YvkzBIt0tDozb9+to6f3nD44GcYY
	glrm0aZ6qOrcv5boYCi0Lrp0Qct4jUDMLoWiu6EYuH2TBHOt5MRaaHcBJppQK58/HV/ubKUDHp0He
	Pdbsmjmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmh-00000005LdZ-3Hpj;
	Sun, 13 Dec 2026 16:50:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmY-00000005LRL-1wlq;
	Sun, 13 Dec 2026 16:50:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E431861D7C;
	Sun, 13 Dec 2026 16:50:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180641;
	b=glZnSeE3pSw11FUuWH5VGFqOBPHRzXV0/mr+9VT1+a7h2/kyKMxZ5kbgbCH7kt4aByBY
	 IMn3eERKlX46AMc0qzN5y//IDftm1RC8vJKVypYEZUroy99uuFRteS/BvFeYt+piYTLbc
	 fg1erCb0AAkHZJF1B5xMr/r5XM9HLkZd7FHM9ZfGJhaHr09sz1HMZgBKrIf3zx2eR2z1S
	 LozGnidlHgvG+ds7lhkxLU7zLd0b3fBYDBHTEMX9fHRyf3UU/iljOAYe6q+6uPxDu91Lb
	 7XAQ5P95Bm2sdS6ySYZHjszPl6VLf6GfwkBNf6PunsyPF8zbGrBJzTLODYFwbUuGRAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180641;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z75Mwf+MTayOHybseLnx2rnl/EJcv802ExVbk8RzVIY=;
	b=IgQFBYl4OhhP21qc0q3MZuFge7lfS0ksvfx5TdI3ojnrxyPI5jJHE3A7eTQhL2mu8xBt
	 3CryXxMAex12dsHQa9TmHe3Uo+N4tISriBNMKiFA6FljvXr9wCCRg8PuK76vTxwNGjZK2
	 eLNFStra5ysMN98humuq5Aq1QNx0mzrl9K5oB4JIbrUOaW+wwTa66W1JBNgPgOH6nEOzt
	 hDwGcJFJX56q+i3VhpSqU8BS0DfyrtxSLm9BXGxP+tYYey/9pVvYYb+WmYpJcUI4uurXk
	 vG/DxlXcNQtWLw6mCtRSqsuFC20c2y+Cj+T4d5yUpICXjC7sgNhyPi0Wguf09LoAdfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BCE91F00936;
	Sun, 13 Dec 2026 16:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180641;
	bh=z75Mwf+MTayOHybseLnx2rnl/EJcv802ExVbk8RzVIY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PpB15zds7N+AxDXZCzvEKaIPCV6+ooZNraYaaBSgI/LEJpdkLWL6uuptyLwjk1Fiv
	 MMeS124Qt6p/T86XZYwqFYpx72APKOg++JE5ioL6Ea456wdx9msz+pcoHG11Gf/wC/
	 PtQwq2kROq2sbkGwNybV+Mwu4nmR9CCZN+eWnUbv2lI2+FhR5xk6nCiXGeTevEZceo
	 t8SgB7mV/nTNAAmSQ+EUi433VyiTm/a73+8QcMLkp7CYxH0AMMmDbJJ8RjO4LuXJN3
	 qQGHX1jsVZ2XlARFfmDpJzvEAUHKI4qQdgg5vJtqxLq6r1cF6hBT8tgsKLS4PWGOyM
	 NvjPh2R0R0A/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A194353597;
	Sun, 13 Dec 2026 16:50:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:39 +0530
Subject: [PATCH v2 1/3] dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add
 MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-pinctrl-v2-1-73445c27e3f6@yahoo.com>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
In-Reply-To: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexander Letuchiy <asalde.le1@gmail.com>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180638; l=2398;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=dLMpS197RHE2vWcaqg6CuUnvaMVg/1cLEAMgDDi8ifw=;
 b=T5BNqVFPdTQofK/cCLiON2Rd9jhUbLagYmKf7cqE2tpyLk8rxif8PVVSotl1gFjJYf7sMduO7
 G5VluRxrFaLCHL64Pa7eB2MzWdt28JbAivCbanvZ7q2ooj1z7MkZhJl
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

The MT6983 (Dimensity 9000) pin controller has the same register layout
as the MT6895 one: the same thirteen IO configuration groups and five
EINT blocks, with the same names, and the same pin configuration
properties.

Add its compatible to the MT6895 binding. The MT6983 has fewer GPIOs,
234 plus 11 virtual EINT pins, so limit its gpio-line-names to 245.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/pinctrl/mediatek,mt6895-pinctrl.yaml   | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
index e3ecfffc084e..01bbb23ddc74 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
@@ -4,17 +4,19 @@
 $id: http://devicetree.org/schemas/pinctrl/mediatek,mt6895-pinctrl.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: MediaTek MT6895 Pin Controller
+title: MediaTek MT6895 and MT6983 Pin Controller
 
 maintainers:
   - Alexander Letuchiy <asalde.le1@gmail.com>
 
 description:
-  The MediaTek MT6895 Pin controller is used to control SoC pins.
+  The MediaTek MT6895 and MT6983 Pin controllers are used to control SoC pins.
 
 properties:
   compatible:
-    const: mediatek,mt6895-pinctrl
+    enum:
+      - mediatek,mt6895-pinctrl
+      - mediatek,mt6983-pinctrl
 
   reg:
     items:
@@ -108,7 +110,8 @@ patternProperties:
             description:
               Integer array, represents gpio pin number and mux setting.
               Supported pin number and mux are defined as macros in
-              arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h for this SoC.
+              arch/arm64/boot/dts/mediatek/mt6895-pinfunc.h and
+              arch/arm64/boot/dts/mediatek/mt6983-pinfunc.h.
 
           drive-strength:
             enum: [2, 4, 6, 8, 10, 12, 14, 16]
@@ -168,6 +171,16 @@ required:
   - '#gpio-cells'
   - gpio-ranges
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6983-pinctrl
+    then:
+      properties:
+        gpio-line-names:
+          maxItems: 245
+
 additionalProperties: false
 
 examples:

-- 
2.56.1



