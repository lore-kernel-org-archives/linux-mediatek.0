Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D636078510
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Asw9RL8q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojy2MuEI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MPbSHAAvRZjGLQMV7UfdavGgVXCSdesPQ7TSnvBaeQU=; b=Asw9RL8qO6pSStj38+gcLjGytE
	RjU42uupUpIS1GlKl/39MvC2dof1yUuCSWORMeTcrnwoNW76uOnKue1/fr3/OfgWrViraUqDFzNAM
	QZOhyvD2OmtFjxJA8D0jyTdGY4sNMTr2TOtjENoIAtqfP2z2D8QX8ml1eTGZ7CQ+uak+FyUQ2Rf2b
	NABhdXAs14n+SPGh9QcN8+fNm7/UHpOD/TZ1j09fUe+ggGg7L3+lpXvOI5K4ML26Ok3ysEoQpHQeO
	CM5KUtTJuFVvgtyPdFtfU6EKgrv593x7B8prDyuAGJ8+pOdd/3P3xOG0ga2jKV+rEkDsnnxXCoiHJ
	PF9OLmog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2G-00000004BKA-3Kzh;
	Sun, 13 Dec 2026 08:34:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1V-00000004AE2-3Aar;
	Sun, 13 Dec 2026 08:33:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B95E6128E;
	Sun, 13 Dec 2026 08:33:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150816;
	b=2E3ikt85ozYttDZU/+7YPYp3SeylAFigGpKVBpq4hsFcypw+icPpSTJePNXR1zfrO3sO
	 YQh87+T86eQOWFyclqWN7GXMZ3xXxqwUXfwkl1yzGF+Z5qdPRKixWhb9Qa9iYQvpCsYGK
	 Rac26PjvC0LbZ9dCGXyf+oVVzMg/nxmv+oJ5O5TsPsion066G6BPpl5yHfbDsxn9/n7z2
	 bdR/YeJ40CiAjdxynRxdxRKmJOVBneZ3eKX5mlH136zqOnreVYeyfo4VsrSP6OoOI1qEd
	 r1AGWeHXeYb1h+u9OQheKymVBDMzxaiR+uCh7JDjBe8Uwd7qe62e7yw6/mHAxFeNOLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150816;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MPbSHAAvRZjGLQMV7UfdavGgVXCSdesPQ7TSnvBaeQU=;
	b=BG/XIh5LRWozP42L+OEQxTkt+D81mJp6t4MkvXPhTwMB09z0lzTTKRI5G/WwhwH7asad
	 mkFsgkO1Lv5usFUchdQQX6bWwFr2dSzXXu3jHZTJIoS9CrhCq0Zd0aSZdkaVcgD0BU0M5
	 ktEmHYa7Kz4HAOwUjYbpGimrCXUqBA6ZG3V/d78BmSM2x1Xk3DMxERm01sgrxBdXVuJBl
	 +L0xnxtxG+QcdgeYq4D472QoxcZxy+7Tx3wFN85CdP+JIFI0FxZsVIQAN8QpYZBzJQyAy
	 HdEzwVYOvXcyXaFiZTc1K+MGh5QMCeWCh/Zv0VD8/lNW9Ms2QebWtYhTDkLp4dDcHjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAC931F01577;
	Sun, 13 Dec 2026 08:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150816;
	bh=MPbSHAAvRZjGLQMV7UfdavGgVXCSdesPQ7TSnvBaeQU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ojy2MuEIjAWIMpopLrM7LJUxJld2ggeZiloafeYfgI7BJuvO52JH+DJt7dSs6ivza
	 KlCt4d2RIjhO/ECeQXGb2AxDIpgvHxXepOyyoA6yIKK2kuofbSoO8qxXPkwCx5tYX0
	 +mg9GUC/qqcAPyWldtDda7kadakNqY7PkTI1vCVeSgWkD6kwEIWh9GSnYEuBNBXbbO
	 rw740UWU3lCbdBp08Zuhn7kvMpg3ZaenIpDFPcDfLVMnlJxWxn1lTZk3RqRItMScvV
	 zTaaIwE63GqNG6X3gT2HXjOt0D1gNlc4zinYzr0W7h1SNL8wxBvxdUuz9B1gpsVKIf
	 +SJsHjQPa26kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65440532C2;
	Sun, 13 Dec 2026 08:33:34 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:32 +0530
Subject: [PATCH 1/3] dt-bindings: pinctrl: mediatek,mt6895-pinctrl: Add
 MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-pinctrl-v1-1-1fa6a7131699@yahoo.com>
References: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
In-Reply-To: <20261213-aries-pinctrl-v1-0-1fa6a7131699@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150811; l=1990;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=LGnIiD+ebmzTo6bDDJc9Aob+F0LeF6JO8302iD6W100=;
 b=dy86lyTBNK+32Z3ZzOFl4cy8sxFD+ArCqk7GiUM2SMIVDL6k3N9TqSkVNJeVym50FiLsU+lge
 Wo20FkZJbFmAysnSrJGNttrUeLafLqi/VaVn37RbYCBChz1flluvyPO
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

Add its compatible to the MT6895 binding.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml  | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6895-pinctrl.yaml
index e3ecfffc084e..ba8b5da1f318 100644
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

-- 
2.56.1



